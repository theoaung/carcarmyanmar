import 'package:flutter/material.dart';
import 'language_screen.dart';
import 'error_screen.dart';
import 'skeleton_loader.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifications = true;
  String language = 'English';

  Future<void> openLanguageScreen() async {
    // Waits here until LanguageScreen calls pop() with a value
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (context) => LanguageScreen(currentLanguage: language)),
    );
    if (result != null) {
      setState(() => language = result);
    }
  }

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
          ListTile(
            title: const Text('Language'),
            subtitle: Text(language),
            trailing: const Icon(Icons.chevron_right),
            onTap: openLanguageScreen,
          ),
          ListTile(
            title: const Text('About CarCarMyanmar'),
            trailing: const Icon(Icons.chevron_right),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Developer Preview (temporary)', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),
          ListTile(
            title: const Text('Preview: No Internet Screen'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ErrorScreen(
                    type: ErrorType.noInternet,
                    onRetry: () => Navigator.of(context).pop(),
                  ),
                ),
              );
            },
          ),
          ListTile(
            title: const Text('Preview: Server Error Screen'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ErrorScreen(
                    type: ErrorType.serverError,
                    onRetry: () => Navigator.of(context).pop(),
                  ),
                ),
              );
            },
          ),
          ListTile(
            title: const Text('Preview: Skeleton Loading'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(
                      title: const Text('Loading...'),
                      backgroundColor: const Color(0xFF071A2B),
                      foregroundColor: Colors.white,
                    ),
                    body: const SkeletonCarList(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}