import 'api_client.dart';

class NotificationApi {
  NotificationApi(this._client);

  final ApiClient _client;

  Future<Map<String, dynamic>> fetchNotifications() async =>
      await _client.get('customer/notifications') as Map<String, dynamic>;

  Future<Map<String, dynamic>> markRead(String notificationUuid) async =>
      await _client.post('customer/notifications/$notificationUuid/read') as Map<String, dynamic>;
}
