import 'dart:async';

import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/services/secure_storage_service.dart';

class AuthRepository {
  AuthRepository({required SecureSessionStore secureStorage})
    : _secureStorage = secureStorage;

  final SecureSessionStore _secureStorage;
  final StreamController<bool> _sessionChanges =
      StreamController<bool>.broadcast(sync: true);
  bool _sessionInvalidated = false;

  bool get sessionInvalidated => _sessionInvalidated;
  Stream<bool> get sessionChanges => _sessionChanges.stream;

  Future<String?> readToken() => _secureStorage.readToken();

  Future<ApiResult<void>> clearSession() async {
    _sessionInvalidated = true;
    _sessionChanges.add(_sessionInvalidated);
    try {
      await _secureStorage.clearToken();
      return const Success<void>(null);
    } on Exception catch (error) {
      return Failure<void>('Unable to clear the session: $error');
    }
  }
}
