import 'package:flutter/material.dart';
import 'compare_selection_screen.dart';
import 'image_viewer_screen.dart';

class CarDetailScreen extends StatefulWidget {
  final Map<String, String> car;
  final List<Map<String, String>> allCars;
  final bool isFavorited;
  final VoidCallback onFavoriteToggle;
  final VoidCallback? onViewed;

  const CarDetailScreen({
    super.key,
    required this.car,
    required this.allCars,
    required this.isFavorited,
    required this.onFavoriteToggle,
    this.onViewed,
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onViewed?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;

    final featureList = (car['features'] ?? '')
        .split(',')
        .map((f) => f.trim())
        .where((f) => f.isNotEmpty)
        .toList();

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(car['name']!),
          backgroundColor: const Color(0xFF071A2B),
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ImageViewerScreen()),
                );
              },
              child: (car['imageUrl'] != null && car['imageUrl']!.isNotEmpty)
                  ? Image.network(
                      car['imageUrl']!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: double.infinity,
                        height: 200,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.directions_car, size: 80, color: Colors.grey),
                      ),
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          width: double.infinity,
                          height: 200,
                          color: Colors.grey.shade300,
                          child: const Center(child: CircularProgressIndicator()),
                        );
                      },
                    )
                  : Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.directions_car, size: 80, color: Colors.grey),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(car['name']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(car['info']!, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(car['price']!, style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const TabBar(
              labelColor: Color(0xFF071A2B),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xFFD4AF37),
              tabs: [
                Tab(text: 'Overview'),
                Tab(text: 'Specification'),
                Tab(text: 'Features'),
                Tab(text: 'Review'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // --- Overview tab ---
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      car['description'] ?? 'No description available.',
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                  ),

                  // --- Specification tab ---
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      ListTile(title: const Text('Engine'), trailing: Text(car['engine'] ?? '-')),
                      ListTile(title: const Text('Fuel Type'), trailing: Text(car['fuel'] ?? '-')),
                      ListTile(title: const Text('Transmission'), trailing: Text(car['transmission'] ?? '-')),
                    ],
                  ),

                  // --- Features tab (now dynamic from Firestore) ---
                  featureList.isEmpty
                      ? const Center(
                          child: Text('No features listed for this car.', style: TextStyle(color: Colors.grey)),
                        )
                      : ListView(
                          padding: const EdgeInsets.all(16),
                          children: featureList
                              .map(
                                (feature) => ListTile(
                                  leading: const Icon(Icons.check_circle_outline, color: Color(0xFF071A2B)),
                                  title: Text(feature),
                                ),
                              )
                              .toList(),
                        ),

                  // --- Review tab (placeholder, matches blueprint) ---
                  const Center(
                    child: Text('Coming in a future update', style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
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
            ),
          ],
        ),
      ),
    );
  }
}
