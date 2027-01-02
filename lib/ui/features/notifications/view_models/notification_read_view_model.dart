import 'package:flutter/foundation.dart';

class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.isRead,
  });

  final String id;
  final String title;
  final bool isRead;

  NotificationItem copyWith({bool? isRead}) => NotificationItem(
        id: id,
        title: title,
        isRead: isRead ?? this.isRead,
      );
}

class NotificationReadViewModel extends ChangeNotifier {
  final List<NotificationItem> _items;

  NotificationReadViewModel(List<NotificationItem> items)
      : _items = List<NotificationItem>.from(items);

  List<NotificationItem> get items => List<NotificationItem>.unmodifiable(_items);

  bool isRead(String id) => _items.any((e) => e.id == id && e.isRead);

  void markRead(String id) {
    final index = _items.indexWhere((e) => e.id == id);
    if (index < 0 || _items[index].isRead) return;
    _items[index] = _items[index].copyWith(isRead: true);
    notifyListeners();
  }
}
