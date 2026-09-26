import 'package:flutter/material.dart';
import 'car_detail_screen.dart';
import 'my_requests_screen.dart';
import 'settings_screen.dart';
import 'brand_cars_screen.dart';
import 'filter_screen.dart';
import 'notifications_screen.dart';
import 'recently_viewed_screen.dart';
import 'request_detail_screen.dart';
import 'edit_profile_screen.dart';
import 'skeleton_loader.dart';
import '../services/car_service.dart';
import '../services/auth_service.dart';
import '../services/request_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final user = authService.currentUser;
    userName = user?.displayName ?? 'User';
    userPhone = user?.email?.split('@').first ?? '';
    loadCars();
    loadMyRequests();
  }

  final Set<String> favoritedCars = {};
  final List<Map<String, String>> recentlyViewed = [];
  int selectedTab = 0;

  String userName = '';
  String userPhone = '';

  final brands = ['Toyota', 'Honda', 'Nissan', 'BMW', 'Mercedes'];

  final CarService carService = CarService();
  final AuthService authService = AuthService();
  final RequestService requestService = RequestService();
  List<Map<String, String>> cars = [];
  bool isLoadingCars = true;

  Future<void> loadCars() async {
    try {
      print('Starting to fetch cars from Firestore...');
      final fetchedCars = await carService.getAllCars();
      print('Fetched ${fetchedCars.length} cars from Firestore.');
      setState(() {
        cars = fetchedCars.map((car) => car.toMap()).toList();
        isLoadingCars = false;
      });
    } catch (e) {
      print('ERROR fetching cars: $e');
      setState(() => isLoadingCars = false);
    }
  }

  List<Map<String, String>> myRequests = [];
  bool isLoadingRequests = true;

  Future<void> loadMyRequests() async {
    try {
      print('Starting to fetch my requests from Firestore...');
      final fetchedRequests = await requestService.getMyRequests();
      print('Fetched ${fetchedRequests.length} requests from Firestore.');
      setState(() {
        myRequests = fetchedRequests.map((r) => r.toMap()).toList();
        isLoadingRequests = false;
      });
    } catch (e) {
      print('ERROR fetching requests: $e');
      setState(() => isLoadingRequests = false);
    }
  }

  String? selectedBrand;
  final modelController = TextEditingController();
  final yearFromController = TextEditingController();
  final yearToController = TextEditingController();
  final budgetController = TextEditingController();
  final locationController = TextEditingController();
  final phoneController = TextEditingController();
  final messageController = TextEditingController();

  final searchController = TextEditingController();
  String searchQuery = '';

  void toggleFavorite(String carName) {
    setState(() {
      if (favoritedCars.contains(carName)) {
        favoritedCars.remove(carName);
      } else {
        favoritedCars.add(carName);
      }
    });
  }

  void trackViewed(Map<String, String> car) {
    setState(() {
      recentlyViewed.removeWhere((c) => c['name'] == car['name']);
      recentlyViewed.insert(0, car);
    });
  }

  Future<void> cancelRequest(String requestId) async {
    try {
      await requestService.cancelRequest(requestId);
      await loadMyRequests();
    } catch (e) {
      print('ERROR cancelling request: $e');
    }
  }

  Widget buildCarCard(Map<String, String> car) {
    final isFav = favoritedCars.contains(car['name']);
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CarDetailScreen(
              car: car,
              allCars: cars,
              isFavorited: isFav,
              onFavoriteToggle: () => toggleFavorite(car['name']!),
              onViewed: () => trackViewed(car),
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
                          decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.directions_car, color: Colors.grey),
                        ),
                      )
                    : Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(8)),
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
                onTap: () => toggleFavorite(car['name']!),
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
  }

  Widget buildHomeTab() {
    if (isLoadingCars) {
      return const SkeletonCarList();
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GestureDetector(
          onTap: () => setState(() => selectedTab = 1),
          child: AbsorbPointer(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search brand, model or keyword...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Popular Brands', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: brands.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => BrandCarsScreen(
                        brand: brands[index],
                        allCars: cars,
                        favoritedCars: favoritedCars,
                        onFavoriteToggle: toggleFavorite,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.grey.shade100,
                        child: const Icon(Icons.directions_car, color: Color(0xFF071A2B)),
                      ),
                      const SizedBox(height: 4),
                      Text(brands[index], style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        const Text('Featured Cars', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...cars.map(buildCarCard),
      ],
    );
  }

  Widget buildSearchTab() {
    final results = cars.where((car) {
      final name = car['name']!.toLowerCase();
      return name.contains(searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: searchController,
            autofocus: true,
            onChanged: (value) => setState(() => searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Search brand, model or keyword...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (searchQuery.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        setState(() => searchQuery = '');
                      },
                    ),
                  IconButton(
                    icon: const Icon(Icons.tune),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => FilterScreen(
                            allCars: cars,
                            favoritedCars: favoritedCars,
                            onFavoriteToggle: toggleFavorite,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
        ),
        Expanded(
          child: searchQuery.isEmpty
              ? const Center(child: Text('Start typing to search cars', style: TextStyle(color: Colors.grey)))
              : results.isEmpty
              ? const Center(
            child: Text(
              'No Cars Found\nTry Another Search',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          )
              : ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: results.map(buildCarCard).toList()),
        ),
      ],
    );
  }

  Widget buildFavoritesTab() {
    final favoriteCars = cars.where((car) => favoritedCars.contains(car['name'])).toList();

    if (favoriteCars.isEmpty) {
      return const Center(
        child: Text(
          'No Favorite Cars Yet\nStart saving cars you like!',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView(padding: const EdgeInsets.all(16), children: favoriteCars.map(buildCarCard).toList());
  }

  Widget formField({
    required String label,
    required TextEditingController controller,
    bool required = true,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
      ),
    );
  }

  Future<void> submitBuyingRequest() async {
    if (selectedBrand == null ||
        modelController.text.trim().isEmpty ||
        budgetController.text.trim().isEmpty ||
        locationController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields (marked with *)')),
      );
      return;
    }

    try {
      final newId = await requestService.submitRequest(
        brand: selectedBrand!,
        model: modelController.text.trim(),
        budget: budgetController.text.trim(),
        location: locationController.text.trim(),
        phone: phoneController.text.trim(),
        message: messageController.text.trim(),
      );

      await loadMyRequests();

      if (!mounted) return;

      final shortId = newId.length >= 6 ? newId.substring(0, 6).toUpperCase() : newId.toUpperCase();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Request Submitted Successfully'),
          content: Text('Request ID: #$shortId\nWe will contact you soon.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  selectedBrand = null;
                  modelController.clear();
                  yearFromController.clear();
                  yearToController.clear();
                  budgetController.clear();
                  locationController.clear();
                  phoneController.clear();
                  messageController.clear();
                });
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to submit request: $e')),
      );
    }
  }

  Widget buildBuyRequestTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Find My Dream Car', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => MyRequestsScreen(requests: myRequests, onCancel: cancelRequest),
                  ),
                );
              },
              icon: const Icon(Icons.list_alt, size: 18),
              label: const Text('My Requests'),
            ),
          ],
        ),
        const Text("Tell us what car you want and we'll help you find it.", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 20),
        DropdownButtonFormField<String>(
          initialValue: selectedBrand,
          decoration: InputDecoration(
            labelText: 'Brand *',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            filled: true,
            fillColor: Colors.grey.shade50,
          ),
          items: brands.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
          onChanged: (value) => setState(() => selectedBrand = value),
        ),
        const SizedBox(height: 16),
        formField(label: 'Model', controller: modelController),
        Row(
          children: [
            Expanded(child: formField(label: 'Year From', controller: yearFromController, keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(
              child: formField(label: 'Year To', controller: yearToController, keyboardType: TextInputType.number, required: false),
            ),
          ],
        ),
        formField(label: 'Budget (MMK)', controller: budgetController, keyboardType: TextInputType.number),
        formField(label: 'Location', controller: locationController),
        formField(label: 'Contact Number', controller: phoneController, keyboardType: TextInputType.phone),
        formField(label: 'Additional Message (optional)', controller: messageController, required: false, maxLines: 3),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: submitBuyingRequest,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF071A2B),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Submit Request', style: TextStyle(fontSize: 16)),
          ),
        ),
      ],
    );
  }

  Widget profileMenuItem(IconData icon, String label, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? const Color(0xFF071A2B)),
      title: Text(label, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: onTap,
    );
  }

  Widget buildProfileTab() {
    return ListView(
      children: [
        const SizedBox(height: 24),
        const CircleAvatar(
          radius: 36,
          backgroundColor: Color(0xFFF5F7FA),
          child: Icon(Icons.person, size: 40, color: Color(0xFF071A2B)),
        ),
        const SizedBox(height: 12),
        Center(
          child: Text(userName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        Center(
          child: Text(userPhone, style: const TextStyle(color: Colors.grey)),
        ),
        const SizedBox(height: 24),
        const Divider(),
        profileMenuItem(Icons.edit_outlined, 'Edit Profile', () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => EditProfileScreen(
                currentName: userName,
                currentPhone: userPhone,
                onSave: (name, phone) {
                  setState(() {
                    userName = name;
                    userPhone = phone;
                  });
                },
              ),
            ),
          );
        }),
        profileMenuItem(Icons.favorite_border, 'My Favorites (${favoritedCars.length})', () {
          setState(() => selectedTab = 2);
        }),
        profileMenuItem(Icons.list_alt, 'My Requests (${myRequests.length})', () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => MyRequestsScreen(requests: myRequests, onCancel: cancelRequest),
            ),
          );
        }),
        profileMenuItem(Icons.history, 'Recently Viewed (${recentlyViewed.length})', () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => RecentlyViewedScreen(
                recentlyViewed: recentlyViewed,
                allCars: cars,
                favoritedCars: favoritedCars,
                onFavoriteToggle: toggleFavorite,
              ),
            ),
          );
        }),
        profileMenuItem(Icons.settings_outlined, 'Settings', () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const SettingsScreen()),
          );
        }),
        const Divider(),
        profileMenuItem(Icons.logout, 'Logout', () async {
          await authService.logout();
          if (!mounted) return;
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const LoginScreen()),
            (route) => false,
          );
        }, color: Colors.red),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabTitles = ['CarCarMyanmar', 'Search', 'Favorites', 'Buy Request', 'Profile'];

    final tabs = [
      buildHomeTab(),
      buildSearchTab(),
      buildFavoritesTab(),
      buildBuyRequestTab(),
      buildProfileTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(tabTitles[selectedTab]),
        backgroundColor: const Color(0xFF071A2B),
        foregroundColor: Colors.white,
        actions: selectedTab == 0
            ? [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const NotificationsScreen()),
                );
              },
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
        ]
            : null,
      ),
      body: tabs[selectedTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        onTap: (index) => setState(() => selectedTab = index),
        selectedItemColor: const Color(0xFFD4AF37),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.request_page_outlined), label: 'Buy Request'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
