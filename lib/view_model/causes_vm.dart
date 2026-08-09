import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/repositories/cause_repository.dart';

/// State class for causes list with loading, error, and data states
class CausesState {
  final bool isLoading;
  final List<Cause> causes;
  final String? error;
  final String searchQuery;
  final String selectedCategory;
  final bool showOnlyFavorites;

  const CausesState({
    this.isLoading = false,
    this.causes = const [],
    this.error,
    this.searchQuery = '',
    this.selectedCategory = 'All',
    this.showOnlyFavorites = false,
  });

  /// Returns filtered causes based on search, category, and favorite filter
  List<Cause> getFilteredCauses() {
    var filtered = causes;

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((cause) =>
              cause.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
              cause.description
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()))
          .toList();
    }

    // Apply category filter
    if (selectedCategory != 'All') {
      filtered = filtered.where((cause) => cause.category == selectedCategory).toList();
    }

    // Apply favorites filter
    if (showOnlyFavorites) {
      filtered = filtered.where((cause) => cause.isFavorite).toList();
    }

    return filtered;
  }

  /// Get all unique categories from causes
  List<String> getCategories() {
    return ['All', ...causes.map((c) => c.category).toSet()];
  }

  CausesState copyWith({
    bool? isLoading,
    List<Cause>? causes,
    String? error,
    String? searchQuery,
    String? selectedCategory,
    bool? showOnlyFavorites,
  }) {
    return CausesState(
      isLoading: isLoading ?? this.isLoading,
      causes: causes ?? this.causes,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      showOnlyFavorites: showOnlyFavorites ?? this.showOnlyFavorites,
    );
  }
}

/// StateNotifier for managing causes state
class CausesNotifier extends StateNotifier<CausesState> {
  final Ref ref;

  CausesNotifier(this.ref) : super(const CausesState());

  /// Fetch causes from repository
  Future<void> fetchCauses() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = await ref.read(causeRepositoryProvider.future);
      final causes = await repo.fetchAllCauses();
      state = state.copyWith(
        isLoading: false,
        causes: causes,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Update search query
  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  /// Update selected category filter
  void updateSelectedCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  /// Toggle favorites-only view
  void toggleFavoritesOnly() {
    state = state.copyWith(showOnlyFavorites: !state.showOnlyFavorites);
  }

  /// Toggle favorite status of a cause
  Future<void> toggleFavorite(Cause cause) async {
    try {
      final repo = await ref.read(causeRepositoryProvider.future);
      final updatedCause = await repo.toggleFavorite(cause);

      // Update the cause in the state
      final updatedCauses = state.causes.map((c) {
        return c.id == updatedCause.id ? updatedCause : c;
      }).toList();

      state = state.copyWith(causes: updatedCauses);
    } catch (e) {
      state = state.copyWith(error: 'Failed to toggle favorite: $e');
    }
  }

  /// Clear all filters
  void clearFilters() {
    state = state.copyWith(
      searchQuery: '',
      selectedCategory: 'All',
      showOnlyFavorites: false,
    );
  }

  /// Retry fetching causes
  Future<void> retry() async {
    await fetchCauses();
  }
}

/// Provider for causes state management
final causesProvider = StateNotifierProvider<CausesNotifier, CausesState>((ref) {
  final notifier = CausesNotifier(ref);
  // Auto-fetch causes when provider is first accessed
  notifier.fetchCauses();
  return notifier;
});

/// Provider for filtered causes (memoized selector)
final filteredCausesProvider = Provider<List<Cause>>((ref) {
  final causesState = ref.watch(causesProvider);
  return causesState.getFilteredCauses();
});

/// Provider for all available categories
final categoriesProvider = Provider<List<String>>((ref) {
  final causesState = ref.watch(causesProvider);
  return causesState.getCategories();
});

/// Provider for selected cause (for detail screen)
final selectedCauseProvider = StateProvider<Cause?>((ref) => null);
