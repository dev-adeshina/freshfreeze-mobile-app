class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.isRead,
    this.type,
    this.createdAt,
    this.readAt,
  });

  final String id;
  final String title;
  final String message;
  final bool isRead;
  final String? type;
  final String? createdAt;
  final String? readAt;

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;
    final readAt = data['read_at']?.toString();
    return AppNotification(
      id: (data['id'] ?? '').toString(),
      title: (data['title'] ?? '').toString(),
      message: (data['message'] ?? '').toString(),
      isRead: readAt != null || data['is_read'] == true,
      type: data['type']?.toString(),
      createdAt: data['created_at']?.toString() ?? data['timestamp']?.toString(),
      readAt: readAt,
    );
  }
}
