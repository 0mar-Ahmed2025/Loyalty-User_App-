import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';

class CategoryRepo {
  final CollectionReference _categoriesCollection =
      FirebaseFirestore.instance.collection('categories');

  Future<List<CategoryModel>> getAllCategories() async {
    final querySnapshot = await _categoriesCollection.get();
    return querySnapshot.docs
        .map((doc) => CategoryModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  Future<void> addCategory(CategoryModel category) async {
    await _categoriesCollection.doc(category.id).set(category.toJson());
  }
}
