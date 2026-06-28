import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:user_app/core/cache/cache_helper.dart';
import 'package:user_app/core/cache/cache_keys.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';
import 'package:user_app/features/auth/login/data/model/login_response_model.dart';
import 'package:user_app/features/auth/login/data/model/user_model.dart';
import 'package:user_app/features/auth/logout/model/logout_response_model.dart';

class AuthRepo {
  APIHelper apiHelper = APIHelper();

  Future<Either<String, UserModel>> login({
    required String username,
    required String password,
  }) async {
    try {
      var loginResponse = await apiHelper.postRequest(
        sendRefreshToken: true,
        endPoint: "${EndPoints.auth}/${EndPoints.login}",
        data: {'email': username, 'password': password},
      );

      if (loginResponse.status) {
        // serialization
        var loginResponseModel = LoginResponseModel.fromJson(
          loginResponse.data as Map<String, dynamic>,
        );

        // save tokens
        await CacheHelper.setValue(
          CacheKeys.accessToken,
          loginResponseModel.accessToken!,
        );
        await CacheHelper.setValue(
          CacheKeys.refreshToken,
          loginResponseModel.refreshToken!,
        );

        return Right(loginResponseModel.userModel!);
      } else {
        return left(loginResponse.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, String>> register({
    required String username,
    required String email,
    required String password,
    required String passwordConfirm,

    String? imagePath,
  }) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: "${EndPoints.auth}/${EndPoints.signUp}",
        data: {
          'name': username,
          'email': email,
          'password': password,
          'passwordConfirm': passwordConfirm,
          if (imagePath != null)
            'image': await MultipartFile.fromFile(imagePath),
        },
      );

      if (response.status) {
        // serialization
        return right(response.message);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, String>> logout() async {
    try {
      var logoutResponse = await apiHelper.postRequest(
        isProtected: true,
        endPoint: "${EndPoints.auth}/${EndPoints.logout}",
      );

      if (logoutResponse.status) {
        // serialization
        var logoutResponseModel = LogoutResponseModel.fromJson(
          logoutResponse.data as Map<String, dynamic>,
        );

        // save tokens

        return Right(logoutResponseModel.message!);
      } else {
        return left(logoutResponse.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<String> verifyOtp({required String otpCode}) async {
    await Future.delayed(const Duration(seconds: 2));

    if (otpCode == '1234') {
      return "Account verified successfully";
    } else {
      throw Exception("The code is incorrect, please try again.");
    }
  }
}
