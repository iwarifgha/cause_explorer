import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/services/api_client.dart';

void main() {
  test('parses list response bodies', () async {
    final result = await safeRequest<List<int>>(
      () async => _response([1, 2]),
      parse: (data) => List<int>.from(data as List),
    );

    expect(result, isA<Success<List<int>>>());
    expect((result as Success<List<int>>).data, [1, 2]);
  });

  test('parses object response bodies', () async {
    final result = await safeRequest<Map<String, dynamic>>(
      () async => _response({'id': 5}),
      parse: (data) => Map<String, dynamic>.from(data as Map),
    );

    expect(result, isA<Success<Map<String, dynamic>>>());
    expect((result as Success<Map<String, dynamic>>).data, {'id': 5});
  });

  test('passes an empty 204 response to the parser', () async {
    var parsedEmptyBody = false;
    final result = await safeRequest<void>(
      () async => _response(null, statusCode: 204),
      parse: (data) {
        parsedEmptyBody = data == null;
      },
    );

    expect(result, isA<Success<void>>());
    expect(parsedEmptyBody, isTrue);
  });

  test('converts parsing failures into Failure', () async {
    final result = await safeRequest<int>(
      () async => _response('invalid'),
      parse: (data) => data as int,
    );

    expect(result, isA<Failure<int>>());
  });

  test('converts Dio errors and preserves HTTP status', () async {
    final result = await safeRequest<String>(
      () async => throw DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/test'),
          data: {'message': 'Unauthorized'},
          statusCode: 401,
        ),
      ),
      parse: (data) => data as String,
    );

    expect(result, isA<Failure<String>>());
    final failure = result as Failure<String>;
    expect(failure.statusCode, 401);
    expect(failure.message, 'Unauthorized');
  });
}

Response<dynamic> _response(dynamic data, {int statusCode = 200}) =>
    Response<dynamic>(
      requestOptions: RequestOptions(path: '/test'),
      data: data,
      statusCode: statusCode,
    );
