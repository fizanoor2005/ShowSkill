import 'package:flutter/material.dart';
import 'package:showskill/core/models/resume_model.dart';
import 'package:showskill/core/uitls/app_colour.dart';
import 'package:showskill/features/resume_builder_feature/resume_template/legacy_resume_template_preview.dart';
import 'package:showskill/features/resume_builder_feature/resume_template/resume_template_renderer.dart';

class _ResumeTemplate {
  final int id;
  final String title;
  final Color accentColor;
  final String? imagePath;

  const _ResumeTemplate({
    required this.id,
    required this.title,
    required this.accentColor,
    this.imagePath,
  });
}

class ResumeTemplatesSection extends StatefulWidget {
  final int selectedTemplateIndex;
  final Function(int) onTemplateSelected;
  final VoidCallback? onCustomizePressed;

  const ResumeTemplatesSection({
    super.key,
    required this.selectedTemplateIndex,
    required this.onTemplateSelected,
    this.onCustomizePressed,
  });

  @override
  State<ResumeTemplatesSection> createState() => _ResumeTemplatesSectionState();
}

class _ResumeTemplatesSectionState extends State<ResumeTemplatesSection>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  static const List<_ResumeTemplate> _templates = [
    _ResumeTemplate(
      id: 1,
      title: 'Executive Violet',
      accentColor: Color(0xff8055a2),
      imagePath: 'assets/images/templates/resume_template_6.PNG',
    ),
    _ResumeTemplate(
      id: 2,
      title: 'Summit Blue',
      accentColor: Color(0xff3f63ad),
      imagePath: 'assets/images/templates/resume_template_7.png',
    ),
    _ResumeTemplate(
      id: 3,
      title: 'Metro Minimal',
      accentColor: Color(0xff333333),
      imagePath: 'assets/images/templates/resume_template_8.PNG',
    ),
    _ResumeTemplate(
      id: 4,
      title: 'Heritage Ledger',
      accentColor: Color(0xff444444),
      imagePath: 'assets/images/templates/resume_template_9.jpg',
    ),
    _ResumeTemplate(
      id: 5,
      title: 'Copper Horizon',
      accentColor: Color(0xffba4b2f),
      imagePath: 'assets/images/templates/resume_template_10.jpg',
    ),
    _ResumeTemplate(
      id: 6,
      title: 'Studio Azure',
      accentColor: Color(0xff1d4ed8),
      imagePath: 'assets/images/templates/resume_template_11.PNG',

    ),
    _ResumeTemplate(
      id: 7,
      title: 'Classic Serif',
      accentColor: Color(0xff1f3f74),
      imagePath: 'assets/images/templates/resume_template_12.PNG',

    ),
    _ResumeTemplate(
      id: 8,
      title: 'Finance Grid',
      accentColor: Color(0xff1e3a8a),
      imagePath: 'assets/images/templates/resume_template_13.PNG',

    ),
    _ResumeTemplate(
      id: 9,
      title: 'Research Line',
      accentColor: Color(0xff278067),
      imagePath: 'assets/images/templates/resume_template_14.PNG',

    ),
    _ResumeTemplate(
      id: 10,
      title: 'Monochrome Pro',
      accentColor: Color(0xff111111),
      imagePath: 'assets/images/templates/resume_template_15.PNG',

    ),
  ];

  void _handleCustomize(int templateId) {
    widget.onTemplateSelected(templateId);
    setState(() {});
    if (widget.onCustomizePressed != null) {
      widget.onCustomizePressed!();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final size = MediaQuery.of(context).size;

    return Padding(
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
            if (constraints.maxWidth < 768) {
              return _buildMobileLayout();
            } else {
              return _buildDesktopLayout();
            }
          },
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
            _buildHeader(titleSize: 24, subtitleSize: 14, isDesktop: false),
            const SizedBox(height: 20),
            ...List.generate(
              _templates.length,
              (index) => Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: _buildTemplateCard(_templates[index], isMobile: true),
              ),
            ),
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
          _buildHeader(titleSize: 40, subtitleSize: 16, isDesktop: true),
          const SizedBox(height: 24),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.85,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildTemplatesGrid()),
                const SizedBox(width: 24),
                Expanded(flex: 2, child: _buildLivePreviewPanel()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader({
    required double titleSize,
    required double subtitleSize,
    required bool isDesktop,
  }) {
    final titleStyle = isDesktop
        ? TextStyle(
            fontFamily: 'Poppins',
            fontSize: titleSize,
            fontWeight: FontWeight.w600,
            height: 1.15,
            color: AppColors.textPrimary,
          )
        : TextStyle(
            color: AppColors.textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            fontFamily: 'Poppins',
            height: 1.2,
          );

    final subtitleStyle = isDesktop
        ? TextStyle(
            fontFamily: 'Poppins',
            fontSize: subtitleSize,
            fontWeight: FontWeight.w400,
            height: 1.6,
            color: AppColors.textSecondary,
          )
        : TextStyle(
            color: AppColors.textSecondary,
            fontSize: subtitleSize,
            fontWeight: FontWeight.w400,
            fontFamily: 'Poppins',
            height: 1.5,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose your resume template.',
          style: titleStyle,
        ),
        const SizedBox(height: 8),
        Text(
          'Pick a design. Fill in your details. Download and get hired.',
          style: subtitleStyle,
        ),
      ],
    );
  }

  Widget _buildTemplatesGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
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

        // Enforce a fixed card height from templates_section.dart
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
          itemCount: _templates.length,
          itemBuilder: (context, index) =>
              _buildTemplateCard(_templates[index], isMobile: false),
        );
      },
    );
  }

  Widget _buildTemplateCard(
    _ResumeTemplate template, {
    required bool isMobile,
  }) {
    final selected = widget.selectedTemplateIndex == template.id;
    return SizedBox(
      height: 400,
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
                  color: template.accentColor.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              BoxShadow(
                color: Colors.grey.shade100,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Template mini-preview
              Expanded(child: _buildCardPreview(template)),

              // Title + button
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Text(
                  template.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    fontFamily: 'Poppins',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: SizedBox(
                  height: 42,
                  child: ElevatedButton(
                    onPressed: () => _handleCustomize(template.id),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.hoverOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Use this template',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Poppins',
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

  Widget _buildCardPreview(_ResumeTemplate template) {
    if (template.imagePath != null) {
      return ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
        child: SizedBox(
          height: 280,
          child: Image.asset(
            template.imagePath!,
            width: double.infinity,
            fit: BoxFit.fitHeight,
            alignment: Alignment.topCenter,
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
      child: Container(
        color: const Color(0xfff7f7f7),
        padding: const EdgeInsets.all(10),
        child: FittedBox(
          fit: BoxFit.contain,
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: _previewCanvasSizeFor(template.id).width,
            height: _previewCanvasSizeFor(template.id).height,
            child: _buildTemplateWidget(template.id),
          ),
        ),
      ),
    );
  }

  Widget _buildTemplateWidget(int id) {
    final widget = id >= 6 && id <= 10
        ? ResumeTemplateRenderer.buildPreview(
            templateId: id,
            personalInfo: const PersonalInfo(),
            experiences: const [],
            education: const [],
            skills: const [],
            projects: const [],
            certifications: const [],
            hobbies: const [],
            fillWithSampleData: true,
          )
        : LegacyResumeTemplatePreview(templateId: id);

    return IgnorePointer(
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          size: _previewCanvasSizeFor(id),
          padding: EdgeInsets.zero,
          viewPadding: EdgeInsets.zero,
        ),
        child: widget,
      ),
    );
  }

  Size _previewCanvasSizeFor(int id) {
    return const Size(595, 842);
  }

  Widget _buildLivePreviewPanel() {
    final selectedTemplate = widget.selectedTemplateIndex > 0
        ? _templates.firstWhere(
            (t) => t.id == widget.selectedTemplateIndex,
            orElse: () => _templates.first,
          )
        : null;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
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
          // Header
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: selectedTemplate?.accentColor ?? AppColors.textSecondary,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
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
                          fontFamily: 'Poppins',
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        selectedTemplate?.title ?? 'No Template Selected',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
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
          // Preview content
          Expanded(
            child: selectedTemplate == null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.description,
                          color: AppColors.textSecondary.withOpacity(0.4),
                          size: 64,
                        ),
                        const SizedBox(height: 16),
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
                          'Click on any template to preview it here',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final width = constraints.maxWidth;
                          final height = width * (842 / 595); // A4 ratio
                          return Center(
                            child: Container(
                              width: width,
                              height: height,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: ClipRect(
                                child: FittedBox(
                                  fit: BoxFit.contain,
                                  child: SizedBox(
                                    width: _previewCanvasSizeFor(
                                      selectedTemplate.id,
                                    ).width,
                                    height: _previewCanvasSizeFor(
                                      selectedTemplate.id,
                                    ).height,
                                    child: _buildTemplateWidget(
                                      selectedTemplate.id,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
