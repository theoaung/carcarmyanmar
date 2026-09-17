import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/car.dart';

class CarService {
  final _carsCollection = FirebaseFirestore.instance.collection('cars');

  // Fetches all cars once (not live-updating — simplest starting point)
  Future<List<Car>> getAllCars() async {
    final snapshot = await _carsCollection.get();
    return snapshot.docs.map((doc) => Car.fromFirestore(doc.id, doc.data())).toList();
  }
}