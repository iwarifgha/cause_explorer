import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:cause_explorer/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository {
    _subscription = _authRepository.sessionChanges.listen((_) {
      notifyListeners();
    });
  }

  final AuthRepository _authRepository;
  late final StreamSubscription<bool> _subscription;

  bool get sessionInvalidated => _authRepository.sessionInvalidated;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
