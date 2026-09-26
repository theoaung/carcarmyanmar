class Request {
  final String id;
  final String userId;
  final String brand;
  final String model;
  final String budget;
  final String location;
  final String phone;
  final String message;
  final String status;

  Request({
    required this.id,
    required this.userId,
    required this.brand,
    required this.model,
    required this.budget,
    required this.location,
    required this.phone,
    required this.message,
    required this.status,
  });

  factory Request.fromFirestore(String id, Map<String, dynamic> data) {
    return Request(
      id: id,
      userId: data['userId'] ?? '',
      brand: data['brand'] ?? '',
      model: data['model'] ?? '',
      budget: data['budget'] ?? '',
      location: data['location'] ?? '',
      phone: data['phone'] ?? '',
      message: data['message'] ?? '',
      status: data['status'] ?? 'Pending',
    );
  }

  Map<String, String> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'budget': budget,
      'location': location,
      'phone': phone,
      'message': message,
      'status': status,
    };
  }
}
