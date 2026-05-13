import 'package:flutter/material.dart';

class ResumeTabNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabChanged;
  final bool isSmallMobile;

  const ResumeTabNavigation({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
    required this.isSmallMobile,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: Implement the tab navigation UI
    return Container();
  }
}
