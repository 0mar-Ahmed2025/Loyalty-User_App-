import 'package:user_app/features/auth/login/data/model/user_model.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final UserModel user;
  ProfileSuccess(this.user);
}

class ProfileError extends ProfileState {
  final String error;
  ProfileError(this.error);
}
