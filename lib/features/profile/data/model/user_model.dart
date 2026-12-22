class UserModel {
  final String email;
  final String name;
  final String? imageUrl;

  UserModel({
    required this.email,
    required this.name,
    this.imageUrl,
  });

  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      email: data['email'] as String? ?? '',
      name: data['name'] as String? ?? '',
      imageUrl: data['imageUrl'] as String?,
    );
  }
}