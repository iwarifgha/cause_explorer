import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for LocalStorageService
final localStorageServiceProvider = FutureProvider<LocalStorageService>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return LocalStorageService(prefs);
});

/// Service for managing local preferences storage.
/// 
/// Handles persistence of favorite causes using SharedPreferences.
/// Storage key format: 'favorite_cause_${causeId}'
class LocalStorageService {
  final SharedPreferences _prefs;

  static const String _favoritePrefix = 'favorite_cause_';

  LocalStorageService(this._prefs);

  /// Checks if a cause is marked as favorite.
  bool isFavorite(int causeId) {
    return _prefs.getBool('$_favoritePrefix$causeId') ?? false;
  }

  /// Toggles the favorite status of a cause.
  /// Returns the new favorite state.
  Future<bool> toggleFavorite(int causeId) async {
    final currentState = isFavorite(causeId);
    final newState = !currentState;
    await _prefs.setBool('$_favoritePrefix$causeId', newState);
    return newState;
  }

  /// Sets the favorite status of a cause explicitly.
  Future<void> setFavorite(int causeId, bool isFavorite) async {
    await _prefs.setBool('$_favoritePrefix$causeId', isFavorite);
  }

  /// Gets all favorite cause IDs.
  List<int> getAllFavorites() {
    final favorites = <int>[];
    for (final key in _prefs.getKeys()) {
      if (key.startsWith(_favoritePrefix) && _prefs.getBool(key) == true) {
        final id = int.tryParse(key.replaceFirst(_favoritePrefix, ''));
        if (id != null) {
          favorites.add(id);
        }
      }
    }
    return favorites;
  }

  /// Clears all favorite data.
  Future<void> clearAllFavorites() async {
    for (final key in _prefs.getKeys()) {
      if (key.startsWith(_favoritePrefix)) {
        await _prefs.remove(key);
      }
    }
  }
}
