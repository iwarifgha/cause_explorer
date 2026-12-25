import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const String authTokenStorageKey = 'auth_token';

abstract interface class SecureSessionStore {
  Future<String?> readToken();
  Future<void> writeToken(String token);
  Future<void> clearToken();
}

class SecureStorageService implements SecureSessionStore {
  SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readToken() => _storage.read(key: authTokenStorageKey);

  @override
  Future<void> writeToken(String token) =>
      _storage.write(key: authTokenStorageKey, value: token);

  @override
  Future<void> clearToken() => _storage.delete(key: authTokenStorageKey);
}
