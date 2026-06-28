import 'package:user_app/features/auth/login/data/model/user_model.dart';

class LoginResponseModel {
  String? status;
  String? accessToken;
  String? refreshToken;
  UserModel? userModel;

  LoginResponseModel({
    this.status,
    this.accessToken,
    this.refreshToken,
    this.userModel,
  });

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    accessToken = json['accessToken'];

    if (json['data'] != null && json['data']['user'] != null) {
      refreshToken = json['data']['user']['refreshToken'];
      userModel = UserModel.fromJson(json['data']['user']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['accessToken'] = accessToken;

    if (userModel != null) {
      data['data'] = {
        "user": userModel!.toJson()..['refreshToken'] = refreshToken,
      };
    }
    return data;
  }
}
