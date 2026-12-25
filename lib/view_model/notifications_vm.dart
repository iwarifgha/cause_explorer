import 'package:flutter/foundation.dart';
import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/notification_item.dart';
import 'package:cause_explorer/repositories/notification_repository.dart';

class NotificationsViewModel extends ChangeNotifier {
  NotificationsViewModel({required NotificationRepository repository})
    : _repository = repository;

  final NotificationRepository _repository;

  bool isLoading = false;
  List<NotificationItem> notifications = const [];
  String? error;

  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final result = await _repository.fetchNotifications();
    isLoading = false;
    switch (result) {
      case Success<List<NotificationItem>>(:final data):
        notifications = data;
      case Failure<List<NotificationItem>>(:final message):
        error = message;
    }
    notifyListeners();
  }
}
