import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/user_profile.dart';
import 'package:cause_explorer/repositories/profile_repository.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({required ProfileRepository repository})
    : _repository = repository;

  final ProfileRepository _repository;

  bool isLoading = false;
  UserProfile? profile;
  String? error;

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final result = await _repository.fetchProfile();
    isLoading = false;
    switch (result) {
      case Success<UserProfile>(:final data):
        profile = data;
      case Failure<UserProfile>(:final message):
        error = message;
    }
    notifyListeners();
  }
}
