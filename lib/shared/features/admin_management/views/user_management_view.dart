// ignore_for_file: dead_code

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/shared/features/admin_management/cubits/users/user_cubit.dart';
import 'package:user_app/shared/features/admin_management/cubits/users/user_state.dart';
import 'package:user_app/shared/features/auth/cubit/auth_cubit.dart';
import 'package:user_app/shared/features/auth/cubit/auth_state.dart';

class UserManagementView extends StatelessWidget {
  const UserManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final currentUserId = (authState is Authenticated) ? authState.user.id : '';

    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        if (state is UserLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is UserLoaded) {
          if (state.users.isEmpty) {
            return const Center(child: Text("No users found."));
          }
          return ListView.builder(
            itemCount: state.users.length,
            itemBuilder: (context, index) {
              final user = state.users[index];
              final isMe = user.id == currentUserId;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _getRoleColor(user.role),
                    child: Text(
                      user.name.isNotEmpty
                          ? user.name.substring(0, 1).toUpperCase()
                          : "?",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    user.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Role: ${user.role.toUpperCase()}"),
                  trailing: isMe
                      ? const Chip(
                          label: Text(
                            "You",
                            style: TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.purple,
                        )
                      : IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            context.read<UserCubit>().removeUser(user.id);
                          },
                        ),
                ),
              );
            },
          );
        }
        return const Center(child: Text("Something went wrong."));
      },
    );
  }

  Color _getRoleColor(String role) {
    if (role == 'super admin') return Colors.purple;
    if (role == 'admin') return Colors.indigo;
    return Colors.teal;
  }
}
