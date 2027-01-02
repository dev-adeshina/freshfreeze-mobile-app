import '../api/notification_api.dart';
import '../models/notification_item.dart';

class NotificationRepository {
  NotificationRepository(this._api);

  final NotificationApi _api;

  Future<List<AppNotification>> notifications() async {
    final result = await _api.fetchNotifications();
    final data = result['data'] is List ? result['data'] as List : const [];
    return data.whereType<Map<String, dynamic>>().map(AppNotification.fromJson).toList();
  }

  Future<AppNotification> markRead(String notificationUuid) async {
    final result = await _api.markRead(notificationUuid);
    final data = result['data'] is Map ? result['data'] as Map<String, dynamic> : result;
    return AppNotification.fromJson(data);
  }
}
