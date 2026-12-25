import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:cause_explorer/model/api_result.dart';

Future<ApiResult<T>> safeRequest<T>(
  Future<Response<dynamic>> Function() request, {
  required T Function(dynamic data) parse,
}) async {
  try {
    final response = await request();
    final body = response.data;
    final normalizedBody = body is String
        ? (body.isEmpty ? null : jsonDecode(body))
        : body;
    return Success<T>(parse(normalizedBody));
  } on DioException catch (error) {
    final responseData = error.response?.data;
    final responseMessage = responseData is Map
        ? responseData['message']
        : null;
    return Failure<T>(
      responseMessage is String
          ? responseMessage
          : error.message ?? 'The request failed.',
      statusCode: error.response?.statusCode,
    );
  } on FormatException catch (error) {
    return Failure<T>('Invalid response data: ${error.message}');
  } on TypeError catch (error) {
    return Failure<T>('Invalid response data: $error');
  } on Exception catch (error) {
    return Failure<T>('Request failed: $error');
  }
}
