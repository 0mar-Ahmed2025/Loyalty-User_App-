abstract class OtpStrings {
  static const String loginSuccessfully = 'Login successfully';

  static const String verifyYourEmail = 'Verify your email';

  static const String weSentCodeToYourEmail =
      'We sent a 4-digit code to your email.';

  static const String verifyAndContinue = 'Verify & Continue';

  static const String pleaseEnterTheCode = 'Please Enter The Code';

  static String resendCodeWithCounter(int counter) {
    return 'Resend Code (0:$counter)';
  }
}
