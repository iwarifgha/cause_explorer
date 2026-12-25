import 'dart:async';

import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/kindred_cause.dart';

class KindredCauseRepository {
  KindredCauseRepository({List<KindredCause> initialCauses = kindredCauses})
    : _causes = List.of(initialCauses);

  final List<KindredCause> _causes;
  final StreamController<List<KindredCause>> _changes =
      StreamController<List<KindredCause>>.broadcast(sync: true);

  Stream<List<KindredCause>> get changes => _changes.stream;

  ApiResult<List<KindredCause>> getAllCauses() =>
      Success<List<KindredCause>>(List.unmodifiable(_causes));

  ApiResult<List<KindredCause>> toggleFavorite(String title) {
    final index = _causes.indexWhere((cause) => cause.title == title);
    if (index < 0) {
      return const Failure<List<KindredCause>>('Cause not found.');
    }

    _causes[index] = _causes[index].copyWith(
      favorite: !_causes[index].favorite,
    );
    final snapshot = List<KindredCause>.unmodifiable(_causes);
    _changes.add(snapshot);
    return Success<List<KindredCause>>(snapshot);
  }
}
