import 'package:cause_explorer/model/cause.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cause_explorer/view_model/causes_vm.dart';
import 'package:cause_explorer/core/widgets/cause_card.dart';
import 'package:cause_explorer/core/widgets/cause_search_bar.dart';
import 'package:cause_explorer/core/widgets/category_filter.dart';

/// Main screen displaying a list of causes with search and filter capabilities.
class CauseListScreen extends ConsumerStatefulWidget {
  const CauseListScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CauseListScreen> createState() => _CauseListScreenState();
}

class _CauseListScreenState extends ConsumerState<CauseListScreen> {
  @override
  initState() {
    super.initState();
    // Fetch causes when the screen is first built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(causesProvider.notifier).fetchCauses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final causesState = ref.watch(causesProvider);
    final notifier = ref.read(causesProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cause Explorer'),
        elevation: 0,
        // centerTitle: true,
        actions: [
          // Favorites-only toggle button
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  ref.read(causesProvider.notifier).toggleFavoritesOnly();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: causesState.showOnlyFavorites
                        ? Colors.red
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.red, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.favorite,
                        color: causesState.showOnlyFavorites
                            ? Colors.white
                            : Colors.red,
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Favorites',
                        style: TextStyle(
                          color: causesState.showOnlyFavorites
                              ? Colors.white
                              : Colors.red,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          CauseSearchBar.causeSearchBar(
            initialValue: causesState.searchQuery,
            onChanged: (query) {
              ref.read(causesProvider.notifier).updateSearchQuery(query);
            },
          ),
          // Category filter
          CategoryFilter(
            categories: notifier.getCategories(),
            selectedCategory: causesState.selectedCategory,
            onCategorySelected: (category) {
              ref
                  .read(causesProvider.notifier)
                  .updateSelectedCategory(category);
            },
          ),
          // Causes list
          Expanded(
            child: _buildContent(
              causesState,
              notifier.getFilteredCauses(),
              ref,
              context,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    CausesState causesState,
    List<Cause> filteredCauses,
    WidgetRef ref,
    BuildContext context,
  ) {
    // Loading state
    if (causesState.isLoading && causesState.causes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error state
    if (causesState.error != null && causesState.causes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Failed to load causes',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              causesState.error ?? 'An error occurred',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                ref.read(causesProvider.notifier).retry();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // Empty state (after search/filter)
    if (filteredCauses.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No causes found',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              causesState.showOnlyFavorites
                  ? 'You haven\'t marked any causes as favorite yet'
                  : 'Try adjusting your search or filters',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (causesState.searchQuery.isNotEmpty ||
                causesState.selectedCategory != 'All' ||
                causesState.showOnlyFavorites) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(causesProvider.notifier).clearFilters();
                },
                icon: const Icon(Icons.clear_all),
                label: const Text('Clear Filters'),
              ),
            ],
          ],
        ),
      );
    }

    // Causes list
    return ListView.builder(
      itemCount: filteredCauses.length,
      padding: const EdgeInsets.only(bottom: 16),
      itemBuilder: (context, index) {
        final cause = filteredCauses[index];
        return CauseCard(
          cause: cause,
          onFavoriteTap: () {
            ref.read(causesProvider.notifier).toggleFavorite(cause.id);
          },
          onCardTap: () {
            context.push('/cause/${cause.id}', extra: cause);
          },
        );
      },
    );
  }
}
