import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final notifications = [
      'New follower: alex_99',
      'Your post received 12 likes',
      'Message from john_doe',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, i) => ListTile(
          leading: const Icon(Icons.notifications),
          title: Text(notifications[i]),
        ),
        separatorBuilder: (_, __) => const Divider(),
        itemCount: notifications.length,
      ),
    );
  }
}
