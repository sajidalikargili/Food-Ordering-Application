import 'package:firebase_auth/firebase_auth.dart';
class Authservice {
  final FirebaseAuth auth;
  Authservice({FirebaseAuth? auth}): auth=auth ?? FirebaseAuth.instance;
  Future<void> signOut() async{
     await auth.signOut();
  }
}