import 'package:user_app/features/user/products/data/model/product_model.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;
  ProductsSuccess(this.products);
}

class ProductsError extends ProductsState {
  final String errorMsg;
  ProductsError(this.errorMsg);
}
