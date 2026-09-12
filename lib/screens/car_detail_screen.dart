import 'package:flutter/material.dart';
import 'compare_selection_screen.dart';

class CarDetailScreen extends StatefulWidget {
  final Map<String, String> car;
  final List<Map<String, String>> allCars;
  final bool isFavorited;
  final VoidCallback onFavoriteToggle;

  const CarDetailScreen({
    super.key,
    required this.car,
    required this.allCars,
    required this.isFavorited,
    required this.onFavoriteToggle,
  });

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  late bool isFavorited;

  @override
  void initState() {
    super.initState();
    isFavorited = widget.isFavorited;
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;
    return Scaffold(
      appBar: AppBar(
        title: Text(car['name']!),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.directions_car, size: 80, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(car['name']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(car['info']!, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
            const SizedBox(height: 8),
            Text(car['price']!, style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => CompareSelectionScreen(firstCar: car, allCars: widget.allCars),
                        ),
                      );
                    },
                    child: const Text('Compare'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() => isFavorited = !isFavorited);
                      widget.onFavoriteToggle();
                    },
                    icon: Icon(isFavorited ? Icons.favorite : Icons.favorite_border),
                    label: Text(isFavorited ? 'Added to Favorite' : 'Add to Favorite'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isFavorited ? Colors.red : const Color(0xFF071A2B),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}