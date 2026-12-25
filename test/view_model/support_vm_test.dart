import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/repositories/support_repository.dart';
import 'package:cause_explorer/view_model/support_vm.dart';

void main() {
  test('submits the selected amount and exposes the receipt', () async {
    final viewModel = SupportViewModel(repository: SupportRepository());
    viewModel.selectAmount(50);

    final submitted = await viewModel.submit();

    expect(submitted, isTrue);
    expect(viewModel.reference, 'KND-2026-8492');
    expect(viewModel.isSuccess, isTrue);
    expect(viewModel.isLoading, isFalse);
  });

  test('exposes invalid custom amount as an error without throwing', () async {
    final viewModel = SupportViewModel(repository: SupportRepository());
    viewModel.updateCustomAmount('4');

    final submitted = await viewModel.submit();

    expect(submitted, isFalse);
    expect(viewModel.error, 'Please enter at least \$5 to support this cause.');
    expect(viewModel.reference, isNull);
  });

  test(
    'turns malformed custom input into a visible validation error',
    () async {
      final viewModel = SupportViewModel(repository: SupportRepository());
      viewModel.updateCustomAmount('not a number');

      await viewModel.submit();

      expect(
        viewModel.error,
        'Please enter at least \$5 to support this cause.',
      );
    },
  );

  test('handles submission failures returned by the repository', () async {
    final viewModel = SupportViewModel(repository: _FailingSupportRepository());

    final submitted = await viewModel.submit();

    expect(submitted, isFalse);
    expect(viewModel.error, 'Unavailable');
  });
}

class _FailingSupportRepository extends SupportRepository {
  @override
  Future<ApiResult<String>> submitSupport(double amount) async =>
      const Failure<String>('Unavailable');
}
