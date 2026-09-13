import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Fake notifications for now — will come from a real backend later
    final notifications = [
      {
        'title': 'Your request for Toyota Alphard has been contacted by dealer',
        'time': '2 minutes ago',
        'icon': Icons.request_page_outlined,
      },
      {
        'title': 'New car added: Toyota Harrier 2020 model has been added',
        'time': '1 hour ago',
        'icon': Icons.new_releases_outlined,
      },
      {
        'title': 'Price drop alert: Honda Fit price dropped by 2,000,000 MMK',
        'time': 'Yesterday',
        'icon': Icons.trending_down,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final n = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFF5F7FA),
              child: Icon(n['icon'] as IconData, color: const Color(0xFF071A2B)),
            ),
            title: Text(n['title'] as String, style: const TextStyle(fontSize: 14)),
            subtitle: Text(n['time'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          );
        },
      ),
    );
  }
}