import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addReview({
    required String userId,
    required String productId,
    required String productName,
    required double rating,
    required String comment,
  }) async {
    final userDoc = await _firestore
        .collection('users')
        .doc(userId)
        .get();

    final userName = userDoc.data()?['name'] ?? 'Customer';

    await _firestore.collection('reviews').add({
      'userId': userId,
      'userName': userName,
      'productId': productId,
      'productName': productName,
      'rating': rating,
      'comment': comment,
      'createdAt': FieldValue.serverTimestamp(),
      'isHidden': false,
    });
  }
}