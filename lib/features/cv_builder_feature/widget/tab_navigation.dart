import 'package:flutter/material.dart';

class TabNavigation extends StatelessWidget {
  final int selectedIndex;
  final int pressedIndex;
  final Function(int) onTabChanged;
  final Function(int) onTabPressed;

  const TabNavigation({
    super.key,
    required this.selectedIndex,
    required this.pressedIndex,
    required this.onTabChanged,
    required this.onTabPressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;

    return Container(
      width: screenWidth * 0.92,
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xffff6900),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildTabButton(
              0,
              isSmallScreen ? 'Template' : 'Templates',
              screenWidth,
              isSelected: selectedIndex == 0,
            ),
            _buildTabButton(
              1,
              'Edit',
              screenWidth,
              isSelected: selectedIndex == 1,
            ),
            _buildTabButton(
              2,
              'Preview',
              screenWidth,
              isSelected: selectedIndex == 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(int index, String text, double screenWidth, {required bool isSelected}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onTabChanged(index),
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: isSelected ? 44 : 38,
          width: screenWidth * 0.28,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    )
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: screenWidth < 350 ? 14 : 14,
                // fontFamily: 'Sora',
                fontWeight: FontWeight.w600,
                color: isSelected ? const Color(0xffff6900) : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}