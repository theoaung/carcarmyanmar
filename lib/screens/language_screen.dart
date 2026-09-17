import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  final String currentLanguage;

  const LanguageScreen({super.key, required this.currentLanguage});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String selectedLanguage;

  @override
  void initState() {
    super.initState();
    selectedLanguage = widget.currentLanguage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Language'),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          RadioListTile<String>(
            title: const Text('English'),
            subtitle: const Text('🇬🇧'),
            value: 'English',
            groupValue: selectedLanguage,
            activeColor: const Color(0xFFD4AF37),
            onChanged: (value) => setState(() => selectedLanguage = value!),
          ),
          RadioListTile<String>(
            title: const Text('Myanmar'),
            subtitle: const Text('🇲🇲'),
            value: 'Myanmar',
            groupValue: selectedLanguage,
            activeColor: const Color(0xFFD4AF37),
            onChanged: (value) => setState(() => selectedLanguage = value!),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Returns the chosen language back to whoever opened this screen
                  Navigator.of(context).pop(selectedLanguage);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF071A2B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Save'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}