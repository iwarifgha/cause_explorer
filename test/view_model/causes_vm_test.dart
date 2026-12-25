import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/repositories/cause_repository.dart';
import 'package:cause_explorer/services/cause_service.dart';
import 'package:cause_explorer/services/local_storage_service.dart';
import 'package:cause_explorer/view_model/causes_vm.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('loads data and exposes loading and result state', () async {
    final viewModel = CausesViewModel(
      causeRepository: _FakeCauseRepository(Success<List<Cause>>([_cause(1)])),
    );
    final loadingStates = <bool>[];
    viewModel.addListener(() => loadingStates.add(viewModel.isLoading));

    await viewModel.fetchCauses();

    expect(loadingStates, [true, false]);
    expect(viewModel.causes.single.id, 1);
    expect(viewModel.error, isNull);
  });

  test('exposes repository failures without throwing', () async {
    final viewModel = CausesViewModel(
      causeRepository: _FakeCauseRepository(
        const Failure<List<Cause>>('Offline'),
      ),
    );

    await viewModel.fetchCauses();

    expect(viewModel.error, 'Offline');
    expect(viewModel.isLoading, isFalse);
  });
}

class _FakeCauseRepository extends CauseRepository {
  _FakeCauseRepository(this.result)
    : super(
        causeService: CauseService(dio: Dio()),
        localStorage: _NoopFavoritesStore(),
      );

  final ApiResult<List<Cause>> result;

  @override
  Future<ApiResult<List<Cause>>> fetchAllCauses() async => result;
}

class _NoopFavoritesStore implements CauseFavoritesStore {
  @override
  List<int> getAllFavorites() => const [];

  @override
  bool isFavorite(int causeId) => false;

  @override
  Future<bool> toggleFavorite(int causeId) async => true;
}

Cause _cause(int id) => Cause(
  id: id,
  title: 'Cause $id',
  description: 'Description',
  category: 'Health',
  imageUrl: '',
  isFavorite: false,
  userId: 1,
);
