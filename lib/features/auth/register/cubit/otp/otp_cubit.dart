// ignore_for_file: strict_top_level_inference

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/auth/login/data/repo/auth_repo.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpInitial());

  static OtpCubit get(context) => BlocProvider.of(context);

  AuthRepo authRepo = AuthRepo();
  var otpCode = TextEditingController();

  Future<void> verifyCode() async {
    emit(OtpLoading());
    try {
      final result = await authRepo.verifyOtp(otpCode: otpCode.text);
      emit(OtpSuccess(result));
    } catch (e) {
      emit(OtpFailure(e.toString().replaceAll("Exception: ", "")));
    }
  }
}
