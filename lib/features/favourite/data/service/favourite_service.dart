import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../product/data/model/product_model.dart';
class FavouriteService {
final FirebaseFirestore firebaseFirestore=FirebaseFirestore.instance;
FirebaseAuth firebaseAuth=FirebaseAuth.instance;
CollectionReference<Map<String,dynamic>> get _favoritRef{
  final user=firebaseAuth.currentUser;
  if(user==null){
  throw Exception('Use is  not logged in');
  }
  return firebaseFirestore.collection('users').doc(user.uid).collection('favorites');
}
Future<void> addFavourite(String productId) async{
  print('add favourit click ${productId}');
  await _favoritRef.doc(productId).set({
     'productId': productId,
     'createdAt': FieldValue.serverTimestamp(),
   });
}
Future<void> removeFavourite(String productId) async{
  await _favoritRef.doc(productId).delete();
}
Future<bool> isFavourite(String productId) async{
 final doc= await _favoritRef.doc(productId).get();
  return doc.exists;
}
Stream<List<String>> getFavouriteIds(){
  return  _favoritRef.snapshots().map((snapshot){
    return snapshot.docs.map((doc)=>doc.id).toList();
  });
}
Future<List<ProductModel>> getFavouriteProducts(
    List<String> favouriteIds) async {

  if (favouriteIds.isEmpty) {
    return [];
  }

  try {
    final snapshot = await FirebaseFirestore.instance
        .collection('products')
        .where(
      FieldPath.documentId,
      whereIn: favouriteIds,
    )
        .get();

    return snapshot.docs.map((doc) {
      return ProductModel.fromFirestore(
        doc.id,
        doc.data(),
      );
    }).toList();

  } catch (e) {
    throw Exception('Failed to load favourite products: $e');
  }
}

}