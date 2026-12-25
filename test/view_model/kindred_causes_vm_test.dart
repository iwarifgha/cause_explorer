import 'package:flutter_test/flutter_test.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/repositories/kindred_cause_repository.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';

void main() {
  test('filters the catalog and toggles favorites through the repository', () {
    final repository = KindredCauseRepository();
    final viewModel = KindredCausesViewModel(repository: repository);
    addTearDown(viewModel.dispose);

    viewModel.updateSelectedCategory('Climate');
    expect(viewModel.getFilteredCauses().map((cause) => cause.title), [
      'Reforest Amazonia',
      'Urban Harvest Network',
    ]);

    final cause = kindredCauses.first;
    viewModel.toggleFavorite(cause);
    expect(viewModel.getCause(cause.title)?.favorite, isFalse);
    expect(viewModel.savedCauses, hasLength(1));
  });

  test(
    'keeps separate view models synchronized through repository updates',
    () {
      final repository = KindredCauseRepository();
      final homeViewModel = KindredCausesViewModel(repository: repository);
      final detailViewModel = KindredCausesViewModel(repository: repository);
      addTearDown(homeViewModel.dispose);
      addTearDown(detailViewModel.dispose);
      final cause = kindredCauses.first;

      detailViewModel.toggleFavorite(cause);

      expect(homeViewModel.getCause(cause.title)?.favorite, isFalse);
    },
  );
}
