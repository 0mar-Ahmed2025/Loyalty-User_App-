import 'package:user_app/features/auth/login/data/model/user_model.dart';

abstract class LoginStates {}

class LoginInitialState extends LoginStates {}

class LoginLoadingState extends LoginStates {}

class LoginSuccessState extends LoginStates {
  UserModel userModel;
  LoginSuccessState({required this.userModel});
}

class LoginErrorState extends LoginStates {
  String error;
  LoginErrorState({required this.error});
}

class ChangePasswordVisibility extends LoginStates {}
