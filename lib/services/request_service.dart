import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/request.dart';

class RequestService {
  final _requestsCollection = FirebaseFirestore.instance.collection('requests');

  Future<String> submitRequest({
    required String brand,
    required String model,
    required String budget,
    required String location,
    required String phone,
    required String message,
  }) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      throw Exception('You must be logged in to submit a request.');
    }

    final docRef = await _requestsCollection.add({
      'userId': userId,
      'brand': brand,
      'model': model,
      'budget': budget,
      'location': location,
      'phone': phone,
      'message': message,
      'status': 'Pending',
      'createdAt': FieldValue.serverTimestamp(),
    });

    return docRef.id;
  }

  Future<List<Request>> getMyRequests() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _requestsCollection
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => Request.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  Future<void> cancelRequest(String requestId) async {
    await _requestsCollection.doc(requestId).update({'status': 'Cancelled'});
  }
}
