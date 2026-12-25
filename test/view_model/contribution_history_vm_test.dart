import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/contribution.dart';
import 'package:cause_explorer/repositories/contribution_repository.dart';
import 'package:cause_explorer/view_model/contribution_history_vm.dart';

void main() {
  test('loads contributions and filters by status', () async {
    final viewModel = ContributionHistoryViewModel(
      repository: ContributionRepository(),
    );

    await viewModel.load();
    viewModel.updateFilter('Failed');

    expect(viewModel.error, isNull);
    expect(viewModel.filteredContributions, hasLength(1));
    expect(viewModel.filteredContributions.single.status, 'Failed');
  });

  test('exposes repository failures', () async {
    final viewModel = ContributionHistoryViewModel(
      repository: _FailingContributionRepository(),
    );

    await viewModel.load();

    expect(viewModel.error, 'History unavailable');
    expect(viewModel.isLoading, isFalse);
  });
}

class _FailingContributionRepository extends ContributionRepository {
  @override
  Future<ApiResult<List<Contribution>>> fetchContributions() async =>
      const Failure<List<Contribution>>('History unavailable');
}
