import 'package:flutter/material.dart';

class R {
  static bool isDesktop(BuildContext c) => MediaQuery.of(c).size.width >= 1025;
  static bool isTablet(BuildContext c) => MediaQuery.of(c).size.width >= 600 && MediaQuery.of(c).size.width < 1025;
  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < 600;

  static double w(BuildContext c, double percent) => MediaQuery.of(c).size.width * percent;
  static double h(BuildContext c, double percent) => MediaQuery.of(c).size.height * percent;

  static double responsiveFont(BuildContext c, double size) {
    final width = MediaQuery.of(c).size.width;
    if (width >= 1200) return size * 1.15;
    if (width >= 800) return size * 1.05;
    if (width >= 600) return size * 1.0;
    return size * 0.95;
  }
}
