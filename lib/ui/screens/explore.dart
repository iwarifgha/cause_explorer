import 'package:cause_explorer/core/function/function.dart';
import 'package:cause_explorer/core/theme/kindred_theme.dart';
import 'package:cause_explorer/core/widgets/kindred_widgets.dart';
import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/ui/screens/detail.dart';
import 'package:cause_explorer/ui/screens/kindred_screens.dart';
import 'package:material_ui/material_ui.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}


class _ExploreScreenState extends State<ExploreScreen> {
  final search = TextEditingController();
  String category = 'All';
  bool favOnly = false;
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = kindredCauses
        .where(
          (c) =>
              (category == 'All' || c.category == category) &&
              (!favOnly || c.favorite) &&
              (c.title.toLowerCase().contains(search.text.toLowerCase()) ||
                  c.description.toLowerCase().contains(
                    search.text.toLowerCase(),
                  )),
        )
        .toList();
    return KindredPage(
      title: 'Explore causes',
      trailing: TextButton(
        onPressed: () {
          search.clear();
          setState(() {
            category = 'All';
            favOnly = false;
          });
        },
        child: const Text('Clear filters'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        children: [
          TextField(
            controller: search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search causes',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () => setState(search.clear),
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
            value: favOnly,
            activeThumbColor: forest,
            onChanged: (v) => setState(() => favOnly = v),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  ['All', 'Clean Water', 'Education', 'Climate', 'Healthcare']
                      .map(
                        (x) => pill(
                          x,
                          active: category == x,
                          onTap: () => setState(() => category = x),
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
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(35),
              child: Column(
                children: [
                  Icon(Icons.search_off, size: 48, color: muted),
                  SizedBox(height: 12),
                  Text(
                    'No matching causes',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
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
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: KindredCauseCard(
                  cause: c,
                  onTap: () => openCause(context, c),
                  onFavorite: () => setState(() => c.favorite = !c.favorite),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

