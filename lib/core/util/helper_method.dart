import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import '../../features/my_order/data/model/order_item_model.dart';
class HelperMethod {
static show_toast(String message){
   Fluttertoast.showToast(
     msg: message,
     toastLength: Toast.LENGTH_SHORT,
     gravity: ToastGravity.BOTTOM,
     backgroundColor: Colors.black,
     textColor: Colors.white,
     fontSize: 16.0,
   );
 }
static Future<String> uploadImage(File image) async {
  final uri = Uri.parse(
    'https://api.cloudinary.com/v1_1/dvnv58obu/image/upload',
  );
  final request = http.MultipartRequest('POST', uri)
    ..fields['upload_preset'] = 'cdoevsmr'
    ..files.add(await http.MultipartFile.fromPath('file', image.path));
  final response = await request.send();
  final responseBody = await response.stream.bytesToString();
  if (response.statusCode == 200) {
    final data = jsonDecode(responseBody);
    return data['secure_url'] as String;
  }
  throw Exception('Image upload failed: $responseBody');
}
static List<OrderItemModel> groupOrderItems(List<OrderItemModel> items) {
  final Map<String, OrderItemModel> groupedItems = {};

  for (final item in items) {
    // Same product, same price and same extras
    final key = '${item.productId}_${item.price}_'
        '${item.extras.map((e) => '${e.name}:${e.price}').join('|')}';

    if (groupedItems.containsKey(key)) {
      final existing = groupedItems[key]!;

      groupedItems[key] = OrderItemModel(
        productId: existing.productId,
        name: existing.name,
        image: existing.image,
        price: existing.price,
        quantity: existing.quantity + item.quantity,
        totalPrice: existing.totalPrice + item.totalPrice,
        extras: existing.extras,
      );
    } else {
      groupedItems[key] = item;
    }
  }
  return groupedItems.values.toList();
}
}