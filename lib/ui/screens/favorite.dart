import 'package:cause_explorer/core/theme/kindred_theme.dart' show muted;
import 'package:cause_explorer/core/widgets/kindred_widgets.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/ui/screens/explore.dart' show ExploreScreen;
import 'package:material_ui/material_ui.dart';

import '../../core/function/function.dart' show openCause;

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}
class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final saved = kindredCauses.where((c) => c.favorite).toList();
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
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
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
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: KindredCauseCard(
                  cause: c,
                  onTap: () => openCause(context, c),
                  onFavorite: () => setState(() => c.favorite = false),
                ),
              ),
            ),
          if (saved.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 22),
              child: primaryButton(
                'Explore Causes',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ExploreScreen()),
                ),
              ),
            ),
        ],
      ),
    );
  }
}