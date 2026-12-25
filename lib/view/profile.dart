import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/kindred_widgets.dart';
import 'package:cause_explorer/view_model/profile_vm.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<ProfileViewModel>()..load(),
    child: const _ProfileView(),
  );
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) => Consumer<ProfileViewModel>(
    builder: (context, viewModel, _) {
      final profile = viewModel.profile;
      if (viewModel.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (viewModel.error != null) {
        return Center(child: Text(viewModel.error!));
      }
      if (profile == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return KindredPage(
        title: 'Profile',
        trailing: TextButton(
          onPressed: () {},
          child: const Text('Edit profile'),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            const SizedBox(height: 12),
            CircleAvatar(
              radius: 42,
              backgroundColor: const Color(0xFFDCECE1),
              child: Text(
                profile.initials,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: forest,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                profile.name,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Center(
              child: Text(profile.email, style: const TextStyle(color: muted)),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _metric('${profile.contributions}', 'Contributed'),
                _metric('${profile.causesSupported}', 'Supported'),
                _metric('${profile.favorites}', 'Favorites'),
              ],
            ),
            const SizedBox(height: 28),
            section('Activity & Preferences'),
            _profileTile(
              context,
              Icons.receipt_long,
              'Contribution history',
              () => context.pushNamed('history'),
            ),
            _profileTile(
              context,
              Icons.notifications_active_outlined,
              'Notification preferences',
              () => context.pushNamed('notifications'),
            ),
            _profileTile(
              context,
              Icons.lock_outline,
              'Privacy settings',
              () => context.pushNamed('notifications'),
            ),
            const SizedBox(height: 16),
            section('Support'),
            _profileTile(
              context,
              Icons.help_outline,
              'Help & support',
              () => context.pushNamed('notifications'),
            ),
            _profileTile(
              context,
              Icons.info_outline,
              'About Kindred',
              () => context.pushNamed('notifications'),
            ),
            const SizedBox(height: 18),
            Center(
              child: Text(
                profile.appVersion,
                style: const TextStyle(color: muted, fontSize: 12),
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout, color: terracotta),
              label: const Text('Log out', style: TextStyle(color: terracotta)),
            ),
          ],
        ),
      );
    },
  );
}

Widget _profileTile(
  BuildContext context,
  IconData icon,
  String label,
  VoidCallback onTap,
) => Card(
  color: Colors.white,
  elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(13),
    side: const BorderSide(color: line),
  ),
  child: ListTile(
    leading: Icon(icon, color: forest),
    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  ),
);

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
