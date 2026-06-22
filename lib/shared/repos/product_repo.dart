import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductRepo {
  final CollectionReference _productsCollection =
      FirebaseFirestore.instance.collection('products');

  Future<List<ProductModel>> getAllProducts() async {
    final querySnapshot = await _productsCollection.get();
    return querySnapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  Future<void> addProduct(ProductModel product) async {
    await _productsCollection.doc(product.id).set(product.toJson());
  }

  Future<void> deleteProduct(String id) async {
    await _productsCollection.doc(id).delete();
  }

  Future<void> addOrUpdateProduct(ProductModel product) async {
    await _productsCollection.doc(product.id).set(product.toJson());
  }
}
