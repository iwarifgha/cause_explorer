import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/services/api/cause_service.dart';
import 'package:cause_explorer/services/local/local_storage_service.dart';

/// Provider for CauseRepository
// final causeRepositoryProvider = Provider<CauseRepository>((ref) async {
//   final causeService = ref.watch(causeServiceProvider);
//   final storageAsync = ref.watch(localStorageServiceProvider);

//   // Wait for storage to be initialized
//   return storageAsync.when(
//     data: (storage) => CauseRepository(
//       causeService: causeService,
//       localStorage: storage,
//     ),
//     loading: () => throw Exception('Storage not ready'),
//     error: (error, stack) => throw error,
//   );
// });

final causeRepositoryProvider = Provider<CauseRepository>((ref) {
  return CauseRepository(
    causeService: ref.read(causeServiceProvider),
    // localStorage: storage,
  );
});

/// Repository for causes domain logic.
///
/// - Wraps CauseService (API) + LocalStorageService (favorites persistence)
/// - Central place to manage cause-related operations
/// - ViewModels should depend on this repository
class CauseRepository {
  final CauseService _causeService;
  // final LocalStorageService _localStorage;

  CauseRepository({
    required CauseService causeService,
    // required LocalStorageService localStorage,
  }) : _causeService = causeService;
  // _localStorage = localStorage;

  /// Fetches all causes from the API and merges with local favorite state.
  Future<List<Cause>> fetchAllCauses() async {
    final causes = await _causeService.fetchCauses();
    // final favoriteIds = _localStorage.getAllFavorites();

    // Update isFavorite based on local storage
    return causes;
  }
  // .map((cause) => cause.copyWith(
  //       isFavorite: favoriteIds.contains(cause.id),
  //     ))
  // .toList();

  /// Toggles the favorite status of a cause.
  /// Updates both local storage and returns the updated Cause object.
  // Future<Cause> toggleFavorite(Cause cause) async {
  //   final newFavoriteState = await _localStorage.toggleFavorite(cause.id);
  //   return cause.copyWith(isFavorite: newFavoriteState);
  // }

  /// Gets a single cause by ID.
  Future<Cause?> getCauseById(int id, List<Cause> causes) async {
    try {
      return causes.firstWhere((cause) => cause.id == id);
    } catch (e) {
      return null;
    }
  }
}
