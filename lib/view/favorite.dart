import 'package:cause_explorer/view/navigation.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart' show muted;
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: const _FavoritesView(),
  );
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView();

  @override
  Widget build(BuildContext context) => Consumer<KindredCausesViewModel>(
    builder: (context, viewModel, _) {
      final saved = viewModel.savedCauses;
      return KindredPage(
        title: 'Saved causes',
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            if (saved.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 100),
                child: Column(
                  children: [
                    Icon(Icons.favorite_border, size: 54, color: muted),
                    SizedBox(height: 12),
                    Text(
                      'No saved causes yet',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Tap the heart icon on any initiative to keep track of causes you care about.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted),
                    ),
                  ],
                ),
              )
            else
              ...saved.map(
                (cause) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: KindredCauseCard(
                    cause: cause,
                    onTap: () => openCause(context, cause),
                    onFavorite: () => viewModel.toggleFavorite(cause),
                  ),
                ),
              ),
            if (saved.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 22),
                child: primaryButton(
                  'Explore Causes',
                  () => context.pushNamed('explore'),
                ),
              ),
          ],
        ),
      );
    },
  );
}
