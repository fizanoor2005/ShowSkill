import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";

class AppTextStyles {
  static TextStyle headerTextStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
  }) {
    return GoogleFonts.rubik(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight,
      color: color,
    );
  }

  //  first text
  static TextStyle monteseratTextStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle monteseratStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight,
      color: color,
    );
  }

  // app bar
  static TextStyle HeadingStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
  }) {
    return GoogleFonts.rubik(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle NormalTextStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
  }) {
    return GoogleFonts.signikaNegative(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight,
      color: color,
      letterSpacing: 1,
      wordSpacing: 1,
    );
  }

  static TextStyle NormalStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
  }) {
    return GoogleFonts.quicksand(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle simpletextStyle({
    required Color color,
    FontWeight? fontWeight,
    num? fontsize,
    num? letterSpacing,
    num? wordSpacing,
  }) {
    return GoogleFonts.raleway(
      fontSize: fontsize?.toDouble(),
      fontWeight: fontWeight ?? FontWeight.bold,
      letterSpacing: letterSpacing?.toDouble(),
      wordSpacing: wordSpacing?.toDouble(),
      color: color,
    );
  }
}
