import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Visual only for now — not yet wired to the whole app'),
            value: darkMode,
            activeThumbColor: const Color(0xFFD4AF37),
            onChanged: (value) => setState(() => darkMode = value),
          ),
          SwitchListTile(
            title: const Text('Push Notifications'),
            value: notifications,
            activeThumbColor: const Color(0xFFD4AF37),
            onChanged: (value) => setState(() => notifications = value),
          ),
          const ListTile(
            title: Text('Language'),
            subtitle: Text('English'),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            title: Text('About CarCarMyanmar'),
            trailing: Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}