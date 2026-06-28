import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';
import 'package:user_app/features/user/products/data/model/product_model.dart';

class ProductsRepo {
  APIHelper apiHelper = APIHelper();

  Future<Either<String, List<ProductModel>>> getProducts() async {
    try {
      var response = await apiHelper.getRequest(endPoint: EndPoints.product);

      var getProductsModel = AllProductsResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );

      if (response.status) {
        return right(getProductsModel.data!.products ?? []);
      } else {
        return left("error${response.message}");
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, String>> createProduct({
    required String name,
    required num price,
    required String categoryId,
    required String description,
    required String fromLocation,
    required String toLocation,
    XFile? image,
  }) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: EndPoints.product,
        isProtected: true,
        isFormData: true,
        data: {
          "name": name,
          "price": price,
          "category": categoryId,
          "description": description,
          "fromLocation": fromLocation,
          "toLocation": toLocation,
          if (image != null)
            "image": await MultipartFile.fromFile(
              image.path,
              filename: image.name,
            ),
        },
      );

      if (response.status) {
        return right(response.message);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, String>> deleteProduct({
    required String productId,
  }) async {
    try {
      var response = await apiHelper.deleteRequest(
        endPoint: 'admin/${EndPoints.product}/$productId',
        isProtected: true,
      );
      if (response.status) {
        return right(response.message);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }




}
