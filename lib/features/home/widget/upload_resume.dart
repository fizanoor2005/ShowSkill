import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/features/cv_builder_feature/upload_page.dart';

class UploadResume extends StatefulWidget {
  const UploadResume({super.key});

  @override
  State<UploadResume> createState() => _UploadResumeState();
}

class _UploadResumeState extends State<UploadResume> {
  static const Color primaryColor = Color(0xffFF6500);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    final bool isPortrait = orientation == Orientation.portrait;
    final bool isMobile = size.width < 700;
    final bool isTablet = size.width >= 700 && size.width < 1100;

    /// ---------------- TEXT SIZES ----------------
    final double titleSize = isMobile
        ? (isPortrait ? 24 : 22)
        : isTablet
        ? (isPortrait ? 30 : 26)
        : 34;

    final double subtitleSize = isMobile
        ? (isPortrait ? 14 : 13)
        : isTablet
        ? 16
        : 18;

    final double bodyTextSize = isMobile ? (isPortrait ? 15 : 14) : 16;

    final double buttonTextSize = isMobile ? (isPortrait ? 16 : 15) : 16;

    /// ---------------- PADDING ----------------
    final double horizontalPadding = isMobile
        ? (isPortrait ? size.width * 0.06 : size.width * 0.08)
        : isTablet
        ? size.width * 0.10
        : size.width * 0.16;

    return Scaffold(
      backgroundColor: const Color(0xffF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xffF9FAFB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
              return;
            }
            context.go(AppRoutes.home);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// ---------------- TITLE ----------------
              Text(
                'Get Started with Showskill',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),

              SizedBox(height: size.height * 0.01),

              Text(
                "Let's build your CV.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: subtitleSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: size.height * 0.01),

              /// ---------------- SUBTITLE ----------------
              Text(
                'Choose how you want to get started.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: subtitleSize,
                  color: Colors.grey[600],
                ),
              ),

              SizedBox(height: size.height * 0.05),

              /// ---------------- CARD ----------------
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: _buildCreateCard(
                    size: size,
                    isMobile: isMobile,
                    isPortrait: isPortrait,
                    bodyTextSize: bodyTextSize,
                    buttonTextSize: buttonTextSize,
                  ),
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------------------

  Widget _buildCreateCard({
    required Size size,
    required bool isMobile,
    required bool isPortrait,
    required double bodyTextSize,
    required double buttonTextSize,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        top: size.height * 0.02,
        bottom: size.height * 0.02,
      ),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ---------------- ICON ----------------
              Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.edit_document,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(height: 30),

              /// ---------------- CARD TITLE ----------------
              Text(
                'Start from scratch',
                style: TextStyle(
                  fontSize: isMobile ? (isPortrait ? 22 : 20) : 24,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 6),

              /// ---------------- DESCRIPTION ----------------
              Text(
                "Answer a few simple questions. We'll build your CV step by step - with professional templates to guide you.",
                style: TextStyle(
                  fontSize: bodyTextSize,
                  color: Colors.grey[700],
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 36),

              /// ---------------- BUTTON ----------------
              Center(
                child: SizedBox(
                  width: isMobile ? double.infinity : 260,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 6,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const UploadPage()),
                      );
                    },
                    child: Text(
                      'Start building',
                      style: TextStyle(
                        fontSize: buttonTextSize,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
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
