import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/repositories/cause_repository.dart';
import 'package:cause_explorer/services/cause_service.dart';
import 'package:cause_explorer/services/local_storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('maps remote causes and merges locally stored favorites', () async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool('favorite_cause_7', true);
    final repository = CauseRepository(
      causeService: _FakeCauseService([
        {'id': 7, 'userId': 2, 'title': 'Education', 'body': 'Description'},
      ]),
      localStorage: LocalStorageService(preferences),
    );

    final result = await repository.fetchAllCauses();

    expect(result, isA<Success<List<Cause>>>());
    final causes = (result as Success<List<Cause>>).data;
    expect(causes.single.id, 7);
    expect(causes.single.isFavorite, isTrue);
    expect(causes.single.category, 'Education');
  });

  test('returns a failure for malformed response data', () async {
    final repository = CauseRepository(
      causeService: _FakeCauseService([
        {'id': 'not-an-int'},
      ]),
      localStorage: LocalStorageService(await SharedPreferences.getInstance()),
    );

    final result = await repository.fetchAllCauses();

    expect(result, isA<Failure<List<Cause>>>());
  });

  test('returns a failure when local favorite storage fails', () async {
    final repository = CauseRepository(
      causeService: _FakeCauseService([
        {'id': 7, 'userId': 2, 'title': 'Education', 'body': 'Description'},
      ]),
      localStorage: _FailingFavoritesStore(),
    );

    final result = await repository.fetchAllCauses();

    expect(result, isA<Failure<List<Cause>>>());
    expect(
      (result as Failure<List<Cause>>).message,
      contains('storage failed'),
    );
  });
}

class _FakeCauseService extends CauseService {
  _FakeCauseService(this.data) : super(dio: Dio());

  final dynamic data;

  @override
  Future<Response<dynamic>> fetchCauses() async => Response<dynamic>(
    requestOptions: RequestOptions(path: '/posts'),
    data: data,
    statusCode: 200,
  );
}

class _FailingFavoritesStore implements CauseFavoritesStore {
  @override
  List<int> getAllFavorites() => throw Exception('storage failed');

  @override
  bool isFavorite(int causeId) => false;

  @override
  Future<bool> toggleFavorite(int causeId) async =>
      throw Exception('storage failed');
}
