import 'package:cause_explorer/core/theme/kindred_theme.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: canvas,
    appBar: AppBar(
      backgroundColor: canvas,
      title: const Text('Notifications'),
      actions: [
        TextButton(onPressed: () {}, child: const Text('Mark all read')),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _notice(
          Icons.trending_up,
          'Milestone reached',
          'Clean Water for Turkana',
          'Your support helped the cause reach 74% of its goal.',
          'Today',
        ),
        _notice(
          Icons.campaign,
          'Cause update',
          'Reforest Amazonia',
          'The local team shared a new field update.',
          'Yesterday',
        ),
        _notice(
          Icons.check_circle,
          'Contribution confirmed',
          'Payment update',
          'Your contribution was successful.',
          'Dec 18, 2026',
        ),
        _notice(
          Icons.celebration,
          'Goal reached',
          'Community update',
          'A cause you support reached its goal.',
          'Dec 10, 2026',
        ),
      ],
    ),
  );
}

Widget _notice(
  IconData icon,
  String title,
  String body,
  String detail,
  String date,
) => Card(
  color: Colors.white,
  elevation: 0,
  margin: const EdgeInsets.only(bottom: 12),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(15),
    side: const BorderSide(color: line),
  ),
  child: Padding(
    padding: const EdgeInsets.all(14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFE9F0EA),
          child: Icon(icon, color: forest),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text(body, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(detail, style: const TextStyle(color: muted, fontSize: 12)),
              const SizedBox(height: 5),
              Text(date, style: const TextStyle(color: muted, fontSize: 11)),
            ],
          ),
        ),
      ],
    ),
  ),
);