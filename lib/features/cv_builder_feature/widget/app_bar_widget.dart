
import 'package:flutter/material.dart';
import 'package:showskill/core/controller/resume_controller.dart';
import 'package:provider/provider.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Future<void> _onSave(BuildContext context) async {
    final controller = context.read<ResumeController>();
    await controller.saveResume(context);
  }

  Future<void> _onDownload(BuildContext context) async {
    final controller = context.read<ResumeController>();
    await controller.downloadPDF(context);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        // Breakpoints
        final bool isMobile = width < 600;
        final bool isTablet = width >= 600 && width < 1024;
        final bool isDesktop = width >= 1024;

        // Dynamic sizing based on screen width
        double baseFont = isMobile
            ? 14
            : isTablet
            ? 16
            : 18;

        double buttonHeight = isMobile
            ? 36
            : isTablet
            ? 38
            : 42;

        double iconSize = isMobile
            ? 18
            : isTablet
            ? 20
            : 22;

        double spacing = isMobile
            ? 8
            : isTablet
            ? 12
            : 16;

        return Container(
          color: Colors.white,
          width: double.infinity,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile
                    ? 12
                    : isTablet
                    ? 20
                    : 32,
                vertical: 4,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// TITLE
                  Text(
                    'Show Skills',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: baseFont + 4,
                      color: const Color(0xffff6900),
                      fontFamily: 'sora',
                    ),
                  ),

                  /// ACTION BUTTONS
                  if (isDesktop || isTablet)
                    Row(
                      children: [
                        // SAVE BUTTON
                        _ResponsiveButton(
                          label: 'Save',
                          icon: Icons.save_outlined,
                          color: Colors.white,
                          textColor: const Color(0xffff6900),
                          borderColor: const Color(0xffff6900),
                          height: buttonHeight,
                          iconSize: iconSize,
                          fontSize: baseFont - 2,
                          onTap: () => _onSave(context),
                        ),
                        SizedBox(width: spacing),

                        // DOWNLOAD BUTTON
                        _ResponsiveButton(
                          label: 'Download PDF',
                          icon: Icons.save_alt_outlined,
                          color: const Color(0xffff6900),
                          textColor: Colors.white,
                          borderColor: const Color(0xffff6900),
                          height: buttonHeight,
                          iconSize: iconSize,
                          fontSize: baseFont - 2,
                          onTap: () => _onDownload(context),
                        ),
                      ],
                    )
                  else
                    /// MOBILE ICONS ONLY
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => _onSave(context),
                          icon: Icon(
                            Icons.save_outlined,
                            color: const Color(0xffff6900),
                            size: iconSize,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _onDownload(context),
                          icon: Icon(
                            Icons.download_outlined,
                            color: const Color(0xffff6900),
                            size: iconSize,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// ✅ Reusable responsive button
class _ResponsiveButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color textColor;
  final Color borderColor;
  final double height;
  final double iconSize;
  final double fontSize;
  final VoidCallback onTap;

  const _ResponsiveButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.textColor,
    required this.borderColor,
    required this.height,
    required this.iconSize,
    required this.fontSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: textColor, size: iconSize),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: fontSize,
                fontFamily: 'sora',
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
