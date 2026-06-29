import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/core/helper/app_navigator.dart';
import 'package:user_app/core/helper/app_validator.dart';
import 'package:user_app/core/shared_widgets/animated_entrance.dart';
import 'package:user_app/core/shared_widgets/custom_text_btn.dart';
import 'package:user_app/features/auth/login/cubit/login_cubit.dart';
import 'package:user_app/features/auth/login/cubit/login_state.dart';
import 'package:user_app/features/auth/login/data/model/user_model.dart';
import 'package:user_app/features/auth/register/view/register_view.dart';

class LoginBottomSheet extends StatelessWidget {
  final Function(UserModel user) onSuccessLogin;

  const LoginBottomSheet({super.key, required this.onSuccessLogin});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) {
            if (state is LoginSuccessState) {
              Navigator.pop(context);
              onSuccessLogin(state.userModel);
            }
            if (state is LoginErrorState) {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            var cubit = LoginCubit.get(context);
            return SingleChildScrollView(
              child: Form(
                key: cubit.formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const AnimatedEntrance(
                      index: 0,
                      child: Text(
                        'Login Required',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    AnimatedEntrance(
                      index: 1,
                      child: TextFormField(
                        controller: cubit.username,
                        keyboardType: TextInputType.emailAddress,
                        enabled: state is! LoginLoadingState,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: const Icon(Icons.email_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: AppValidator.validateRequired,
                      ),
                    ),
                    const SizedBox(height: 15),

                    AnimatedEntrance(
                      index: 2,
                      child: TextFormField(
                        controller: cubit.password,
                        obscureText: cubit.passwordSecure,
                        enabled: state is! LoginLoadingState,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              cubit.passwordSecure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              cubit.changePasswordVisibility();
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: AppValidator.validateRequired,
                      ),
                    ),
                    const SizedBox(height: 25),

                    AnimatedEntrance(
                      index: 3,
                      child: ElevatedButton(
                        onPressed: state is LoginLoadingState
                            ? null
                            : () {
                                cubit.login();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: state is LoginLoadingState
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    AnimatedEntrance(
                      index: 4,
                      child: CustomTextBtn(
                        text: "Sign in",
                        onPressed: () =>
                            MyNavigator.goto(context, RegisterView()),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
