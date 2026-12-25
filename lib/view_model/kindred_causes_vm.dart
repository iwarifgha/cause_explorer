import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/repositories/kindred_cause_repository.dart';

class KindredCausesViewModel extends ChangeNotifier {
  KindredCausesViewModel({required KindredCauseRepository repository})
    : _repository = repository {
    _applyResult(_repository.getAllCauses());
    _subscription = _repository.changes.listen((causes) {
      this.causes = causes;
      notifyListeners();
    });
  }

  final KindredCauseRepository _repository;
  late final StreamSubscription<List<KindredCause>> _subscription;

  bool isLoading = false;
  List<KindredCause> causes = const [];
  String? error;
  String searchQuery = '';
  String selectedCategory = 'All';
  bool showOnlyFavorites = false;

  List<String> getCategories() => const [
    'All',
    'Clean Water',
    'Education',
    'Climate',
    'Healthcare',
  ];

  List<KindredCause> getFilteredCauses() {
    var filtered = causes;
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (cause) =>
                cause.title.toLowerCase().contains(query) ||
                cause.description.toLowerCase().contains(query),
          )
          .toList();
    }
    if (selectedCategory != 'All') {
      filtered = filtered
          .where((cause) => cause.category == selectedCategory)
          .toList();
    }
    if (showOnlyFavorites) {
      filtered = filtered.where((cause) => cause.favorite).toList();
    }
    return filtered;
  }

  List<KindredCause> get savedCauses =>
      causes.where((cause) => cause.favorite).toList(growable: false);

  KindredCause? getCause(String title) {
    for (final cause in causes) {
      if (cause.title == title) return cause;
    }
    return null;
  }

  void updateSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }

  void updateSelectedCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  void toggleFavoritesOnly() {
    showOnlyFavorites = !showOnlyFavorites;
    notifyListeners();
  }

  void toggleFavorite(KindredCause cause) {
    final result = _repository.toggleFavorite(cause.title);
    _applyResult(result);
    if (result case Failure<List<KindredCause>>()) {
      notifyListeners();
    }
  }

  void clearFilters() {
    searchQuery = '';
    selectedCategory = 'All';
    showOnlyFavorites = false;
    notifyListeners();
  }

  void _applyResult(ApiResult<List<KindredCause>> result) {
    switch (result) {
      case Success<List<KindredCause>>(:final data):
        causes = data;
        error = null;
      case Failure<List<KindredCause>>(:final message):
        error = message;
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
