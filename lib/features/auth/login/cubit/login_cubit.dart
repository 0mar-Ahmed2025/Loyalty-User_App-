// ignore_for_file: strict_top_level_inference

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/auth/login/cubit/login_state.dart';
import 'package:user_app/features/auth/login/data/repo/auth_repo.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialState());
  static LoginCubit get(context) => BlocProvider.of(context);

  AuthRepo repo = AuthRepo();
  var username = TextEditingController();
  var password = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool passwordSecure = true;

  void changePasswordVisibility() {
    passwordSecure = !passwordSecure;
    emit(ChangePasswordVisibility());
  }

  login() async {
    if (formKey.currentState?.validate() == false) return;
    emit(LoginLoadingState());
    var result = await repo.login(
      username: username.text,
      password: password.text,
    );
    result.fold(
      (errorMsg) => emit(LoginErrorState(error: errorMsg)),
      (model) => emit(LoginSuccessState(userModel: model)),
    );
  }
}
