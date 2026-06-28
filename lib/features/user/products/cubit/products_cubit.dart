// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/products/cubit/products_state.dart';
import 'package:user_app/features/user/products/data/model/product_model.dart';
import 'package:user_app/features/user/products/data/repo/product_repo.dart';

class GetProductsCubit extends Cubit<ProductsState> {
  GetProductsCubit() : super(ProductsInitial());

  static GetProductsCubit get(context) => BlocProvider.of(context);

  final ProductsRepo repo = ProductsRepo();
  List<ProductModel> products = [];

  Future<void> getAllProducts() async {
    emit(ProductsLoading());

    var result = await repo.getProducts();

    result.fold((errorMsg) => emit(ProductsError(errorMsg)), (productsList) {
      products = productsList;
      emit(ProductsSuccess(productsList));
    });
  }
}
