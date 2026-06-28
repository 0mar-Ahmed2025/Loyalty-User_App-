// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/profile/cubits/get_my_profile/get_my_profile_state.dart';
import 'package:user_app/features/user/profile/data/repo/profile_repo.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  static ProfileCubit get(context) => BlocProvider.of(context);

  final ProfileRepository repo = ProfileRepository();

  Future<void> getUserProfile() async {
    emit(ProfileLoading());

    var result = await repo.getUserProfile();

    result.fold(
      (errorMsg) => emit(ProfileError(errorMsg)),
      (userModel) => emit(ProfileSuccess(userModel)),
    );
  }
}
