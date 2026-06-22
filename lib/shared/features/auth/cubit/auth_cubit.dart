// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/auth/cubit/auth_state.dart';
import 'package:user_app/shared/models/user_model.dart';
import 'package:user_app/shared/repos/auth_repo.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  AuthCubit(this.authRepo) : super(AuthInitial());

  static AuthCubit get(context) => BlocProvider.of(context);

  void checkAuthStatus() {
    final user = authRepo.getCurrentUser();
    user != null ? emit(Authenticated(user)) : emit(UnAuthenticated());
  }

  void login(UserModel user) async {
    await authRepo.login(user);
    emit(Authenticated(user));
  }

  void logout() async {
    await authRepo.logout();
    emit(UnAuthenticated());
  }
}
