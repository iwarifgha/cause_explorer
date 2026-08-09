import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/repositories/cause_repository.dart';
import 'package:cause_explorer/services/api/cause_service.dart';
import 'package:flutter_riverpod/legacy.dart';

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
  final CauseRepository _causeRepository;
  CausesNotifier({required CauseRepository causeRepository})
    : _causeRepository = causeRepository,
      super(const CausesState());

  /// Get all unique categories from causes
  List<String> getCategories() {
    return [
      'All',
      'Health',
      'Education',
      'Emergency',
      'Environment',
      'Empowerment',
    ];
  }

  /// Returns filtered causes based on search, category, and favorite filter
  List<Cause> getFilteredCauses() {
    var filtered = state.causes;

    // Apply search filter
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (cause) =>
                cause.title.toLowerCase().contains(query.toLowerCase()) ||
                cause.description.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }

    // Apply category filter
    if (state.selectedCategory != 'All') {
      filtered = filtered
          .where((cause) => cause.category == state.selectedCategory)
          .toList();
    }

    // Apply favorites filter
    if (state.showOnlyFavorites) {
      filtered = filtered.where((cause) => cause.isFavorite).toList();
    }

    return filtered;
  }

  /// Fetch causes from repository
  Future<void> fetchCauses() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final causes = await _causeRepository.fetchAllCauses();
      state = state.copyWith(isLoading: false, causes: causes);
    } catch (e) {
      final errorMessage = e is AppException
          ? e.message
          : 'Unexpected error occurred. Please try again.';
      state = state.copyWith(isLoading: false, error: errorMessage);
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

  void toggleFavorite(int id) {
    state = state.copyWith(
      causes: state.causes.map((cause) {
        if (cause.id == id) {
          return cause.copyWith(isFavorite: !cause.isFavorite);
        }
        return cause;
      }).toList(),
    );
  }

  /// Toggle favorite status of a cause
  // Future<void> toggleFavorite(Cause cause) async {
  //   try {
  //      final updatedCause = await repo.toggleFavorite(cause);

  //     // Update the cause in the state
  //     final updatedCauses = state.causes.map((c) {
  //       return c.id == updatedCause.id ? updatedCause : c;
  //     }).toList();

  //     state = state.copyWith(causes: updatedCauses);
  //   } catch (e) {
  //     state = state.copyWith(error: 'Failed to toggle favorite: $e');
  //   }
  // }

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

final causesProvider = StateNotifierProvider<CausesNotifier, CausesState>(
  ((ref) => CausesNotifier(causeRepository: ref.read(causeRepositoryProvider))),
);
