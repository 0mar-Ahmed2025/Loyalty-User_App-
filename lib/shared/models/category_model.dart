class CategoryModel {
  final String id;
  final String name;
  final String adminId;

  CategoryModel({required this.id, required this.name, required this.adminId});

  factory CategoryModel.fromJson(Map<dynamic, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      adminId: json['adminId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'adminId': adminId};
  }
}
