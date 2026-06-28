import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:user_app/core/helper/app_navigator.dart';
import 'package:user_app/core/helper/app_pop_up.dart';
import 'package:user_app/core/shared_widgets/custom_btn.dart';
import 'package:user_app/core/utils/app_colors.dart';
import 'package:user_app/core/utils/otp_strings.dart';
import 'package:user_app/features/auth/register/cubit/otp/otp_cubit.dart';
import 'package:user_app/features/auth/register/cubit/otp/otp_state.dart';
import 'package:user_app/features/views/main_layout.dart';

class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final TextEditingController _pinController = TextEditingController();
  final int counter = 59;
  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OtpCubit(),
      child: Scaffold(
        body: BlocConsumer<OtpCubit, OtpState>(
          listener: (context, state) {
            if (state is OtpSuccess) {
              SnackBarPopUp().show(
                context: context,
                message: "login Successfully",
                state: PopUpState.success,
              );
              MyNavigator.goto(
                context,
                MainLayout(),
                type: NavigatorType.pushAndRemoveUntil,
              );
            } else if (state is OtpFailure) {
              SnackBarPopUp().show(
                context: context,
                message: state.error,
                state: PopUpState.error,
              );
            }
          },
          builder: (context, state) {
            var cubit = OtpCubit.get(context);
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 200.h),

                    Container(
                      height: 80.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.email,
                          color: Colors.blueAccent,
                          size: 30.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),

                    Text(
                      "Verify YourEmail",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      OtpStrings.weSentCodeToYourEmail,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 40.h),

                    Center(
                      child: Pinput(
                        controller: cubit.otpCode,
                        length: 4,
                        autofocus: true,
                        defaultPinTheme: PinTheme(
                          width: 60.w,
                          height: 60.h,
                          textStyle: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        focusedPinTheme: PinTheme(
                          width: 60.w,
                          height: 60.h,
                          textStyle: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).primaryColor,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 40.h),

                    state is OtpLoading
                        ? Center(child: CircularProgressIndicator())
                        : CustomBTN(
                            backColor: AppColors.primary,
                            text: OtpStrings.verifyAndContinue,
                            onPressed: () {
                              if (cubit.otpCode.text.length == 4) {
                                context.read<OtpCubit>().verifyCode();
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      OtpStrings.pleaseEnterTheCode,
                                    ),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                              }
                            },
                          ),

                    SizedBox(height: 20.h),
                    Text(OtpStrings.resendCodeWithCounter(counter)),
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
