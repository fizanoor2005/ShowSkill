import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/utils/app_colors.dart';

class GetStartedPreviewPage extends StatefulWidget {
  const GetStartedPreviewPage({super.key});

  @override
  State<GetStartedPreviewPage> createState() => _GetStartedPreviewPageState();
}

class _GetStartedPreviewPageState extends State<GetStartedPreviewPage> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    final initialIndex = _options.indexWhere((option) => option.isSelected);
    _selectedIndex = initialIndex == -1 ? 0 : initialIndex;
  }

  void _handleContinue(BuildContext context) {
    switch (_selectedIndex) {
      case 0:
        // Build CV — skip UploadResume intro, go directly to UploadPage
        context.push(AppRoutes.uploadPage);
        break;
      case 1:
        // Build Resume — skip StartResume intro, go directly to templates
        context.push(AppRoutes.resumeTemplates);
        break;
      case 2:
        // Build Portfolio — keep existing flow
        context.push(AppRoutes.portfolioButton);
        break;
      default:
        context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar with back button ──────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => context.go(AppRoutes.home),
                    // borderRadius: BorderRadius.circular(12),
                    child: Container(
                      // padding: const EdgeInsets.all(10),
                     
                      child: const Icon(
                        Icons.arrow_back_outlined,
                        // size: 18,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  // balance the back button
                ],
              ),
            ),
            // ── Main content ─────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: _contentMaxWidth,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 24),
                        Text(
                          'Create your professional profile with ShowSkill',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 40,
                            fontWeight: FontWeight.w600,
                            height: 1.15,
                            letterSpacing: -0.5,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Choose what you want to build and create a polished, professional result in minutes',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            height: 1.6,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 36),
                        ..._options.asMap().entries.map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _OptionCard(
                              option: entry.value,
                              isSelected: entry.key == _selectedIndex,
                              onTap: () {
                                setState(() {
                                  _selectedIndex = entry.key;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () => _handleContinue(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              'Continue ',
                              style: GoogleFonts.poppins(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const double _contentMaxWidth = 520.0;

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4,
      width: 4,
      decoration: BoxDecoration(
        color: AppColors.textPrimary,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final _OptionData option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = isSelected ? AppColors.primary : AppColors.greyLight;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withOpacity(0.03)
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: borderColor,
              width: isSelected ? 2.0 : 1.0,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.10),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: option.tint,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(option.icon, size: 26, color: option.iconColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.title,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      option.subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        height: 1.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: isSelected
                    ? Container(
                        key: const ValueKey('checked'),
                        height: 26,
                        width: 26,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: Colors.white,
                        ),
                      )
                    : Container(
                        key: const ValueKey('unchecked'),
                        height: 26,
                        width: 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.greyLight,
                            width: 1.5,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionData {
  const _OptionData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
    required this.iconColor,
    this.isSelected = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;
  final Color iconColor;
  final bool isSelected;
}

const List<_OptionData> _options = [
  _OptionData(
    title: 'Build a CV',
    subtitle:
        'Create a clear and well-structured CV using our guided step-by-step builder',
    icon: Icons.contact_page_outlined,
    tint: Color(0xFFFFEEE6),
    iconColor: AppColors.primary,
    isSelected: true,
  ),
  _OptionData(
    title: 'Build a Resume',
    subtitle:
        'Create a concise and professional resume using clean, ready-made layouts',
    icon: Icons.assignment_outlined,
    tint: Color(0xFFEAF1FF),
    iconColor: Color(0xFF2F6FED),
  ),
  _OptionData(
    title: 'Build a Portfolio',
    subtitle:
        'Create a modern portfolio to present your work, skills, and experience in one place',
    icon: Icons.desktop_windows_outlined,
    tint: Color(0xFFE9F7EF),
    iconColor: Color(0xFF2B7A44),
  ),
];
