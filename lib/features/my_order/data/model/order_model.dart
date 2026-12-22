import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:code/features/my_order/data/model/order_item_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final String address;
  final DateTime? createdAt;
  final List<OrderItemModel> items;
  final num subTotal;
  final num deliveryFee;
  final num total;
  final String paymentMethod;
  final String status;

  OrderModel({
    this.id = '',
    required this.userId,
    required this.address,
    this.createdAt,
    required this.items,
    required this.subTotal,
    required this.deliveryFee,
    required this.total,
    required this.paymentMethod,
    required this.status,
  });

  // Order create karte waqt Firestore mein save karne ke liye
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'address': address,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subTotal,
      'deliveryFee': deliveryFee,
      'total': total,
      'paymentMethod': paymentMethod,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  // Firestore se order get karte waqt model banane ke liye
  factory OrderModel.fromMap(
      Map<String, dynamic> data, {
        required String id,
      }) {
    final rawItems = data['items'] as List<dynamic>? ?? [];

    return OrderModel(
      id: id,
      userId: data['userId'] as String? ?? '',
      address: data['address'] as String? ?? '',
      createdAt: _readDate(data['createdAt']),
      items: rawItems
          .whereType<Map>()
          .map(
            (item) => OrderItemModel.fromMap(
          Map<String, dynamic>.from(item),
        ),
      )
          .toList(),
      subTotal: data['subtotal'] as num? ?? 0,
      deliveryFee: data['deliveryFee'] as num? ?? 0,
      total: data['total'] as num? ?? 0,
      paymentMethod: data['paymentMethod'] as String? ?? '',
      status: data['status'] as String? ?? '',
    );
  }

  static DateTime? _readDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    return null;
  }
}