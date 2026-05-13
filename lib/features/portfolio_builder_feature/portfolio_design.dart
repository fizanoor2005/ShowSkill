import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/features/portfolio_builder_feature/kabeerportfolio.dart';
import 'package:showskill/features/portfolio_builder_feature/main_dashboard_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/porifolio_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/portfolio.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/portfolio_card.dart';

class PortfolioDesign extends StatelessWidget {
  final List<Map<String, dynamic>>? cvData;
  const PortfolioDesign({super.key, this.cvData});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    final screenWidth = size.width;

    final bool isPortrait = orientation == Orientation.portrait;
    final bool isMobile = screenWidth < 700;
    final bool isTablet = screenWidth >= 700 && screenWidth < 1100;

    /// ---------------- TEXT SIZES ----------------
    final double titleSize = isMobile
        ? (isPortrait ? 28 : 24)
        : isTablet
        ? (isPortrait ? 32 : 28)
        : 36;

    final double subtitleSize = isMobile
        ? (isPortrait ? 14 : 13)
        : isTablet
        ? 15
        : 16;

    final double buttonTextSize = isMobile ? (isPortrait ? 14 : 13) : 15;

    /// ---------------- SPACING ----------------
    final double verticalSpacing = isMobile
        ? (isPortrait ? size.height * 0.03 : size.height * 0.04)
        : size.height * 0.05;

    final images = [
      'assets/images/p4.png',
      'assets/images/p3.png',
      'assets/images/p2.png',
      'assets/images/p5.png',
    ];

    final imageslinks = {
      'assets/images/p4.png': 'p2',
      'assets/images/p3.png': 'p3',
      'assets/images/p2.png': 'p4',
      'assets/images/p5.png': 'p5',
    };

    final double cardWidth = isMobile
        ? (screenWidth - 48) // Full width with padding
        : isTablet
        ? 380.w
        : 435.w;
    final double cardHeight = isMobile ? 260.h : 250.h;

    void openportfolio(BuildContext context, String id) {
      switch (id) {
        case 'p1':
          context.push('/fiza-portfolio');
          break;
        case 'p2':
          context.push('/kabeer-portfolio');
          break;
        case 'p3':
          context.push('/fiza-portfolio');
          break;
        case 'p4':
          context.push('/main-dashboard');
          break;
        case 'p5':
          context.push('/portfolio-screen');
          break;
        default:
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Portfolio not found")));
      }
    }

    void selecttemplate(BuildContext context, String id) {
      switch (id) {
        case 'p1':
          context.push('/fiza-portfolio', extra: cvData);
          break;
        case 'p2':
          context.push('/kabeer-portfolio', extra: cvData);
          break;
        case 'p3':
          context.push('/fiza-portfolio', extra: cvData);
          break;
        case 'p4':
          context.push('/main-dashboard', extra: cvData);
          break;
        case 'p5':
          context.push('/portfolio-screen', extra: cvData);
          break;
        default:
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Portfolio not found")));
      }
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: isMobile ? 20 : 24,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      backgroundColor: const Color(0xffFF6500), // Using primary color
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: size.height * (isMobile ? 0.02 : 0.04)),

            /// Headline
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24),
              child: Text(
                'Pick a look for your personal website.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontSize: titleSize,
                  height: 1.2,
                  fontFamily: 'Poppins',
                ),
              ),
            ),

            SizedBox(height: size.height * 0.02),

            /// Subtitle
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 32),
              child: Text(
                'Choose a template that matches your style. Every design is mobile-friendly and built to impress.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: subtitleSize,
                  height: 1.6,
                  fontFamily: 'Poppins',
                ),
              ),
            ),

            SizedBox(height: size.height * (isMobile ? 0.05 : 0.08)),

            /// Cards Grid
            LayoutBuilder(
              builder: (context, constraints) {
                final screenWidth = MediaQuery.of(context).size.width;
                final screenHeight = MediaQuery.of(context).size.height;
                final isPortrait = screenHeight > screenWidth;
                final spacing = 16.0;
                final cardSpacing = isMobile ? 20.0 : 30.0;
                final smallscreen = screenWidth < 1100;

                // Portrait
                if (isPortrait) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 24,
                    ),
                    child: Column(
                      children: images
                          .map(
                            (img) => Padding(
                              padding: EdgeInsets.only(bottom: cardSpacing),
                              child: Column(
                                children: [
                                  /// Card
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: SizedBox(
                                      width: double.infinity,
                                      height: cardHeight,
                                      child: PortfolioCard(
                                        imagePath: img,
                                        width: double.infinity,
                                        height: cardHeight,
                                        link: imageslinks[img]!,
                                        onpreview: null,
                                        onselect: null,
                                      ),
                                    ),
                                  ),

                                  if (smallscreen) SizedBox(height: 16),

                                  /// Buttons for small screens
                                  if (smallscreen)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        _buildActionButton(
                                          text: "Preview",
                                          onPressed: () => openportfolio(
                                            context,
                                            imageslinks[img]!,
                                          ),
                                          isMobile: isMobile,
                                          buttonTextSize: buttonTextSize,
                                        ),
                                        SizedBox(width: screenWidth * 0.04),
                                        _buildActionButton(
                                          text: "Use this template",
                                          onPressed: () => selecttemplate(
                                            context,
                                            imageslinks[img]!,
                                          ),
                                          isMobile: isMobile,
                                          buttonTextSize: buttonTextSize,
                                          isPrimary: true,
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  );
                }

                // Landscape
                double cardW = screenWidth < 960
                    ? (screenWidth / 2) - spacing * 2
                    : cardWidth;

                return Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 24,
                    ),
                    child: Wrap(
                      spacing: spacing,
                      runSpacing: cardSpacing,
                      alignment: WrapAlignment.center,
                      children: images
                          .map(
                            (img) => Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: SizedBox(
                                    width: cardW,
                                    height: cardHeight,
                                    child: PortfolioCard(
                                      imagePath: img,
                                      width: cardW,
                                      height: cardHeight,
                                      link: imageslinks[img]!,
                                      onpreview: (id) =>
                                          openportfolio(context, id),
                                      onselect: (id) =>
                                          selecttemplate(context, id),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: size.height * 0.1),
          ],
        ),
      ),
    );
  }

  /// Helper widget for consistent button styling
  Widget _buildActionButton({
    required String text,
    required VoidCallback onPressed,
    required bool isMobile,
    required double buttonTextSize,
    bool isPrimary = false,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? Colors.white : Colors.transparent,
        foregroundColor: isPrimary ? const Color(0xffFF6500) : Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 24,
          vertical: isMobile ? 12 : 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(color: Colors.white, width: 1.5),
        ),
        elevation: isPrimary ? 4 : 0,
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(fontSize: buttonTextSize, fontWeight: FontWeight.w600),
      ),
    );
  }
}
