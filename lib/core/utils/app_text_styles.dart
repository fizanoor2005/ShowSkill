import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Heading Styles
  static TextStyle heading1 = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
  
  static TextStyle heading2 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static TextStyle heading3 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  
  // Body Styles
  static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16,
    color: AppColors.textPrimary,
  );
  
  static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 14,
    color: AppColors.textPrimary,
  );
  
  static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 12,
    color: AppColors.textPrimary,
  );
  
  // Button Styles
  static TextStyle button = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
  
  static TextStyle buttonSmall = GoogleFonts.poppins(
    fontSize: 12,
    color: AppColors.white,
  );
  
  // Label Styles
  static TextStyle label = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.black87,
  );
  
  static TextStyle labelSmall = GoogleFonts.poppins(
    fontSize: 12,
    color: AppColors.greyShade600,
  );
  
  // Hint Styles
  static TextStyle hint = GoogleFonts.poppins(
    color: AppColors.greyShade,
  );
  
  // Link Styles
  static TextStyle link = GoogleFonts.poppins(
    color: AppColors.primary,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle linkMedium = GoogleFonts.poppins(
    color: AppColors.primary,
    fontWeight: FontWeight.w500,
  );
  
  // Subtitle Styles
  static TextStyle subtitle = GoogleFonts.poppins(
    fontSize: 16,
    color: AppColors.greyShade600,
  );
  
  static TextStyle subtitleSmall = GoogleFonts.poppins(
    fontSize: 14,
    color: AppColors.greyShade600,
  );
}
