import 'package:cause_explorer/core/theme/kindred_theme.dart';
import 'package:cause_explorer/core/widgets/kindred_widgets.dart';
import 'package:cause_explorer/ui/screens/history.dart';
import 'package:cause_explorer/ui/screens/notification.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => KindredPage(
    title: 'Profile',
    trailing: TextButton(onPressed: () {}, child: const Text('Edit profile')),
    child: ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      children: [
        const SizedBox(height: 12),
        const CircleAvatar(
          radius: 42,
          backgroundColor: Color(0xFFDCECE1),
          child: Text(
            'ML',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: forest,
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'Maya Lin',
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 21,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Center(
          child: Text('maya.lin@kindred.org', style: TextStyle(color: muted)),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _metric('12', 'Contributed'),
            _metric('8', 'Supported'),
            _metric('2', 'Favorites'),
          ],
        ),
        const SizedBox(height: 28),
        section('Activity & Preferences'),
        _profileTile(
          context,
          Icons.receipt_long,
          'Contribution history',
          const HistoryScreen(),
        ),
        _profileTile(
          context,
          Icons.notifications_active_outlined,
          'Notification preferences',
          const NotificationsScreen(),
        ),
        _profileTile(
          context,
          Icons.lock_outline,
          'Privacy settings',
          const NotificationsScreen(),
        ),
        const SizedBox(height: 16),
        section('Support'),
        _profileTile(
          context,
          Icons.help_outline,
          'Help & support',
          const NotificationsScreen(),
        ),
        _profileTile(
          context,
          Icons.info_outline,
          'About Kindred',
          const NotificationsScreen(),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text(
            'Kindred v2.4.0',
            style: TextStyle(color: muted, fontSize: 12),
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
}

Widget _profileTile(
  BuildContext context,
  IconData icon,
  String label,
  Widget page,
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
    onTap: () =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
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