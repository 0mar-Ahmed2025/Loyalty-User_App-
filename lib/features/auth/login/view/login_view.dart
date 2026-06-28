// // ignore_for_file: unused_local_variable

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:test_app/core/helper/app_navigator.dart';
// import 'package:test_app/core/helper/app_pop_up.dart';
// import 'package:test_app/core/helper/app_validator.dart';
// import 'package:test_app/core/shared_widgets/custom_btn.dart';
// import 'package:test_app/core/shared_widgets/custom_text_btn.dart';
// import 'package:test_app/core/shared_widgets/custom_text_form_field.dart';
// import 'package:test_app/core/utils/app_colors.dart';
// import 'package:test_app/core/utils/app_paddings.dart';
// import 'package:test_app/features/auth/login/cubit/login_cubit.dart';
// import 'package:test_app/features/auth/login/cubit/login_state.dart';
// import 'package:test_app/features/auth/register/view/register_view.dart';
// import 'package:test_app/features/home/views/dashboard.dart';
// import 'package:user_app/features/auth/login/cubit/login_cubit.dart';
// // import 'package:to_do/core/shared_widgets/custom_btn.dart';
// // import 'package:to_do/core/shared_widgets/custom_svg_wrapper.dart';
// // import 'package:to_do/core/shared_widgets/custom_text_btn.dart';
// // import 'package:to_do/core/shared_widgets/custom_text_field.dart';
// // import 'package:to_do/core/shared_widgets/default_app_picture.dart';
// // import 'package:to_do/core/translation/translation_keys.dart';
// // import 'package:to_do/core/utils/app_colors.dart';
// // import 'package:to_do/core/utils/app_font_styles.dart';
// // import 'package:to_do/core/utils/app_icons.dart';
// // import 'package:to_do/core/utils/app_paddings.dart';
// // import 'package:to_do/features/auth/views/register_view.dart';
// // import 'package:to_do/features/home/cubits/get_tasks_cubit/get_tasks_cubit.dart';
// // import 'package:to_do/features/home/views/home_view.dart';
// // import 'package:to_do/features/home/views/main_layout.dart';

// class LoginView extends StatelessWidget {
//   const LoginView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => LoginCubit(),
//       child: Scaffold(
//         body: BlocConsumer<LoginCubit, LoginStates>(
//           listener: (context, state) {
//             if (state is LoginErrorState) {
//               SnackBarPopUp().show(
//                 context: context,
//                 message: state.error,
//                 state: PopUpState.error,
//               );
//             } else if (state is LoginSuccessState) {
//               final userModel = state.userModel;
//               SnackBarPopUp().show(
//                 context: context,
//                 message: 'Login successfully\n Welcome ${state.userModel.name}',
//                 state: PopUpState.success,
//               );
//               MyNavigator.goto(
//                 context,
//                 Dashboard(user: userModel),
//                 type: NavigatorType.pushAndRemoveUntil,
//               );
//             }
//           },
//           builder: (context, state) {
//             var cubit = LoginCubit.get(context);
//             return SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   SizedBox(height: 200),
//                   Padding(
//                     padding: AppPaddings.defaultPadding,
//                     child: Form(
//                       key: cubit.formKey,
//                       child: Column(
//                         children: [
//                           Text(
//                             "Welcome Back",
//                             style: TextStyle(
//                               fontSize: 32.sp,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.black,
//                             ),
//                           ),
//                           SizedBox(height: 23),

//                           CustomTextField(
//                             controller: cubit.username,
//                             hintText: "Email",
//                             validator: AppValidator.validateRequired,
//                             prefixIcon: IconButton(
//                               onPressed: null,
//                               icon: Icon(Icons.email),
//                             ),
//                           ),
//                           SizedBox(height: 23),

//                           CustomTextField(
//                             controller: cubit.password,
//                             hintText: "Password",
//                             validator: AppValidator.validateRequired,
//                             prefixIcon: IconButton(
//                               onPressed: null,
//                               icon: Icon(Icons.lock),
//                             ),
//                           ),

//                           SizedBox(height: 50),
//                           state is LoginLoadingState
//                               ? Padding(
//                                   padding: EdgeInsets.symmetric(vertical: 10),
//                                   child: CircularProgressIndicator(
//                                     color: AppColors.primary,
//                                   ),
//                                 )
//                               : CustomBTN(
//                                   text: "Login",
//                                   onPressed: cubit.login,
//                                 ),
//                           SizedBox(height: 42),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 "Dont Have an Account ?",
//                                 style: TextStyle(
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.bold,
//                                   color: AppColors.black,
//                                 ),
//                               ),
//                               CustomTextBtn(
//                                 text: "Sign Up",
//                                 // textColor: Colors.black,
//                                 onPressed: () {
//                                   MyNavigator.goto(
//                                     context,
//                                     RegisterView(),
//                                     type: NavigatorType.push,
//                                   );
//                                 },
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
