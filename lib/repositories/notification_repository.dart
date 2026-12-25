import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/notification_item.dart';

class NotificationRepository {
  Future<ApiResult<List<NotificationItem>>> fetchNotifications() async =>
      const Success<List<NotificationItem>>([
        NotificationItem(
          type: 'milestone',
          title: 'Milestone reached',
          body: 'Clean Water for Turkana',
          detail: 'Your support helped the cause reach 74% of its goal.',
          date: 'Today',
        ),
        NotificationItem(
          type: 'update',
          title: 'Cause update',
          body: 'Reforest Amazonia',
          detail: 'The local team shared a new field update.',
          date: 'Yesterday',
        ),
        NotificationItem(
          type: 'confirmed',
          title: 'Contribution confirmed',
          body: 'Payment update',
          detail: 'Your contribution was successful.',
          date: 'Dec 18, 2026',
        ),
        NotificationItem(
          type: 'goal',
          title: 'Goal reached',
          body: 'Community update',
          detail: 'A cause you support reached its goal.',
          date: 'Dec 10, 2026',
        ),
      ]);
}
