import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/repositories/support_repository.dart';

class SupportViewModel extends ChangeNotifier {
  SupportViewModel({required SupportRepository repository})
    : _repository = repository;

  final SupportRepository _repository;

  int amount = 25;
  String customAmount = '';
  String? reference;
  String? error;
  bool isLoading = false;
  bool get isSuccess => reference != null;

  void selectAmount(int value) {
    amount = value;
    customAmount = '';
    error = null;
    notifyListeners();
  }

  void updateCustomAmount(String value) {
    customAmount = value;
    error = null;
    notifyListeners();
  }

  Future<bool> submit() async {
    final selectedAmount = customAmount.isEmpty
        ? amount.toDouble()
        : double.tryParse(customAmount);
    if (selectedAmount == null) {
      error = 'Please enter at least \$5 to support this cause.';
      notifyListeners();
      return false;
    }

    isLoading = true;
    error = null;
    notifyListeners();
    final result = await _repository.submitSupport(selectedAmount);
    isLoading = false;
    switch (result) {
      case Success<String>(:final data):
        reference = data;
      case Failure<String>(:final message):
        error = message;
    }
    notifyListeners();
    return isSuccess;
  }
}
