import 'package:flutter/material.dart';

/// Wrap an alert/dialog widget to enforce a fixed maximum width on large screens.
Widget wrapWithFixedAlert(Widget alert) {
  return Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: alert,
    ),
  );
}
