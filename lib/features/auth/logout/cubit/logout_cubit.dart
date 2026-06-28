// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/auth/login/data/repo/auth_repo.dart';
import 'package:user_app/features/auth/logout/cubit/logout_state.dart';

class LogoutCubit extends Cubit<LogoutStates> {
  LogoutCubit() : super(LogoutInitialState());
  static LogoutCubit get(context) => BlocProvider.of(context);

  AuthRepo repo = AuthRepo();

  logout() async {
    var result = await repo.logout();
    result.fold(
      (errorMsg) => emit(LogoutErrorState(error: errorMsg)),
      (msg) => emit(LogoutSuccessState(message: msg)),
    );
  }
}
