import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/admin_management/cubits/users/user_state.dart';
import 'package:user_app/shared/models/user_model.dart';
import 'package:user_app/shared/repos/user_repo.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepo repo;
  UserCubit(this.repo) : super(UserInitial());

  void fetchUsers() async {
    emit(UserLoading());
    try {
      final users = await repo.getAllUsers();
      emit(UserLoaded(users));
    } catch (e) {
      emit(UserLoaded([]));
    }
  }

  void createNewUser(UserModel newUser) async {
    await repo.addUser(newUser);
    fetchUsers();
  }

  void removeUser(String id) async {
    await repo.deleteUser(id);
    fetchUsers();
  }
}
