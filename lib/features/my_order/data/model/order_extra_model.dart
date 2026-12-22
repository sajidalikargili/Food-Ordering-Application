class OrderExtraModel {
  final String name;
  final num price;

  OrderExtraModel({
    required this.name,
    required this.price,
  });

  // Firestore mein save karne ke liye
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
    };
  }
  factory OrderExtraModel.fromMap(Map<String, dynamic> data) {
    return OrderExtraModel(
      name: data['name'] as String? ?? '',
      price: data['price'] as num? ?? 0,
    );
  }
}