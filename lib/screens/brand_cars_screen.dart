import 'package:flutter/material.dart';
import 'car_detail_screen.dart';

class BrandCarsScreen extends StatelessWidget {
  final String brand;
  final List<Map<String, String>> allCars;
  final Set<String> favoritedCars;
  final void Function(String carName) onFavoriteToggle;

  const BrandCarsScreen({
    super.key,
    required this.brand,
    required this.allCars,
    required this.favoritedCars,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    // Cars whose name starts with this brand (e.g. "Toyota Crown" matches "Toyota")
    final brandCars = allCars.where((car) => car['name']!.startsWith(brand)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(brand),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: brandCars.isEmpty
          ? Center(child: Text('No $brand cars available yet', style: const TextStyle(color: Colors.grey)))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: brandCars.length,
        itemBuilder: (context, index) {
          final car = brandCars[index];
          final isFav = favoritedCars.contains(car['name']);
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => CarDetailScreen(
                    car: car,
                    allCars: allCars,
                    isFavorited: isFav,
                    onFavoriteToggle: () => onFavoriteToggle(car['name']!),
                  ),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: (car['imageUrl'] != null && car['imageUrl']!.isNotEmpty)
                          ? Image.network(
                              car['imageUrl']!,
                              width: 64,
                              height: 64,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.directions_car, color: Colors.grey),
                              ),
                            )
                          : Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.directions_car, color: Colors.grey),
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(car['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(car['info']!, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                          Text(car['price']!, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => onFavoriteToggle(car['name']!),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}