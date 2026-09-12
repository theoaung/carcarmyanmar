import 'package:flutter/material.dart';

class CompareResultScreen extends StatelessWidget {
  final Map<String, String> carA;
  final Map<String, String> carB;

  const CompareResultScreen({super.key, required this.carA, required this.carB});

  Widget compareRow(String label, String valueA, String valueB) {
    final different = valueA != valueB;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13))),
          Expanded(
            flex: 4,
            child: Text(
              valueA,
              style: TextStyle(fontWeight: FontWeight.bold, color: different ? const Color(0xFFD4AF37) : Colors.black),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              valueB,
              style: TextStyle(fontWeight: FontWeight.bold, color: different ? const Color(0xFFD4AF37) : Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compare Cars'),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(flex: 3, child: SizedBox()),
                Expanded(flex: 4, child: Text(carA['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
                Expanded(flex: 4, child: Text(carB['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
              ],
            ),
            const Divider(height: 24),
            compareRow('Price', carA['price']!, carB['price']!),
            compareRow('Engine', carA['engine']!, carB['engine']!),
            compareRow('Fuel Type', carA['fuel']!, carB['fuel']!),
            compareRow('Transmission', carA['transmission']!, carB['transmission']!),
            const SizedBox(height: 16),
            const Text(
              'Gold text shows where the two cars differ.',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}