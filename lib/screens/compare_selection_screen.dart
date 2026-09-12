import 'package:flutter/material.dart';
import 'compare_result_screen.dart';

class CompareSelectionScreen extends StatelessWidget {
  final Map<String, String> firstCar;
  final List<Map<String, String>> allCars;

  const CompareSelectionScreen({super.key, required this.firstCar, required this.allCars});

  @override
  Widget build(BuildContext context) {
    final options = allCars.where((c) => c['name'] != firstCar['name']).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Compare with ${firstCar['name']}'),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: options.length,
        itemBuilder: (context, index) {
          final car = options[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(car['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${car['info']} · ${car['price']}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => CompareResultScreen(carA: firstCar, carB: car)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}