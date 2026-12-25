import 'package:dio/dio.dart';

class CauseService {
  CauseService({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<Response<dynamic>> fetchCauses() => _dio.get<dynamic>('/posts');
}
