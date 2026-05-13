import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xffFF6500);
  static const Color primaryLight = Color(0xffFF5F00);
  static const Color primaryVeryLight = Color(0xFFFFD9B3);
  
  // Background Colors
  static const Color background = Colors.white;
  static const Color backgroundGrey = Color(0xffF9FAFB);
  
  // Text Colors
  static const Color textPrimary = Colors.black;
  static const Color textSecondary = Color(0xff4A5565);
  static final Color textDisabled = Colors.black.withOpacity(0.1);
  
  // UI Colors
  static final Color greyLight = Colors.grey.shade200;
  static final Color greyMedium = Colors.grey.shade300;
  static final Color greyShade = Colors.grey[400]!;
  static final Color greyShade600 = Colors.grey[600]!;
  static final Color greyShade50 = Colors.grey[50]!;
  static const Color white = Colors.white;
  static final Color black12 = Colors.black12;
  static final Color black87 = Colors.black87;
  
  // Status Colors
  static const Color success = Colors.green;
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  
  // Hover/Pressed States
  static final Color cardShadow = Colors.black12;
  static final Color primaryWithOpacity = const Color(0xFFFFD9B3).withOpacity(0.2);
  
  // Transparent
  static const Color transparent = Colors.transparent;
}
