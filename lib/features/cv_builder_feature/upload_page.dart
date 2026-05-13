import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:showskill/core/controller/resume_controller.dart'
    show ResumeController;
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/homepage.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart'
    show PreviewSection;
import 'package:showskill/features/cv_builder_feature/widget/tab_navigation.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/templates_section.dart';
// import 'package:showskill/views/cv_builder_feature/widget/upload_section.dart';
import 'package:flutter/material.dart';
import 'package:showskill/core/controller/resume_controller.dart';
import 'package:showskill/features/cv_builder_feature/widget/edit_resume_section.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';
import 'package:provider/provider.dart';

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  bool _isDownloading = false;
  late final ScrollController _pageScrollController;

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
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              final confirmed = await showDiscardConfirmationDialog(context);
              if (confirmed == true) {
                FocusScope.of(context).unfocus();
                try {
                  final controller = Provider.of<ResumeController>(context, listen: false);
                  controller.clearInMemory();
                  print('⏳ UploadPage: initiating discardAndClear');
                  await controller.discardAndClear();
                  print('✅ UploadPage: discardAndClear completed');
                } catch (e) {
                  print('❌ UploadPage: discard error: $e');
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
            // ✅ YAHAN CONTEXT SET KARO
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
              // Container(
              //   decoration: const BoxDecoration(
              //     boxShadow: [
              //       BoxShadow(
              //         color: Color.fromARGB(255, 219, 206, 255),
              //         blurRadius: 100,
              //         offset: Offset(0, 0),
              //       ),
              //     ],
              //   ),
              //   child: const AppBarWidget(),
              // ),

              const SizedBox(height: 20),

              // Tab Navigation
              TabNavigation(
                selectedIndex: controller.selectedIndex,
                pressedIndex: controller.pressedIndex,
                onTabChanged: (index) {
                  print("🔄 Tab changed to: $index");
                  controller.setSelectedIndex(index);
                },
                onTabPressed: controller.setPressedIndex,
              ),

              const SizedBox(height: 30),

              // Main Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _buildContent(controller, context),
              ),

              const SizedBox(height: 30),

              // ✅ YAHAN DOWNLOAD BUTTON ADD KAREIN (Preview tab ke liye)
              if (controller.selectedIndex == 3) // Only show on Preview tab
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: _buildDownloadButton(controller),
                ),
            ],
          ),
        ),

        // Loading Indicators
        if (controller.isSaving || controller.isUploading || _isDownloading)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(
              backgroundColor: Colors.transparent,
              color: const Color(0xffff6900),
              minHeight: 2,
            ),
          ),
      ],
    );
  }

  // ✅ DOWNLOAD BUTTON WIDGET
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
                    fontFamily: 'Sora',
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

  // ✅ UPDATED DOWNLOAD FUNCTION
  Future<void> _downloadResume(ResumeController controller) async {
    try {
      setState(() {
        _isDownloading = true;
      });

      // Use the controller's downloadPDF method
      await controller.downloadPDF(context);

      setState(() {
        _isDownloading = false;
      });
    } catch (e) {
      setState(() {
        _isDownloading = false;
      });
      print('❌ Error generating PDF: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error generating PDF: $e')));
      }
    }
  }

  Widget _buildContent(ResumeController controller, BuildContext context) {
    print("📱 Building content for tab: ${controller.selectedIndex}");

    switch (controller.selectedIndex) {
      case 0:
        // Show TemplatesSection in a preview-like container
        return Column(
          children: [
            TemplatesSection(
              selectedTemplateIndex: controller.resume.selectedTemplateIndex,
              onTemplateSelected: (templateId) {
                print("🎯 Template selected: $templateId");
                controller.selectTemplate(templateId);
              },
              onCustomizePressed: () {
                print("🚀 CUSTOMIZE BUTTON PRESSED");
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
          selectedTemplateDesign: controller.selectedTemplateDesign,
        );
      case 2:
        return Column(
          children: [
            PreviewSection(
              personalInfo: controller.personalInfo,
              experiences: controller.experiences,
              education: controller.education,
              skills: controller.skills,
              projects: controller.projects ?? [],
              certifications: controller.certifications ?? [],
              selectedTemplateDesign: controller.selectedTemplateDesign,
              previewScrollController: controller.previewScrollController,
              zoomScale: controller.zoomScale,
              onZoomIn: () => controller.zoomInPreview(),
              onZoomOut: () => controller.zoomOutPreview(),
              onResetZoom: () => controller.resetZoom(),
              onDownloadPressed: () => controller.downloadResume(),
            ),
            const SizedBox(height: 20),
          ],
        );
      default:
        return SizedBox.shrink();
    }
  }
}
