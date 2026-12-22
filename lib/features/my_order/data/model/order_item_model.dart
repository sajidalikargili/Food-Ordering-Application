import 'package:code/features/my_order/data/model/order_extra_model.dart';

class OrderItemModel {
  final String productId;
  final String name;
  final String image;
  final num price;
  final int quantity;
  final num totalPrice;
  final List<OrderExtraModel> extras;

  OrderItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.totalPrice,
    required this.extras,
  });

  // Order create karte waqt item ko Map mein convert karega
  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'name': name,
      'image': image,
      'price': price,
      'quantity': quantity,
      'totalPrice': totalPrice,
      'extras': extras.map((extra) => extra.toMap()).toList(),
    };
  }

  // Firestore se item read karte waqt model banayega
  factory OrderItemModel.fromMap(Map<String, dynamic> data) {
    final rawExtras = data['extras'] as List<dynamic>? ?? [];

    return OrderItemModel(
      productId: data['productId'] as String? ?? '',
      name: data['name'] as String? ?? '',
      image: data['image'] as String? ?? '',
      price: data['price'] as num? ?? 0,
      quantity: (data['quantity'] as num?)?.toInt() ?? 0,
      totalPrice: data['totalPrice'] as num? ?? 0,
      extras: rawExtras
          .whereType<Map>()
          .map(
            (extra) => OrderExtraModel.fromMap(
          Map<String, dynamic>.from(extra),
        ),
      )
          .toList(),
    );
  }
}