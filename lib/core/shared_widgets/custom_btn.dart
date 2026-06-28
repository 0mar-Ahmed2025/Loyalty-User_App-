import 'package:flutter/material.dart';
import 'package:user_app/core/utils/app_colors.dart';
import 'package:user_app/core/utils/app_font_style.dart';

class CustomBTN extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CustomBTN({super.key, required this.text, required this.onPressed,  backColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 15,
          shadowColor: AppColors.black.withValues(alpha: 60),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 19,
            fontWeight: AppFontWeight.light,
          ),
        ),
      ),
    );
  }
}
