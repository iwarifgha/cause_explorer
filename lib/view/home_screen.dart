import 'package:cause_explorer/view/navigation.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: const _HomeView(),
  );
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) => Consumer<KindredCausesViewModel>(
    builder: (context, viewModel, _) {
      final selectedCategory = viewModel.selectedCategory == 'All'
          ? 'All Causes'
          : viewModel.selectedCategory;
      final causes = viewModel.causes
          .where(
            (cause) =>
                selectedCategory == 'All Causes' ||
                cause.category == selectedCategory,
          )
          .toList();
      return KindredPage(
        title: 'Kindred Impact',
        trailing: IconButton(
          onPressed: () => context.pushNamed('notifications'),
          icon: const Icon(Icons.notifications_none),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            const Text(
              'Good morning, Maya',
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 25,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Small acts of support create lasting change.',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 20),
            TextField(
              readOnly: true,
              onTap: () => context.pushNamed('explore'),
              decoration: InputDecoration(
                hintText: 'Search causes, communities, or goals...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: line),
                ),
              ),
            ),
            const SizedBox(height: 18),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children:
                    [
                          'All Causes',
                          'Clean Water',
                          'Education',
                          'Climate',
                          'Healthcare',
                        ]
                        .map(
                          (category) => pill(
                            category,
                            active: selectedCategory == category,
                            onTap: () => viewModel.updateSelectedCategory(
                              category == 'All Causes' ? 'All' : category,
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
            const SizedBox(height: 22),
            section(
              'Featured causes',
              action: TextButton(
                onPressed: () => context.pushNamed('explore'),
                child: const Text('See all'),
              ),
            ),
            ...causes
                .take(2)
                .map(
                  (cause) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: KindredCauseCard(
                      cause: cause,
                      onTap: () => openCause(context, cause),
                      onFavorite: () => viewModel.toggleFavorite(cause),
                    ),
                  ),
                ),
            section('Recently added'),
            ...causes
                .skip(2)
                .map(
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
