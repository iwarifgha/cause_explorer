class NotificationItem {
  const NotificationItem({
    required this.type,
    required this.title,
    required this.body,
    required this.detail,
    required this.date,
  });

  final String type;
  final String title;
  final String body;
  final String detail;
  final String date;
}
