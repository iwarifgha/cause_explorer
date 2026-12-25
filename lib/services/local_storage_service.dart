import 'package:shared_preferences/shared_preferences.dart';

const String favoriteCauseStorageKeyPrefix = 'favorite_cause_';

abstract interface class CauseFavoritesStore {
  bool isFavorite(int causeId);
  Future<bool> toggleFavorite(int causeId);
  List<int> getAllFavorites();
}

class LocalStorageService implements CauseFavoritesStore {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  @override
  bool isFavorite(int causeId) =>
      _prefs.getBool('$favoriteCauseStorageKeyPrefix$causeId') ?? false;

  @override
  Future<bool> toggleFavorite(int causeId) async {
    final newState = !isFavorite(causeId);
    await _prefs.setBool('$favoriteCauseStorageKeyPrefix$causeId', newState);
    return newState;
  }

  Future<void> setFavorite(int causeId, bool isFavorite) =>
      _prefs.setBool('$favoriteCauseStorageKeyPrefix$causeId', isFavorite);

  @override
  List<int> getAllFavorites() => [
    for (final key in _prefs.getKeys())
      if (key.startsWith(favoriteCauseStorageKeyPrefix) &&
          _prefs.getBool(key) == true)
        if (int.tryParse(key.replaceFirst(favoriteCauseStorageKeyPrefix, ''))
            case final int id)
          id,
  ];

  Future<void> clearAllFavorites() async {
    for (final key in _prefs.getKeys()) {
      if (key.startsWith(favoriteCauseStorageKeyPrefix)) {
        await _prefs.remove(key);
      }
    }
  }
}
