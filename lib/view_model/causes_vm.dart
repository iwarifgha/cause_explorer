import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/repositories/cause_repository.dart';

class CausesViewModel extends ChangeNotifier {
  CausesViewModel({required CauseRepository causeRepository})
    : _causeRepository = causeRepository;

  final CauseRepository _causeRepository;

  bool isLoading = false;
  List<Cause> causes = const [];
  String? error;
  String searchQuery = '';
  String selectedCategory = 'All';
  bool showOnlyFavorites = false;

  List<String> getCategories() => const [
    'All',
    'Health',
    'Education',
    'Emergency',
    'Environment',
    'Empowerment',
  ];

  List<Cause> getFilteredCauses() {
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
      filtered = filtered.where((cause) => cause.isFavorite).toList();
    }
    return filtered;
  }

  Future<void> fetchCauses() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final result = await _causeRepository.fetchAllCauses();
    isLoading = false;
    switch (result) {
      case Success<List<Cause>>(:final data):
        causes = data;
      case Failure<List<Cause>>(:final message):
        error = message;
    }
    notifyListeners();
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

  Future<void> toggleFavorite(int id) async {
    final index = causes.indexWhere((cause) => cause.id == id);
    if (index < 0) {
      error = 'Cause not found.';
      notifyListeners();
      return;
    }
    final result = await _causeRepository.toggleFavorite(causes[index]);
    switch (result) {
      case Success<Cause>(:final data):
        causes = [
          for (final cause in causes)
            if (cause.id == data.id) data else cause,
        ];
        error = null;
      case Failure<Cause>(:final message):
        error = message;
    }
    notifyListeners();
  }

  void clearFilters() {
    searchQuery = '';
    selectedCategory = 'All';
    showOnlyFavorites = false;
    notifyListeners();
  }

  Future<void> retry() => fetchCauses();
}
