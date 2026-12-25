import 'package:cause_explorer/model/api_result.dart';

class SupportRepository {
  Future<ApiResult<String>> submitSupport(double amount) async {
    if (amount < 5) {
      return const Failure<String>(
        'Please enter at least \$5 to support this cause.',
      );
    }
    return const Success<String>('KND-2026-8492');
  }
}
