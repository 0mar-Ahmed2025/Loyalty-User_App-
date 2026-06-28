// ignore_for_file: strict_top_level_inference

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/auth/login/data/repo/auth_repo.dart';
import 'package:user_app/features/auth/register/cubit/register_states.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());
  static RegisterCubit get(context) => BlocProvider.of(context);

  AuthRepo repo = AuthRepo();
  var username = TextEditingController();
  var email = TextEditingController();
  var password = TextEditingController();
  var confirmPassword = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? imagePath;

  bool passwordSecure = true;
  bool confirmPasswordSecure = true;
  bool isLoading = false;

  void changePasswordVisibility() {
    passwordSecure = !passwordSecure;
    emit(ChangePasswordVisibility());
  }

  void changeConfirmPasswordVisibility() {
    confirmPasswordSecure = !confirmPasswordSecure;
    emit(ChangeConfirmPasswordVisibility());
  }

  register() async {
    if (formKey.currentState?.validate() == false) return;
    emit(RegisterLoadingState());
    var result = await repo.register(
      username: username.text,
      email: email.text,
      password: password.text,
      passwordConfirm: confirmPassword.text,
      imagePath: imagePath,
    );
    result.fold(
      (errorMsg) => emit(RegisterErrorState(errorMsg)),
      (successMsg) => emit(RegisterSuccessState(successMsg)),
    );
  }
}
