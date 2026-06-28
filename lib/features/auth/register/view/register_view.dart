// ignore_for_file: prefer_typing_uninitialized_variables, strict_top_level_inference
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_app/core/helper/app_pop_up.dart';
import 'package:user_app/core/helper/app_validator.dart';
import 'package:user_app/core/shared_widgets/custom_btn.dart';
import 'package:user_app/core/shared_widgets/custom_text_form_field.dart';
import 'package:user_app/core/utils/app_colors.dart';
import 'package:user_app/core/utils/app_paddings.dart';
import 'package:user_app/features/auth/register/cubit/register_cubit.dart';
import 'package:user_app/features/auth/register/cubit/register_states.dart';
import 'package:user_app/features/auth/register/view/otp_view.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(
        body: BlocConsumer<RegisterCubit, RegisterStates>(
          listener: (context, state) {
            if (state is RegisterErrorState) {
              SnackBarPopUp().show(
                context: context,
                message: state.error,
                state: PopUpState.error,
              );
            } else if (state is RegisterSuccessState) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OtpView()),
              );
              SnackBarPopUp().show(
                context: context,
                message: 'Registered successfully',
                state: PopUpState.success,
              );
            }
          },
          builder: (context, state) {
            var cubit = RegisterCubit.get(context);
            return SingleChildScrollView(
              child: Form(
                key: cubit.formKey,
                child: Padding(
                  padding: AppPaddings.defaultPadding,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Register Now!",
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 23),
                        CustomTextField(
                          validator: AppValidator.validateRequired,
                          controller: cubit.username,
                          hintText: "User Name",
                          prefixIcon: IconButton(
                            onPressed: null,
                            icon: Icon(Icons.person),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          validator: AppValidator.validateRequired,

                          controller: cubit.email,
                          hintText: "Email",
                          prefixIcon: IconButton(
                            onPressed: null,
                            icon: Icon(Icons.email),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          validator: AppValidator.validateRequired,

                          controller: cubit.password,
                          hintText: "Password",
                          prefixIcon: IconButton(
                            onPressed: null,
                            icon: Icon(Icons.key),
                          ),
                          suffixIcon: IconButton(
                            onPressed: cubit.changePasswordVisibility,
                            icon: cubit.passwordSecure
                                ? Icon(Icons.lock)
                                : Icon(Icons.lock_open),
                          ),
                          obscureText: cubit.passwordSecure,
                        ),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          validator: AppValidator.validateRequired,

                          controller: cubit.confirmPassword,
                          hintText: "Confirm Password",
                          prefixIcon: IconButton(
                            onPressed: null,
                            icon: Icon(Icons.key),
                          ),
                          suffixIcon: IconButton(
                            onPressed: cubit.changeConfirmPasswordVisibility,
                            icon: cubit.confirmPasswordSecure
                                ? Icon(Icons.lock)
                                : Icon(Icons.lock_open),
                          ),
                          obscureText: cubit.confirmPasswordSecure,
                        ),
                        SizedBox(height: 23.h),
                        state is RegisterLoadingState
                            ? CircularProgressIndicator(
                                color: AppColors.primary,
                              )
                            : CustomBTN(
                                text: "Register",
                                onPressed: cubit.register,
                              ),
                        SizedBox(height: 42.h),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
