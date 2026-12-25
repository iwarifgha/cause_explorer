import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/repositories/support_repository.dart';

void main() {
  test('rejects contributions below the existing minimum', () async {
    final result = await SupportRepository().submitSupport(4);

    expect(result, isA<Failure<String>>());
    expect(
      (result as Failure<String>).message,
      'Please enter at least \$5 to support this cause.',
    );
  });

  test('returns the existing demo receipt for a valid contribution', () async {
    final result = await SupportRepository().submitSupport(25);

    expect(result, isA<Success<String>>());
    expect((result as Success<String>).data, 'KND-2026-8492');
  });
}
