import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/controller/resume_controller.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/features/cv_builder_feature/widget/edit_resume_section.dart';
import 'package:showskill/features/cv_builder_feature/widget/tab_navigation.dart';
import 'package:showskill/features/resume_builder_feature/resume_template/resume_templates_section.dart';
import 'package:showskill/features/resume_builder_feature/resume_template/resume_template_renderer.dart';

class ResumeUploadPage extends StatefulWidget {
  const ResumeUploadPage({super.key});

  @override
  State<ResumeUploadPage> createState() => _ResumeUploadPageState();
}

class _ResumeUploadPageState extends State<ResumeUploadPage> {
  bool _isDownloading = false;
  late final ScrollController _pageScrollController;

  @override
  void initState() {
    super.initState();
    _pageScrollController = ScrollController();
  }

  @override
  void dispose() {
    try {
      _pageScrollController.dispose();
    } catch (_) {}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ResumeController(),
      builder: (context, child) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              final confirmed = await _showDiscardDialog(context);
              if (confirmed == true) {
                FocusScope.of(context).unfocus();
                try {
                  final controller =
                      Provider.of<ResumeController>(context, listen: false);
                  controller.clearInMemory();
                  await controller.discardAndClear();
                } catch (e) {
                  // ignore
                }
                if (context.mounted) {
                  context.go(AppRoutes.home);
                }
              }
            },
          ),
         
        ),
        body: Consumer<ResumeController>(
          builder: (context, controller, child) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              controller.setContext(context);
            });

            if (controller.isLoading) {
              return _buildLoadingScreen();
            }

            return _buildMainContent(controller, context);
          },
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: Color(0xffff6900)),
          SizedBox(height: 16),
          Text(
            'Loading your resume data...',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(ResumeController controller, BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          controller: _pageScrollController,
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Tab Navigation (same as CV builder)
              TabNavigation(
                selectedIndex: controller.selectedIndex,
                pressedIndex: controller.pressedIndex,
                onTabChanged: (index) {
                  FocusScope.of(context).unfocus();
                  controller.setSelectedIndex(index);
                },
                onTabPressed: controller.setPressedIndex,
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _buildContent(controller, context),
              ),

              const SizedBox(height: 30),

              if (controller.selectedIndex == 2)
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: _buildDownloadButton(controller),
                ),
            ],
          ),
        ),

        // Loading indicator
        if (controller.isSaving || controller.isUploading || _isDownloading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(
              backgroundColor: Colors.transparent,
              color: Color(0xffff6900),
              minHeight: 2,
            ),
          ),
      ],
    );
  }

  Widget _buildContent(ResumeController controller, BuildContext context) {
    switch (controller.selectedIndex) {
      case 0:
        // Resume Templates tab
        return Column(
          children: [
            ResumeTemplatesSection(
              selectedTemplateIndex: controller.resume.selectedTemplateIndex,
              onTemplateSelected: (templateId) {
                controller.selectTemplate(templateId);
              },
              onCustomizePressed: () {
                controller.setSelectedIndex(1);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  try {
                    _pageScrollController.animateTo(
                      0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                  } catch (_) {}
                });
              },
            ),
            const SizedBox(height: 20),
          ],
        );

      case 1:
        // Edit tab — same as CV builder
        return EditResumeSection(
          key: ValueKey(controller.clearVersion),
          personalInfo: controller.personalInfo,
          experiences: controller.experiences,
          education: controller.education,
          skills: controller.skills,
          projects: controller.projects,
          certifications: controller.certifications,
          hobbies: controller.hobbies,
          onHobbyAdded: controller.addHobby,
          onHobbyUpdated: controller.updateHobby,
          onHobbyRemoved: controller.removeHobby,
          onHobbyReordered: controller.reorderHobby,
          onPersonalInfoUpdated: controller.updatePersonalInfo,
          onExperienceAdded: controller.addExperience,
          onExperienceUpdated: controller.updateExperience,
          onExperienceRemoved: controller.removeExperience,
          onExperienceReordered: controller.reorderExperience,
          onEducationAdded: controller.addEducation,
          onEducationUpdated: controller.updateEducation,
          onEducationRemoved: controller.removeEducation,
          onEducationReordered: controller.reorderEducation,
          onSkillAdded: controller.addSkill,
          onSkillUpdated: controller.updateSkill,
          onSkillRemoved: controller.removeSkill,
          onSkillReordered: controller.reorderSkill,
          onProjectAdded: controller.addProject,
          onProjectUpdated: controller.updateProject,
          onProjectRemoved: controller.removeProject,
          onProjectReordered: controller.reorderProject,
          onCertificationAdded: controller.addCertification,
          onCertificationUpdated: controller.updateCertification,
          onCertificationRemoved: controller.removeCertification,
          onCertificationReordered: controller.reorderCertification,
          selectedTemplateDesign: ResumeTemplateRenderer.templateName(
            controller.resume.selectedTemplateIndex,
          ),
          documentTypeLabel: 'Resume',
          alwaysShowTemplatePreview: true,
          customPreviewChild: _buildSelectedTemplateWidget(
            controller,
            controller.resume.selectedTemplateIndex,
          ),
        );

      case 2:
        // Preview tab — render the selected resume template (Template6..10)
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth > 800 ? 595.0 : constraints.maxWidth * 0.9;
                  final templateWidget = _buildSelectedTemplateWidget(
                    controller,
                    controller.resume.selectedTemplateIndex,
                  );

                  return Center(
                    child: Container(
                      width: width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
                      ),
                      child: FittedBox(
                        fit: BoxFit.fitWidth,
                        alignment: Alignment.topCenter,
                        child: SizedBox(width: 595, child: templateWidget),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        );

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildDownloadButton(ResumeController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isDownloading ? null : () => _downloadResume(controller),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xffff6900), Color(0xffff8520)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xffff6900).withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isDownloading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                else
                  const Icon(Icons.download, color: Colors.white, size: 22),
                const SizedBox(width: 12),
                Text(
                  _isDownloading ? 'Generating PDF...' : 'Download PDF',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _downloadResume(ResumeController controller) async {
    try {
      FocusScope.of(context).unfocus();
      setState(() => _isDownloading = true);
      await Future.delayed(const Duration(milliseconds: 350));
      await controller.downloadPDF(
        context,
        documentName: 'Resume',
        pdfBuilder: () => ResumeTemplateRenderer.generatePdfBytes(
          templateId: controller.resume.selectedTemplateIndex,
          personalInfo: controller.personalInfo,
          experiences: controller.experiences,
          education: controller.education,
          skills: controller.skills,
          projects: controller.projects,
          certifications: controller.certifications,
          hobbies: controller.hobbies,
        ),
      );
      setState(() => _isDownloading = false);
    } catch (e) {
      setState(() => _isDownloading = false);
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error generating PDF: $e')));
      }
    }
  }

  Future<bool?> _showDiscardDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Discard Changes?',
          style: TextStyle(
            color: Color(0xffFF6500),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        content: const Text(
          'Are you sure you want to go back? Your resume data will be cleared.',
          style: TextStyle(color: Colors.black87, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffFF6500),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Leave',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTemplateWidget(
    ResumeController controller,
    int templateId,
  ) {
    return ResumeTemplateRenderer.buildPreview(
      templateId: templateId,
      personalInfo: controller.personalInfo,
      experiences: controller.experiences,
      education: controller.education,
      skills: controller.skills,
      projects: controller.projects,
      certifications: controller.certifications,
      hobbies: controller.hobbies,
      fillWithSampleData: true,
    );
  }
}
