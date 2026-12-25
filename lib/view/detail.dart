import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart'
    show photo, pill, section, primaryButton;
import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/kindred_cause.dart'
    show KindredCause, waterImg, schoolImg, clinicImg;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cause_explorer/view_model/kindred_causes_vm.dart';

class CauseDetailsScreen extends StatelessWidget {
  final KindredCause cause;
  const CauseDetailsScreen({super.key, required this.cause});
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<KindredCausesViewModel>(),
    child: Consumer<KindredCausesViewModel>(
      builder: (context, viewModel, _) {
        final cause = viewModel.getCause(this.cause.title) ?? this.cause;
        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Stack(
                    children: [
                      photo(
                        cause.image,
                        height: 280,
                        width: double.infinity,
                        radius: BorderRadius.zero,
                      ),
                      Positioned(
                        top: 12,
                        left: 12,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(
                            onPressed: () => context.pop(),
                            icon: const Icon(Icons.arrow_back, color: ink),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(
                            onPressed: () => viewModel.toggleFavorite(cause),
                            icon: Icon(
                              cause.favorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: terracotta,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      Row(
                        children: [
                          pill('${cause.category} • Verified', active: true),
                        ],
                      ),
                      Text(
                        cause.title,
                        style: const TextStyle(
                          fontFamily: 'Plus Jakarta Sans',
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${cause.location} • 18 days remaining',
                        style: const TextStyle(color: muted),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          _metric('1,240', 'Supporters'),
                          _metric('840', 'Families served'),
                          _metric('Direct', 'To field'),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: line),
                        ),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFE9F0EA),
                            child: Icon(
                              Icons.volunteer_activism,
                              color: forest,
                            ),
                          ),
                          title: const Text(
                            'WaterWorks Kenya',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: const Text(
                            'Led by Samuel Ekiru • 6 completed wells',
                          ),
                          trailing: const Icon(Icons.verified, color: forest),
                        ),
                      ),
                      const SizedBox(height: 22),
                      section('About this cause'),
                      Text(
                        '${cause.description} The initiative works alongside local communities to deliver practical, measurable improvements and make sure support reaches the people who need it most.',
                        style: const TextStyle(color: muted, height: 1.6),
                      ),
                      const SizedBox(height: 22),
                      section('Field gallery'),
                      Row(
                        children: [
                          Expanded(child: photo(waterImg, height: 100)),
                          const SizedBox(width: 10),
                          Expanded(child: photo(schoolImg, height: 100)),
                          const SizedBox(width: 10),
                          Expanded(child: photo(clinicImg, height: 100)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Target remaining',
                        style: const TextStyle(color: muted),
                      ),
                      Text(
                        '\$${cause.raised} of \$${cause.goal}',
                        style: const TextStyle(
                          fontFamily: 'Plus Jakarta Sans',
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                          color: forest,
                        ),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: cause.progress / 100,
                        color: forest,
                        backgroundColor: line,
                        minHeight: 7,
                      ),
                      const SizedBox(height: 20),
                      primaryButton(
                        'Support this Cause',
                        () => context.pushNamed(
                          'support',
                          pathParameters: {'id': cause.title},
                          extra: cause,
                        ),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

Widget _metric(String value, String label) => Expanded(
  child: Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: forest,
        ),
      ),
      Text(label, style: const TextStyle(fontSize: 11, color: muted)),
    ],
  ),
);
