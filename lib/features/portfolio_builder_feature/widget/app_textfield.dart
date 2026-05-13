import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
    show AppColors;

class AppTextfield extends StatelessWidget {
  var text, height, width, prefixIcon, maxLines;
  AppTextfield({
    super.key,
    this.height,
    this.prefixIcon,
    this.text,
    this.width,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.0,
      borderRadius: BorderRadius.circular(12),
      // color: AppColors.white,
      child: TextField(
        cursorColor: AppColors.white,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        maxLines: maxLines,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          filled: true,
          fillColor: AppColors.bg,
          hintText: text,
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.85),
            fontWeight: FontWeight.w500,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.white),

            borderRadius: BorderRadius.circular(10),
            // borderSide: BorderSide(color: AppColors.black)
          ),
          focusColor: AppColors.black,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.white),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
