class ProductModel {
  final String id;
  final String name;
  final double price;
  final String adminId; // Who created this?
  final String categoryId;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.adminId,
    this.categoryId = '',
  });

  factory ProductModel.fromJson(Map<dynamic, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] as num? ?? 0.0).toDouble(),
      adminId: json['adminId'] ?? '',
      categoryId: json['categoryId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'adminId': adminId,
      'categoryId': categoryId,
    };
  }
}
