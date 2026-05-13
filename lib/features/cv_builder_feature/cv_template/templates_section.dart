import 'package:flutter/material.dart';
import 'package:showskill/core/uitls/app_colour.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card10_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card1_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card2_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card3_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card4_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card5_perview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card6_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card7_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card8_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/cardpreview/card9_preview.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/template.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/widget/app_sizes.dart';

// Sizes Constants

class TemplatesSection extends StatefulWidget {
  final int selectedTemplateIndex;
  final Function(int) onTemplateSelected;
  final VoidCallback? onCustomizePressed;

  const TemplatesSection({
    super.key,
    required this.selectedTemplateIndex,
    required this.onTemplateSelected,
    this.onCustomizePressed,
  });

  @override
  State<TemplatesSection> createState() => _TemplatesSectionState();
}

class _TemplatesSectionState extends State<TemplatesSection>
    with AutomaticKeepAliveClientMixin {
  static const double _templateAspectRatio = 595 / 845;
  // var s = MediaQuery.of(context.size);
  final int _hoveredCardIndex = 0;

  @override
  bool get wantKeepAlive => true;

  void _handleCustomizePressed(int templateId) {
    print("🎨 Customize button clicked for template: $templateId");

    // Make sure we're selecting the correct template
    widget.onTemplateSelected(templateId);
    print("✅ Template selected: $templateId");

    // Force rebuild to ensure preview updates
    setState(() {});

    if (widget.onCustomizePressed != null) {
      print("🚀 Calling onCustomizePressed callback...");
      widget.onCustomizePressed!();
    } else {
      print("❌ onCustomizePressed is NULL - navigation not working");
    }
  }

  double getSafeImageHeight(BuildContext context, bool isMobile) {
    final width = MediaQuery.of(context).size.width;

    if (isMobile) {
      return 150; // mobile safe & fixed
    }

    // desktop / web dynamic scaling
    return (width * 0.22).clamp(160, 240);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final size = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Padding(
        padding: EdgeInsets.only(
          left: size.width * 0.02,
          right: size.width * 0.02,
          top: size.height * 0.01,
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 12,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(color: AppColors.borderColor, width: 1),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final screenWidth = constraints.maxWidth;
              if (screenWidth < 768) {
                return _buildMobileLayout();
              } else {
                return _buildDesktopLayout();
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(
              titleSize: 24,
              subtitleSize: 16,
              isMobile: true,
            ),
            const SizedBox(height: 20),
            _buildTemplatesList(),
            const SizedBox(height: 24),
            // _buildPreviewSection(
            //   previewHeight: 300,
            //   titleSize: 20,
            //   isMobile: true,
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(titleSize: 32, subtitleSize: 18),
          const SizedBox(height: 24),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.85,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildTemplatesGridDesktop()),
                const SizedBox(width: 24),
                Expanded(flex: 2, child: _buildPreviewSectionDesktop()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplatesGridDesktop() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final orientation = MediaQuery.of(context).orientation;

        // Responsive columns based on orientation
        int columns;
        double aspect;

        if (orientation == Orientation.landscape) {
          // Landscape: 2 cards
          columns = 2;
          aspect = 0.80;
        } else {
          // Portrait: 1 card
          columns = 1;
          aspect = 0.80;
        }

        // Enforce a fixed card height so changing card height actually applies.
        final double desiredCardHeight = 400.0;

        return GridView.builder(
          padding: EdgeInsets.zero,
          physics: const AlwaysScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: aspect,
            // mainAxisExtent forces each grid child to the given height
            mainAxisExtent: desiredCardHeight,
          ),
          itemCount: TemplateCategory.templates.length,
          itemBuilder: (context, index) {
            final template = TemplateCategory.templates[index];
            return _buildTemplateCard(
              template: template,
              index: index,
              isMobile: width < 768,
            );
          },
        );
      },
    );
  }

  Widget _buildPreviewSectionDesktop() {
    var s = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        border: Border.all(color: AppColors.borderColor),
        color: AppColors.backgroundWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Preview Header
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: _getPreviewHeaderColor(),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSizes.borderRadius),
                topRight: Radius.circular(AppSizes.borderRadius),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.visibility,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LIVE PREVIEW',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Sora',
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getPreviewTitle(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Sora',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Preview Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.only(
                  left: s.width < 935 ? 1 : 10,
                  right: s.width < 935 ? 1 : 10,
                  top: 20,
                  bottom: 20,
                ),
                child: _buildTemplatePreview(widget.selectedTemplateIndex),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection({
    required double titleSize,
    required double subtitleSize,
    bool isMobile = false,
  }) {
    final titleStyle = isMobile
        ? TextStyle(
            color: AppColors.textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            fontFamily: 'Poppins',
            height: 1.2,
          )
        : TextStyle(
            fontFamily: 'Poppins',
            fontSize: titleSize,
            fontWeight: FontWeight.w600,
            height: 1.15,
            color: AppColors.textPrimary,
          );

    final subtitleStyle = isMobile
        ? TextStyle(
            color: AppColors.textSecondary,
            fontSize: subtitleSize,
            fontWeight: FontWeight.w400,
            fontFamily: 'Poppins',
            height: 1.5,
          )
        : TextStyle(
            fontFamily: 'Poppins',
            fontSize: subtitleSize,
            fontWeight: FontWeight.w400,
            height: 1.6,
            color: AppColors.textSecondary,
          );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose your CV template.',
                style: titleStyle,
              ),
              const SizedBox(height: 8),
              Text(
                'Every template is professionally designed and ready to download.',
                style: subtitleStyle,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTemplatePreview(int templateId) {
    print("🔄 Building preview for template ID: $templateId");

    if (templateId == 0) {
      print("ℹ️ No template selected, showing empty preview");
      return _buildEmptyPreview();
    }

    if (templateId < 1 || templateId > TemplateCategory.templates.length) {
      print("❌ Invalid template ID: $templateId");
      return _buildErrorPreview();
    }

    Template selectedTemplate = TemplateCategory.templates[templateId - 1];

    switch (templateId) {
      case 1:
        return Card1Preview();
      case 2:
        return Card2Preview();
      case 3:
        return Card3Preview();
      case 4:
        return Card4Preview();
      case 5:
        return Card5Perview();
      case 6:
        return Card6Preview();
      case 7:
        return Card7Preview();
      case 8:
        return Card8Preview();
      case 9:
        return Card9Preview();
      case 10:
        return Card10Preview();
      default:
        // This case should never execute because of validation above
        return _buildErrorPreview();
    }
  }

  Widget _buildTemplatesList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: TemplateCategory.templates.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: _buildTemplateCard(
            template: TemplateCategory.templates[index],
            index: index,
            isMobile: true,
          ),
        );
      },
    );
  }

  Widget _buildTemplateCard({
    required Template template,
    required int index,
    required bool isMobile,
  }) {
    final selected = widget.selectedTemplateIndex == template.id;

    final double imageHeight = 280.0;
    final double buttonHeight = 42.0;
    final double titleFont = 18.0;

    final imageWidget = isMobile
        ? AspectRatio(
            aspectRatio: _templateAspectRatio,
            child: Image.asset(
              template.imagePath,
              fit: BoxFit.fitHeight,
              alignment: Alignment.topCenter,
              width: double.infinity,
            ),
          )
        : SizedBox(
            height: imageHeight,
            child: Image.asset(
              template.imagePath,
              width: double.infinity,
              fit: BoxFit.fitHeight,
            ),
          );

    return Container(
      width: isMobile ? double.infinity : 420,
      child: GestureDetector(
        onTap: () {
          widget.onTemplateSelected(template.id);
          setState(() {});
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? const Color(0xffFF6500) : AppColors.borderColor,
              width: selected ? 2.5 : 1,
            ),
            boxShadow: [
              if (selected)
                BoxShadow(
                  color: AppColors.primaryPurple.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: imageWidget,
                ),
            
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: titleFont,
                          fontFamily: 'Poppins',
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
            
                // Single Customize button (full width)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SizedBox(
                    height: buttonHeight,
                    child: ElevatedButton.icon(
            onPressed: () => _handleCustomizePressed(template.id - 1),

                      // icon: Icon(Icons.brush_outlined, size: (titleFont + 2) * (orientation == Orientation.landscape ? 0.9 : 1.0), color: Colors.white),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Use this template',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.hoverOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: selected ? 6 : 2,
                        shadowColor: AppColors.hoverOrange.withOpacity(0.24),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreviewSection({
    required double previewHeight,
    required double titleSize,
    bool isMobile = false,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        border: Border.all(color: AppColors.borderColor),
        color: AppColors.backgroundWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Preview Header
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: _getPreviewHeaderColor(),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSizes.borderRadius),
                topRight: Radius.circular(AppSizes.borderRadius),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.visibility, color: Colors.white, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LIVE PREVIEW',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Sora',
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _getPreviewTitle(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Sora',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Preview Content
          SizedBox(
            height: previewHeight,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildTemplatePreview(widget.selectedTemplateIndex),
              ),
            ),
          ),
          // Customize Button for Mobile (only show if template is selected)
          if (isMobile && widget.selectedTemplateIndex != 0)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      _handleCustomizePressed(widget.selectedTemplateIndex),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _getTemplateColor(
                      widget.selectedTemplateIndex,
                    ),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 4,
                    shadowColor: _getTemplateColor(
                      widget.selectedTemplateIndex,
                    ).withOpacity(0.4),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.edit, size: 18),
                      const SizedBox(width: 10),
                      Text(
                        "Customize This Template",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Sora',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Helper methods for preview section
  Color _getPreviewHeaderColor() {
    if (widget.selectedTemplateIndex == 0) {
      return AppColors.textSecondary; // Grey color when no template selected
    }
    return _getTemplateColor(widget.selectedTemplateIndex - 1);
  }

  String _getPreviewTitle() {
    if (widget.selectedTemplateIndex <= 0) {
      return "No Template Selected";
    }
    if (widget.selectedTemplateIndex >= 0 &&
        widget.selectedTemplateIndex < TemplateCategory.templates.length) {
      return TemplateCategory.templates[widget.selectedTemplateIndex - 1].title;
    }
    return "Invalid Template";
  }

  Color _getTemplateColor(int templateId) {
    final colors = [
      AppColors.primaryPurple,
      AppColors.primaryOrange,
      const Color(0xFF00A86B), // Green
      const Color(0xFF2196F3), // Blue
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFF44336), // Red
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFFFF9800), // Amber
      const Color(0xFF795548), // Brown
      const Color(0xFF009688), // Teal
    ];
    return colors[templateId % colors.length];
  }

  // Preview widgets
  Widget _buildEmptyPreview() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.description,
            color: AppColors.textSecondary.withOpacity(0.5),
            size: 64,
          ),
          const SizedBox(height: 20),
          Text(
            'Select a Template',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Click on any template from the left to preview it here',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// Confirm before popping the templates screen
  Future<bool> _onWillPop() async {
    // You can add checks here to detect unsaved changes and show different messages
    final shouldPop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave templates?'),
        content: const Text('Are you sure you want to go back? Any unsaved changes will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );

    return shouldPop ?? false;
  }

  Widget _buildErrorPreview() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.red, size: 48),
          const SizedBox(height: 16),
          Text(
            'Template Not Found',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The selected template is not available',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
