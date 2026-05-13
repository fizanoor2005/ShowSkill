import 'package:flutter/material.dart';

class AppDialogTheme {
  const AppDialogTheme._();

  static const double maxWidth = 460;

  static const DialogThemeData standard = DialogThemeData(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    insetPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    constraints: BoxConstraints(maxWidth: maxWidth),
  );

  static const DialogThemeData portfolio = DialogThemeData(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
  );

  static ThemeData applyStandard(ThemeData theme) {
    return theme.copyWith(dialogTheme: standard);
  }

  static ThemeData applyPortfolioOverride(ThemeData theme) {
    return theme.copyWith(dialogTheme: portfolio);
  }

  static Widget wrapPortfolio(BuildContext context, Widget child) {
    return Theme(
      data: applyPortfolioOverride(Theme.of(context)),
      child: child,
    );
  }
}
