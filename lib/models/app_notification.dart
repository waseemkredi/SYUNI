class AppNotification {
  final String title;
  final String body;
  final DateTime createdAt;
  bool isRead;

  AppNotification({
    required this.title,
    required this.body,
    required this.createdAt,
    this.isRead = false,
  });
}
