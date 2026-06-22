import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/products/cubit/product_state.dart';
import 'package:user_app/shared/models/product_model.dart';
import 'package:user_app/shared/repos/log_repo.dart';
import 'package:user_app/shared/repos/product_repo.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepo repo;
  final LogRepo logRepo;

  ProductCubit(this.repo, this.logRepo) : super(ProductInitial());

  void fetchProducts() async {
    emit(ProductLoading());
    try {
      final products = await repo.getAllProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      
      emit(ProductLoaded([]));
    }
  }

  void saveProduct(ProductModel product, String adminName) async {
    await repo.addOrUpdateProduct(product);
    await logRepo.logAction(adminName, "Added product: ${product.name}");
    fetchProducts();
  }

  void deleteProduct(String id, String adminName) async {
    await repo.deleteProduct(id);
    await logRepo.logAction(adminName, "Deleted a product");
    fetchProducts();
  }
}
