import 'package:cause_explorer/view/navigation.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: const _ExploreView(),
  );
}

class _ExploreView extends StatefulWidget {
  const _ExploreView();

  @override
  State<_ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<_ExploreView> {
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Consumer<KindredCausesViewModel>(
    builder: (context, viewModel, _) {
      final filtered = viewModel.getFilteredCauses();
      return KindredPage(
        title: 'Explore causes',
        trailing: TextButton(
          onPressed: () {
            search.clear();
            viewModel.clearFilters();
          },
          child: const Text('Clear filters'),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            TextField(
              controller: search,
              onChanged: viewModel.updateSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search causes',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    search.clear();
                    viewModel.updateSearchQuery('');
                  },
                  icon: const Icon(Icons.close),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: line),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Favorites only',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              value: viewModel.showOnlyFavorites,
              activeThumbColor: forest,
              onChanged: (value) {
                if (value != viewModel.showOnlyFavorites) {
                  viewModel.toggleFavoritesOnly();
                }
              },
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: viewModel
                    .getCategories()
                    .map(
                      (category) => pill(
                        category,
                        active: viewModel.selectedCategory == category,
                        onTap: () => viewModel.updateSelectedCategory(category),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Showing ${filtered.length} causes',
              style: const TextStyle(color: muted, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            if (viewModel.error != null)
              Text(viewModel.error!, style: const TextStyle(color: muted))
            else if (filtered.isEmpty)
              const Padding(
                padding: EdgeInsets.all(35),
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 48, color: muted),
                    SizedBox(height: 12),
                    Text(
                      'No matching causes',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      'Try adjusting your search keywords or clearing active category filters.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted),
                    ),
                  ],
                ),
              )
            else
              ...filtered.map(
                (cause) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: KindredCauseCard(
                    cause: cause,
                    onTap: () => openCause(context, cause),
                    onFavorite: () => viewModel.toggleFavorite(cause),
                  ),
                ),
              ),
          ],
        ),
      );
    },
  );
}
