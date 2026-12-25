import 'package:cause_explorer/model/cause.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/services/api_client.dart';
import 'package:cause_explorer/services/cause_service.dart';
import 'package:cause_explorer/services/local_storage_service.dart';

class CauseRepository {
  CauseRepository({
    required CauseService causeService,
    required CauseFavoritesStore localStorage,
  }) : _causeService = causeService,
       _localStorage = localStorage;

  final CauseService _causeService;
  final CauseFavoritesStore _localStorage;

  Future<ApiResult<List<Cause>>> fetchAllCauses() async {
    final result = await safeRequest<List<Cause>>(
      _causeService.fetchCauses,
      parse: (data) {
        if (data is! List) {
          throw const FormatException('Expected a list of causes.');
        }
        return data
            .map(
              (item) => Cause.fromJson(Map<String, dynamic>.from(item as Map)),
            )
            .toList(growable: false);
      },
    );
    if (result case Success<List<Cause>>(:final data)) {
      try {
        final favoriteIds = _localStorage.getAllFavorites().toSet();
        return Success<List<Cause>>([
          for (final cause in data)
            cause.copyWith(isFavorite: favoriteIds.contains(cause.id)),
        ]);
      } on Exception catch (error) {
        return Failure<List<Cause>>('Unable to read favorite causes: $error');
      }
    }
    return result;
  }

  Future<ApiResult<Cause>> toggleFavorite(Cause cause) async {
    try {
      final isFavorite = await _localStorage.toggleFavorite(cause.id);
      return Success<Cause>(cause.copyWith(isFavorite: isFavorite));
    } on Exception catch (error) {
      return Failure<Cause>('Unable to update favorite: $error');
    }
  }

  ApiResult<Cause?> getCauseById(int id, List<Cause> causes) {
    for (final cause in causes) {
      if (cause.id == id) {
        return Success<Cause?>(cause);
      }
    }
    return const Failure<Cause?>('Cause not found.');
  }
}
