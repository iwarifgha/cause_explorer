import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/contribution.dart';
import 'package:cause_explorer/repositories/contribution_repository.dart';

class ContributionHistoryViewModel extends ChangeNotifier {
  ContributionHistoryViewModel({required ContributionRepository repository})
    : _repository = repository;

  final ContributionRepository _repository;

  bool isLoading = false;
  List<Contribution> contributions = const [];
  String? error;
  String filter = 'All';

  double get totalContributed => 420;
  int get causesSupported => 4;

  List<Contribution> get filteredContributions => contributions
      .where((contribution) => filter == 'All' || contribution.status == filter)
      .toList(growable: false);

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final result = await _repository.fetchContributions();
    isLoading = false;
    switch (result) {
      case Success<List<Contribution>>(:final data):
        contributions = data;
      case Failure<List<Contribution>>(:final message):
        error = message;
    }
    notifyListeners();
  }

  void updateFilter(String value) {
    filter = value;
    notifyListeners();
  }
}
