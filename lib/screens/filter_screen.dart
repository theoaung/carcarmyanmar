import 'package:flutter/material.dart';
import 'car_detail_screen.dart';

class FilterScreen extends StatefulWidget {
  final List<Map<String, String>> allCars;
  final Set<String> favoritedCars;
  final void Function(String carName) onFavoriteToggle;

  const FilterScreen({
    super.key,
    required this.allCars,
    required this.favoritedCars,
    required this.onFavoriteToggle,
  });

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String selectedBrand = 'All';
  String selectedFuel = 'All';
  RangeValues priceRange = const RangeValues(0, 100000000); // 0 to 100M MMK

  // Extracts the price number out of a string like "MMK 65,000,000"
  int parsePrice(String priceText) {
    final digitsOnly = priceText.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digitsOnly) ?? 0;
  }

  List<Map<String, String>> get filteredCars {
    return widget.allCars.where((car) {
      final matchesBrand = selectedBrand == 'All' || car['name']!.startsWith(selectedBrand);
      final matchesFuel = selectedFuel == 'All' || car['fuel'] == selectedFuel;
      final price = parsePrice(car['price']!);
      final matchesPrice = price >= priceRange.start && price <= priceRange.end;
      return matchesBrand && matchesFuel && matchesPrice;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final brands = ['All', 'Toyota', 'Honda', 'Nissan', 'BMW', 'Mercedes'];
    final fuels = ['All', 'Hybrid', 'Petrol'];
    final results = filteredCars;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filter'),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Brand', style: TextStyle(fontWeight: FontWeight.bold)),
                DropdownButton<String>(
                  value: selectedBrand,
                  isExpanded: true,
                  items: brands.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
                  onChanged: (value) => setState(() => selectedBrand = value!),
                ),
                const SizedBox(height: 12),
                const Text('Fuel Type', style: TextStyle(fontWeight: FontWeight.bold)),
                DropdownButton<String>(
                  value: selectedFuel,
                  isExpanded: true,
                  items: fuels.map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
                  onChanged: (value) => setState(() => selectedFuel = value!),
                ),
                const SizedBox(height: 12),
                Text(
                  'Price Range: ${(priceRange.start / 1000000).toStringAsFixed(0)}M – ${(priceRange.end / 1000000).toStringAsFixed(0)}M MMK',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                RangeSlider(
                  values: priceRange,
                  min: 0,
                  max: 100000000,
                  divisions: 20,
                  activeColor: const Color(0xFFD4AF37),
                  onChanged: (values) => setState(() => priceRange = values),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('${results.length} Results Found', style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            child: results.isEmpty
                ? const Center(
              child: Text(
                'No Cars Found\nTry Another Search',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final car = results[index];
                final isFav = widget.favoritedCars.contains(car['name']);
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => CarDetailScreen(
                          car: car,
                          allCars: widget.allCars,
                          isFavorited: isFav,
                          onFavoriteToggle: () => widget.onFavoriteToggle(car['name']!),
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
                          Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}