import 'package:flutter/material.dart';

import '../models/app_notification.dart';
import '../services/api_service.dart';
import '../services/auth_storage.dart';
import '../theme/app_layout.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _api = ApiService();
  late Future<List<AppNotification>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<AppNotification>> _load() async {
    final userId = await AuthStorage.getUserId();
    return _api.getNotifications(userId);
  }

  Future<void> _refresh() async {
    final data = await _load();
    if (!mounted) return;
    setState(() {
      _future = Future.value(data);
    });
  }

  Future<void> _delete(AppNotification item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete notification?'),
        content: Text('Remove "${item.title}" from the list?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;
    await _api.deleteNotification(item.id);
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF620000),
      appBar: AppBar(
        title: const Text('Notifications'),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w900, fontSize: 28),
        backgroundColor: const Color(0xFF620000),
        foregroundColor: Colors.white,
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
      ),
      body: AppListSurface(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<AppNotification>>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              final items = snapshot.data ?? [];
              if (items.isEmpty) {
                return Center(
                  child: Column(
                    spacing: 15,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'lib/assets/images/warning.png',
                        width: 120,
                        height: 120,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.warning_amber_rounded,
                          size: 80,
                          color: Color(0xFF620000),
                        ),
                      ),
                      const Text('No notifications yet'),
                    ],
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 4),
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return AppListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF620000),
                      child: Icon(_iconFor(item.type), color: Colors.white),
                    ),
                    title: Text(item.title),
                    subtitle: Text('From: ${item.senderName}\n${item.body}',
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    trailing: IconButton(
                      tooltip: 'Delete',
                      onPressed: () => _delete(item),
                      icon: const Icon(Icons.delete_outline),
                    ),
                    onTap: () => _showDetails(item),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _showDetails(AppNotification item) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 4, 24, 32),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              Text(item.body),
              const SizedBox(height: 20),
              Text('From: ${item.senderName}'),
              Text('Type: ${item.type}'),
              Text('Priority: ${item.priority}'),
              Text('Date: ${item.sentAt}'),
            ]),
      ),
    );
  }

  IconData _iconFor(String type) => switch (type.toUpperCase()) {
        'REPORT' => Icons.description_outlined,
        'ALERT' => Icons.warning_amber_rounded,
        'MESSAGE' => Icons.mail_outline,
        'SYSTEM' => Icons.settings_outlined,
        _ => Icons.notifications_outlined,
      };
}
