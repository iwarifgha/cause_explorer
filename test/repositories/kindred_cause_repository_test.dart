import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/repositories/kindred_cause_repository.dart';

void main() {
  test('returns an immutable snapshot of the demo causes', () {
    final repository = KindredCauseRepository();

    final result = repository.getAllCauses();

    expect(result, isA<Success<List<KindredCause>>>());
    final causes = (result as Success<List<KindredCause>>).data;
    expect(causes, hasLength(5));
    expect(() => causes.clear(), throwsUnsupportedError);
  });

  test(
    'updates favorites and emits the new source-of-truth snapshot',
    () async {
      final repository = KindredCauseRepository();
      final updates = repository.changes.first;
      final cause = kindredCauses.first;

      final result = repository.toggleFavorite(cause.title);
      final emitted = await updates;

      expect(result, isA<Success<List<KindredCause>>>());
      expect(emitted.first.favorite, isFalse);
      expect(
        (result as Success<List<KindredCause>>).data.first.favorite,
        isFalse,
      );
      expect(cause.favorite, isTrue);
    },
  );

  test('returns a failure for an unknown cause', () {
    final result = KindredCauseRepository().toggleFavorite('missing');

    expect(result, isA<Failure<List<KindredCause>>>());
  });
}
