import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cause_explorer/model/cause.dart';

/// Provider for CauseService
final causeServiceProvider = Provider<CauseService>((ref) {
  return CauseService();
});

/// Base exception type for service errors.
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException(String message) : super(message);
}

class ServerException extends AppException {
  const ServerException(String message) : super(message);
}

class UnknownException extends AppException {
  const UnknownException(String message) : super(message);
}

/// Service for fetching causes from the API.
///
/// Uses JSONPlaceholder API (no auth required):
/// - Endpoint: https://jsonplaceholder.typicode.com/posts
class CauseService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String postsEndpoint = '$baseUrl/posts';

  /// Fetches the list of causes (posts) from JSONPlaceholder.
  ///
  /// Returns a list of Cause objects parsed from the API response.
  /// Throws an exception if the request fails.
  Future<List<Cause>> fetchCauses() async {
    try {
      final response = await http
          .get(Uri.parse(postsEndpoint))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList
            .map((json) => Cause.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException('Failed to load causes: ${response.statusCode}');
      }
    } on SocketException catch (_) {
      throw const NetworkException(
        'Unable to connect. Check your network connection.',
      );
    } on TimeoutException catch (_) {
      throw const NetworkException(
        'Request timed out. Please try again later.',
      );
    } on AppException {
      rethrow;
    } catch (e) {
      throw UnknownException('Something went wrong. Please try again.');
    }
  }
}
