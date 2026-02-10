import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/app_notification.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<AppNotification> _items;

  @override
  void initState() {
    super.initState();
    _items = MockData.notifications();
  }

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    setState(() => _items = MockData.notifications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإشعارات'), centerTitle: true),
      // Pull-to-refresh keeps the behavior familiar on Android.
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _items.length,
          itemBuilder: (context, index) {
            final item = _items[index];
            final isUnread = !item.isRead;

            return Card(
              elevation: isUnread ? 4 : 1,
              color: isUnread ? const Color(0xFFF3FAFF) : Colors.white,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () => setState(() => item.isRead = true),
                leading: CircleAvatar(
                  backgroundColor: isUnread
                      ? const Color(0xFF6FCBFF)
                      : const Color(0xFFD4E8F7),
                  child: Icon(
                    isUnread
                        ? Icons.notifications_active_rounded
                        : Icons.notifications_none_rounded,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: isUnread ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
                subtitle: Text(item.body),
                trailing: isUnread
                    ? Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2E92D1),
                          shape: BoxShape.circle,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            );
          },
        ),
      ),
    );
  }
}
