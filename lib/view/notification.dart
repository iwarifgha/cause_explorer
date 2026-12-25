import 'package:cause_explorer/locator.dart';
import 'package:cause_explorer/model/notification_item.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view_model/notifications_vm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => locator<NotificationsViewModel>()..load(),
    child: const _NotificationsView(),
  );
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView();

  @override
  Widget build(BuildContext context) => Consumer<NotificationsViewModel>(
    builder: (context, viewModel, _) => Scaffold(
      backgroundColor: canvas,
      appBar: AppBar(
        backgroundColor: canvas,
        title: const Text('Notifications'),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Mark all read')),
        ],
      ),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : viewModel.error != null
          ? Center(child: Text(viewModel.error!))
          : ListView(
              padding: const EdgeInsets.all(20),
              children: viewModel.notifications.map(_notice).toList(),
            ),
    ),
  );
}

Widget _notice(NotificationItem notification) {
  final icon = switch (notification.type) {
    'milestone' => Icons.trending_up,
    'update' => Icons.campaign,
    'confirmed' => Icons.check_circle,
    _ => Icons.celebration,
  };
  return Card(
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
                Text(
                  notification.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  notification.body,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  notification.detail,
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
                const SizedBox(height: 5),
                Text(
                  notification.date,
                  style: const TextStyle(color: muted, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
