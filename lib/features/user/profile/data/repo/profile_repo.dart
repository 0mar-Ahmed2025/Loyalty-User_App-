import 'package:dartz/dartz.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';
import 'package:user_app/features/auth/login/data/model/user_model.dart';

class ProfileRepository {
  final APIHelper apiHelper = APIHelper();

  Future<Either<String, UserModel>> getUserProfile() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.userProfile,
        isProtected: true,
      );

      if (response.status) {
        final responseMap = response.data as Map<String, dynamic>;
        final userData = responseMap['data']['user'] as Map<String, dynamic>;

        return right(UserModel.fromJson(userData));
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }
}
