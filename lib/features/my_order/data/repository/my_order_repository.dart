import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code/features/my_order/data/model/order_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
class MyOrderRepository {
 final FirebaseFirestore _firebaseFirestore;
  MyOrderRepository({FirebaseFirestore? firebaseFirestore}):_firebaseFirestore=firebaseFirestore ?? FirebaseFirestore.instance;
   Future<List<OrderModel>> getMyOrders() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final snapshot = await _firebaseFirestore
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .get();

    return snapshot.docs.map((doc) {
      return OrderModel.fromMap(
        doc.data(),
        id: doc.id,
      );
    }).toList();
  }
}