class Car {
  final String id;
  final String name;
  final String info;
  final String price;
  final String engine;
  final String fuel;
  final String transmission;
  final String description;

  Car({
    required this.id,
    required this.name,
    required this.info,
    required this.price,
    required this.engine,
    required this.fuel,
    required this.transmission,
    required this.description,
  });

  // Converts a Firestore document into a Car object
  factory Car.fromFirestore(String id, Map<String, dynamic> data) {
    return Car(
      id: id,
      name: data['name'] ?? '',
      info: data['info'] ?? '',
      price: data['price'] ?? '',
      engine: data['engine'] ?? '',
      fuel: data['fuel'] ?? '',
      transmission: data['transmission'] ?? '',
      description: data['description'] ?? '',
    );
  }

  // Converts a Car object back into the Map<String,String> format
  // your existing screens (buildCarCard, CarDetailScreen, etc.) already expect
  Map<String, String> toMap() {
    return {
      'name': name,
      'info': info,
      'price': price,
      'engine': engine,
      'fuel': fuel,
      'transmission': transmission,
      'description': description,
    };
  }
}