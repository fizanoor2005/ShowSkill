import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/uitls/app_colour.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/template.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/widget/app_sizes.dart';

class ViewTemplatesSection extends StatefulWidget {
  const ViewTemplatesSection({super.key});

  @override
  State<ViewTemplatesSection> createState() => _ViewTemplatesSectionState();
}

class _ViewTemplatesSectionState extends State<ViewTemplatesSection>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        leading: BackButton(
          color: AppColors.textPrimary,
          onPressed: () => context.go(AppRoutes.home),
        ),
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        centerTitle: false,
      ),
      body: SafeArea(
        child: WillPopScope(
          onWillPop: _onWillPop,
          child: Container(
            width: double.infinity,
            color: AppColors.backgroundWhite,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenWidth = constraints.maxWidth;
                return screenWidth < 768
                    ? _buildMobileLayout()
                    : _buildDesktopLayout();
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(titleSize: 26, subtitleSize: 16, isMobile: true),
          const SizedBox(height: 22),
          _buildTemplatesList(),
          const SizedBox(height: 22),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(titleSize: 40, subtitleSize: 16),
          const SizedBox(height: 24),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 3, child: _buildTemplatesGridDesktop()),
                const SizedBox(width: 26),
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
        final orientation = MediaQuery.of(context).orientation;
        final columns = orientation == Orientation.landscape ? 4 : 1;
        final aspect = orientation == Orientation.landscape ? 1.0 : 1.0;

        return GridView.builder(
          padding: EdgeInsets.zero,
          physics: const AlwaysScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            childAspectRatio: aspect,
          ),
          itemCount: TemplateCategory.templates.length,
          itemBuilder: (context, index) {
            final template = TemplateCategory.templates[index];
            return _buildTemplateCard(template: template, isMobile: false);
          },
        );
      },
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
            height: 1.3,
            decoration: TextDecoration.none,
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
            height: 1.6,
            decoration: TextDecoration.none,
          )
        : TextStyle(
            fontFamily: 'Poppins',
            fontSize: subtitleSize,
            fontWeight: FontWeight.w400,
            height: 1.6,
            color: AppColors.textSecondary,
          );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 12 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Choose your CV template.',
              textAlign: TextAlign.center,
              style: titleStyle,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Every template is professionally designed and ready to download.',
              textAlign: TextAlign.center,
              style: subtitleStyle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplatesList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 18),
      itemCount: TemplateCategory.templates.length,
      itemBuilder: (context, index) {
        return _buildTemplateCard(
          template: TemplateCategory.templates[index],
          isMobile: true,
        );
      },
    );
  }

  Widget _buildTemplateCard({
    required Template template,
    required bool isMobile,
  }) {
    final imageHeight = isMobile ? 320.0 : 240.0;

    final imageWidget = SizedBox(
      height: imageHeight,
      child: Image.asset(
        template.imagePath,
        fit: isMobile ? BoxFit.fitHeight : BoxFit.contain,
        alignment: isMobile ? Alignment.topCenter : Alignment.center,
        width: double.infinity,
      ),
    );

    return Container(
      height: isMobile ? 400 : null,
      width: isMobile ? double.infinity : 420,
      child: GestureDetector(
        onTap: () {},
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            decoration: BoxDecoration(
              color: AppColors.backgroundWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primaryOrange, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.only(top: isMobile ? 0 : 20, bottom: isMobile ? 8 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: imageWidget,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Text(
                                  template.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18,
                                    fontFamily: 'Sora',
                                    color: AppColors.textPrimary,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                             ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    
  }

  Future<bool> _onWillPop() async {
    context.go(AppRoutes.home);
    return false;
  }
}
