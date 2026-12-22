import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:code/features/profile/data/model/user_model.dart';

class ProfileService {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  ProfileService({
    FirebaseFirestore? firestore,
    FirebaseAuth? firebaseAuth,
  })  : firestore = firestore ?? FirebaseFirestore.instance,
        firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Future<UserModel> getUserProfile() async {
    final user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final snapshot =
    await firestore.collection('users').doc(user.uid).get();

    if (!snapshot.exists || snapshot.data() == null) {
      throw Exception('User profile not found');
    }

    return UserModel.fromMap(snapshot.data()!);
  }

  Future<void> updateProfileImage(String imageUrl) async {
    final user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    await firestore.collection('users').doc(user.uid).update({
      'imageUrl': imageUrl,
    });
  }
}