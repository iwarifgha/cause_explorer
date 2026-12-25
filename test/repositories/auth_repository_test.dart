import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/repositories/auth_repository.dart';
import 'package:cause_explorer/services/secure_storage_service.dart';

void main() {
  test('clears the token and notifies listeners after invalidation', () async {
    final storage = _FakeSecureSessionStore();
    final repository = AuthRepository(secureStorage: storage);
    final update = repository.sessionChanges.first;

    final result = await repository.clearSession();

    expect(result, isA<Success<void>>());
    expect(storage.cleared, isTrue);
    expect(repository.sessionInvalidated, isTrue);
    expect(await update, isTrue);
  });

  test('reports secure-storage errors as Failure', () async {
    final repository = AuthRepository(
      secureStorage: _FakeSecureSessionStore(failOnClear: true),
    );

    final result = await repository.clearSession();

    expect(result, isA<Failure<void>>());
    expect(repository.sessionInvalidated, isTrue);
  });
}

class _FakeSecureSessionStore implements SecureSessionStore {
  _FakeSecureSessionStore({this.failOnClear = false});

  final bool failOnClear;
  bool cleared = false;

  @override
  Future<void> clearToken() async {
    if (failOnClear) throw Exception('Storage unavailable');
    cleared = true;
  }

  @override
  Future<String?> readToken() async => 'token';

  @override
  Future<void> writeToken(String token) async {}
}
