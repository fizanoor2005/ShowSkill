import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'dart:math' as math;
import 'package:camera/camera.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/core/controller/resume_controller.dart';
import 'package:showskill/core/models/resume_model.dart'
    show PersonalInfo, Experience, Education, Project, Certification;
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/uitls/app_colour.dart';
import 'package:showskill/core/uitls/download_helper.dart' as download_helper;
import 'package:open_file/open_file.dart';
import 'package:flutter/foundation.dart' show Summary, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:showskill/features/cv_builder_feature/widget/academic_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/basic_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/creative_portfolio.dart';
import 'package:showskill/features/cv_builder_feature/widget/creative_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/executive_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/minimal_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/modern_resume.dart';
import 'package:showskill/features/cv_builder_feature/widget/professional_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/simple_template.dart';
import 'package:showskill/features/cv_builder_feature/widget/technical_template.dart';
import 'package:showskill/core/utils/app_dialog_theme.dart';

part 'field_validation.dart';
part 'cropper_screen.dart';

// Returns a sensible max length for a given field label and line count.
int _maxLengthFor(String label, int maxLines) {
  final lower = label.toLowerCase();
  if (lower.contains('gpa') || lower.contains('cgpa')) return 4;
  if (lower.contains('email')) return 30;
  if (lower.contains('phone') ||
      lower.contains('mobile') ||
      lower.contains('number') ||
      lower.contains('contact')) {
    return 15;
  }
  if (lower.contains('job') || lower.contains('title')) return 60;
  if (lower.contains('name')) return 30;
  if (lower.contains('summary') || lower.contains('professional')) return 500;
  if (maxLines > 1) return 300;
  return 50;
}

/// Shows a confirmation dialog before permanently deleting items.
/// Returns true when the user confirms deletion.
Future<bool?> showDeleteConfirmationDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Confirm Deletion',
          style: TextStyle(
            color: Color(0xffFF6500),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        content: const Text(
          'Are you sure you want to permanently delete these items?',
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Delete',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}

Future<bool?> showDiscardConfirmationDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Discard Changes',
          style: TextStyle(
            color: Color(0xffFF6500),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        content: const Text(
          'This will discard all entered changes. Are you sure you want to discard and return to the homepage?',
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Discard',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}

class EditResumeSection extends StatefulWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects; // NEW
  final List<Certification> certifications; // NEW
  final List<String> hobbies;

  final Function(PersonalInfo) onPersonalInfoUpdated;
  final Function(Experience) onExperienceAdded;
  final Function(int, Experience) onExperienceUpdated;
  final Function(int) onExperienceRemoved;
  final Function(Education) onEducationAdded;
  final Function(int, Education) onEducationUpdated;
  final Function(int) onEducationRemoved;
  final Function(String) onSkillAdded;
  final Function(int, String) onSkillUpdated;
  final Function(int) onSkillRemoved;
  final Function(int, int) onSkillReordered;
  final Function(int, int)? onExperienceReordered;
  final Function(Project) onProjectAdded; // NEW
  final Function(int, Project) onProjectUpdated; // NEW
  final Function(int) onProjectRemoved; // NEW
  final Function(int, int)? onProjectReordered; // NEW
  final Function(Certification) onCertificationAdded; // NEW
  final Function(int, Certification) onCertificationUpdated; // NEW
  final Function(int) onCertificationRemoved; // NEW
  final Function(int, int)? onCertificationReordered; // NEW
  final Function(String) onHobbyAdded;
  final Function(int, String) onHobbyUpdated;
  final Function(int) onHobbyRemoved;
  final Function(int, int) onHobbyReordered;

  final Function(int, int)? onEducationReordered;

  final String selectedTemplateDesign;
  final String documentTypeLabel;
  final Widget? customPreviewChild;
  final bool alwaysShowTemplatePreview;

  const EditResumeSection({
    super.key,
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.projects,
    required this.certifications,
    required this.hobbies,
    required this.onPersonalInfoUpdated,
    required this.onExperienceAdded,
    required this.onExperienceUpdated,
    required this.onExperienceRemoved,
    required this.onEducationAdded,
    required this.onEducationUpdated,
    required this.onEducationRemoved,
    required this.onSkillAdded,
    required this.onSkillUpdated,
    required this.onSkillRemoved,
    required this.onSkillReordered,
    this.onExperienceReordered,
    required this.onProjectAdded,
    required this.onProjectUpdated,
    required this.onProjectRemoved,
    this.onProjectReordered,
    required this.onCertificationAdded,
    required this.onCertificationUpdated,
    required this.onCertificationRemoved,
    this.onCertificationReordered,
    required this.onHobbyAdded,
    required this.onHobbyUpdated,
    required this.onHobbyRemoved,
    required this.onHobbyReordered,
    this.onEducationReordered,
    required this.selectedTemplateDesign,
    this.documentTypeLabel = 'Cv',
    this.customPreviewChild,
    this.alwaysShowTemplatePreview = false,
  });

  @override
  State<EditResumeSection> createState() => _EditResumeSectionState();
}

class _EditResumeSectionState extends State<EditResumeSection> {
  int _innerTabIndex = 0;
  int _rebuildCounter = 0;
  // Controller for the preview pane
  final ScrollController _previewScrollController = ScrollController();
  // Controller for the form/editor pane. It's OK if this has no clients
  // (mobile uses NotificationListener instead); checks use `hasClients`.
  final ScrollController _formScrollController = ScrollController();
  bool _isSyncingScroll = false;

  // Choose platform-appropriate scroll physics for mobile views.
  ScrollPhysics _platformScrollPhysics() {
    return kIsWeb
        ? const BouncingScrollPhysics()
        : (Platform.isAndroid
              ? const ClampingScrollPhysics()
              : const BouncingScrollPhysics());
  }

  // Add zoom scale factor
  double _zoomScale = 1.0;
  final double _minZoom = 0.5;
  final double _maxZoom = 2.0;
  final double _zoomStep = 0.1;

  void _handleInnerTabChanged(int index) {
    setState(() {
      _innerTabIndex = index;
    });
  }

  // Add zoom in functionality
  void _zoomIn() {
    setState(() {
      if (_zoomScale < _maxZoom) {
        _zoomScale += _zoomStep;
        if (_zoomScale > _maxZoom) {
          _zoomScale = _maxZoom;
        }
      }
    });
  }

  // Add zoom out functionality
  void _zoomOut() {
    setState(() {
      if (_zoomScale > _minZoom) {
        _zoomScale -= _zoomStep;
        if (_zoomScale < _minZoom) {
          _zoomScale = _minZoom;
        }
      }
    });
  }

  // Allow child widgets (like PersonalInfoTab) to request an immediate
  // parent rebuild when they change data that the parent renders
  // (e.g. profile image). This ensures avatars/previews refresh
  // without requiring the user to edit another text field.
  void forceRebuild() {
    if (mounted) {
      setState(() {
        _rebuildCounter++;
      });
    }
  }

  // Reset zoom to default
  void _resetZoom() {
    setState(() {
      _zoomScale = 1.0;
    });
  }

  @override
  void dispose() {
    _previewScrollController.removeListener(_onPreviewScroll);
    _previewScrollController.dispose();
    // Dispose the form controller if present
    try {
      _formScrollController.dispose();
    } catch (_) {}
    // remove controller listener if added
    try {
      final controller = Provider.of<ResumeController>(context, listen: false);
      controller.removeListener(_handleControllerChange);
    } catch (_) {}
    super.dispose();
  }

  bool _controllerListenerAdded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_controllerListenerAdded) {
      try {
        final controller = Provider.of<ResumeController>(
          context,
          listen: false,
        );
        controller.addListener(_handleControllerChange);
        _controllerListenerAdded = true;
      } catch (_) {}
    }
  }

  @override
  void initState() {
    super.initState();
    _previewScrollController.addListener(_onPreviewScroll);
  }

  // Form scrolls are handled via NotificationListener on mobile to avoid
  // attaching a ScrollController to multiple ScrollPositions.
  bool _handleFormScrollNotification(ScrollNotification n) {
    if (_isSyncingScroll) return false;
    try {
      final metrics = n.metrics;
      if (metrics.atEdge) {
        _isSyncingScroll = true;
        // When an inner form scroll reaches its edge, scroll the parent
        // SingleChildScrollView (which uses `_formScrollController`) so the
        // preview section becomes visible. This lets the user continue
        // scrolling seamlessly from the editor to the preview.
        if (metrics.pixels == metrics.maxScrollExtent) {
          if (_formScrollController.hasClients) {
            final target = _formScrollController.position.maxScrollExtent;
            _formScrollController.animateTo(
              target,
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            );
          }
        } else if (metrics.pixels == 0) {
          if (_formScrollController.hasClients) {
            _formScrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            );
          }
        }
        Future.delayed(
          const Duration(milliseconds: 350),
          () => _isSyncingScroll = false,
        );
      }
    } catch (_) {}
    return false;
  }

  void _onPreviewScroll() {
    if (_isSyncingScroll) return;
    try {
      if (!_formScrollController.hasClients ||
          !_previewScrollController.hasClients)
        return;
      final fPos = _formScrollController.position;
      final pPos = _previewScrollController.position;
      if (pPos.atEdge) {
        _isSyncingScroll = true;
        if (pPos.pixels == pPos.maxScrollExtent) {
          fPos.animateTo(
            fPos.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.ease,
          );
        } else if (pPos.pixels == 0) {
          fPos.animateTo(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.ease,
          );
        }
        Future.delayed(
          const Duration(milliseconds: 350),
          () => _isSyncingScroll = false,
        );
      }
    } catch (_) {}
  }

  void _handleControllerChange() {
    // If resume has been cleared in the controller, force rebuild so child
    // tabs receive the empty model and update their controllers.
    try {
      final controller = Provider.of<ResumeController>(context, listen: false);
      final r = controller.resume;
      final isEmpty =
          r.personalInfo.fullName.isEmpty &&
          r.personalInfo.email.isEmpty &&
          r.experiences.isEmpty &&
          r.education.isEmpty &&
          r.skills.isEmpty &&
          r.projects.isEmpty &&
          r.certifications.isEmpty;

      if (isEmpty && mounted) {
        // Force recreate the content subtree so child tab states reinitialize
        setState(() {
          _rebuildCounter++;
        });
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 768;
    final bool isSmallMobile = MediaQuery.of(context).size.width < 400;

    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Color(0xffFF6500),
        ),
      ),
      child: Padding(
        key: ValueKey(_rebuildCounter),
        padding: isMobile
            ? const EdgeInsets.all(12.0)
            : const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: isMobile
            ? _buildMobileLayout(isSmallMobile)
            : _buildDesktopLayout(),
      ),
    );
  }

  // Normalize/truncate inputs for Basic template to match Creative behavior
  Map<String, dynamic> _normalizeForCreativeEditor(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    List<String> hobbies,
  ) {
    String t(String s, int n) {
      if (s.isEmpty) return s;
      return s.length <= n ? s : s.substring(0, n);
    }

    final truncatedPersonalInfo = PersonalInfo(
      fullName: t(personalInfo.fullName, 30),
      info: t(personalInfo.info, 60),
      phone: t(personalInfo.phone, 15),
      email: t(personalInfo.email, 30),
      linkedIn: t(personalInfo.linkedIn, 50),
      location: t(personalInfo.location, 30),
      website: t(personalInfo.website, 50),
      professionalSummary: t(personalInfo.professionalSummary, 500),
      profileImage: personalInfo.profileImage,
      profileImageBytes: personalInfo.profileImageBytes,
      isBulletFormat: personalInfo.isBulletFormat,
    );

    final truncatedExperiences = experiences
        .map(
          (exp) => Experience(
            jobTitle: t(exp.jobTitle, 50),
            company: t(exp.company, 50),
            startDate: exp.startDate,
            endDate: exp.endDate,
            description: exp.description
                .split('\n')
                .map((p) => t(p, 100))
                .toList()
                .join('\n'),
            isBulletFormat: exp.isBulletFormat,
          ),
        )
        .toList();

    final truncatedEducation = education
        .map(
          (edu) => Education(
            degree: t(edu.degree, 50),
            school: t(edu.school, 50),
            graduationDate: edu.graduationDate,
            gpa: edu.gpa,
            fieldOfStudy: edu.fieldOfStudy,
            location: edu.location,
            description: edu.description,
            isBulletFormat: edu.isBulletFormat,
          ),
        )
        .toList();

    final truncatedSkills = skills.map((s) => t(s, 20)).toList();
    final truncatedHobbies = hobbies.map((h) => t(h, 20)).toList();

    final truncatedProjects = projects
        .map(
          (p) => Project(
            name: t(p.name, 50),
            description: t(p.description, 500),
            startDate: p.startDate,
            endDate: p.endDate,
            technologies: p.technologies,
            link: p.link,
            isBulletFormat: p.isBulletFormat,
          ),
        )
        .toList();

    final truncatedCertifications = certifications
        .map(
          (c) => Certification(
            name: t(c.name, 50),
            organization: t(c.organization, 50),
            issueDate: c.issueDate,
            expiryDate: c.expiryDate,
            credentialId: c.credentialId,
            link: c.link,
          ),
        )
        .toList();

    return {
      'personalInfo': truncatedPersonalInfo,
      'experiences': truncatedExperiences,
      'education': truncatedEducation,
      'skills': truncatedSkills,
      'projects': truncatedProjects,
      'certifications': truncatedCertifications,
      'hobbies': truncatedHobbies,
    };
  }

  Widget _buildMobileLayout(bool isSmallMobile) {
    final mediaQuery = MediaQuery.of(context);
    final availableHeight =
        mediaQuery.size.height - mediaQuery.padding.top - kToolbarHeight - 24;
    // Choose platform-appropriate scroll physics (Clamping for Android,
    // Bouncing for iOS/web) to avoid odd edge behaviour on Android.
    final ScrollPhysics mobileScrollPhysics = kIsWeb
        ? const BouncingScrollPhysics()
        : (Platform.isAndroid
              ? const ClampingScrollPhysics()
              : const BouncingScrollPhysics());

    return NotificationListener<ScrollNotification>(
      onNotification: _handleFormScrollNotification,
      child: SingleChildScrollView(
        physics: mobileScrollPhysics,
        controller: _formScrollController,
        child: Column(
          children: [
            // Mobile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.edit_document,
                        color: const Color(0xffff6900),
                        size: isSmallMobile ? 20 : 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Edit ${widget.documentTypeLabel} - ${widget.selectedTemplateDesign.toUpperCase()}',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: isSmallMobile ? 14 : 16,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
IconButton(
                        tooltip: 'Discard Changes',
                        onPressed: () async {
                          final confirmed = await showDiscardConfirmationDialog(
                            context,
                          );
                          if (confirmed == true) {
                            try {
                              final controller = Provider.of<ResumeController>(
                                context,
                                listen: false,
                              );
                              controller.clearInMemory();
                              await controller.discardAndClear();
                            } catch (_) {}
                            if (context.mounted) {
                              context.pop();
                            }
                          }
                        },
                        icon: const Icon(Icons.close, color: Color(0xffFF6500)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildInnerTabNavigation(isSmallMobile),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Form Section – fixed height so no inner scroll is needed
            // Reduce height for Experience (index 1) and Education (index 2)
            SizedBox(
              height:
                  availableHeight *
                  (_innerTabIndex == 1
                      ? 1.2
                      : _innerTabIndex == 2
                      ? 1.28
                      : _innerTabIndex == 3
                      ? 0.9
                      : _innerTabIndex == 4
                      ? 1.18
                      : _innerTabIndex == 5
                      ? 1.12
                      : _innerTabIndex == 6
                      ? 0.8
                      : 1.62),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: _buildInnerTabContent(isSmallMobile),
              ),
            ),

            const SizedBox(height: 16),

            // Preview Section
            Builder(
              builder: (ctx) {
                final double previewMax = availableHeight * 0.9;
                final double previewMin = math.min(520, previewMax);
                return ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: previewMax,
                    minHeight: previewMin,
                  ),
                  child: _buildPreviewSection(previewMax),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    final media = MediaQuery.of(context);
    final availableHeight =
        media.size.height - media.padding.top - kToolbarHeight - 40;
    final double sharedHeight = math.max(820, availableHeight * 0.85);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Form Section (use same height as preview)
        Expanded(flex: 4, child: _buildFormSection(sharedHeight)),

        const SizedBox(width: 20),

        // Preview Section (use same height as form)
        Expanded(flex: 6, child: _buildPreviewSection(sharedHeight)),
      ],
    );
  }

  Widget _buildFormSection(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.6),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.edit_document,
                  color: const Color(0xffff6900),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${widget.documentTypeLabel} Information - ${widget.selectedTemplateDesign.toUpperCase()}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black,
                      fontFamily: 'sora',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // Tab Navigation
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child: _buildInnerTabNavigation(false),
          ),

          // Tab Content
          Expanded(child: _buildInnerTabContent(false)),
        ],
      ),
    );
  }

  Widget _buildPreviewSection(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.visibility,
                  color: const Color(0xffff6900),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Live Preview - ${widget.selectedTemplateDesign.toUpperCase()}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black,
                      fontFamily: 'sora',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Preview Actions
                // _buildPreviewActions(),
              ],
            ),
          ),

          // Preview Content
          Expanded(
            child: SingleChildScrollView(
              physics: _platformScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildPreviewBody(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewBody() {
    if (widget.customPreviewChild == null) {
      return _buildTemplateDesign(
        widget.selectedTemplateDesign,
        widget.personalInfo,
        widget.experiences,
        widget.education,
        widget.skills,
        widget.projects,
        widget.certifications,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final double previewWidth = constraints.maxWidth > 595
            ? 595.0
            : constraints.maxWidth.clamp(260.0, 595.0).toDouble();

        return Center(
          child: SizedBox(
            width: previewWidth,
            child: FittedBox(
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
              child: SizedBox(width: 595, child: widget.customPreviewChild!),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPreviewSequenceChip(String title) {
    return Chip(
      label: Text(
        title,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      ),
      backgroundColor: const Color(0xfffff3ec),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  Widget _buildInnerTabNavigation(bool isSmallMobile) {
    final List<String> tabLabels = [
      'Personal',
      'Experience',
      'Education',
      'Skills',
      'Projects',
      'Certifications',
      'Hobbies',
    ];

    final List<IconData> tabIcons = [
      Icons.person_outline,
      Icons.work_outline,
      Icons.school_outlined,
      Icons.code_outlined,
      Icons.folder_outlined,
      Icons.verified_outlined,
      Icons.interests,
    ];

    return Container(
      height: isSmallMobile ? 44 : 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          itemCount: tabLabels.length,
          separatorBuilder: (context, index) => const SizedBox(width: 4),
          itemBuilder: (context, index) {
            final bool isSelected = _innerTabIndex == index;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xffff6900), Color(0xffff8520)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isSelected ? null : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xffff6900).withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _handleInnerTabChanged(index),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    constraints: const BoxConstraints(minWidth: 80),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          tabIcons[index],
                          size: isSmallMobile ? 16 : 18,
                          color: isSelected
                              ? Colors.white
                              : Colors.grey.shade600,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          tabLabels[index],
                          style: TextStyle(
                            fontSize: isSmallMobile ? 12 : 13,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : Colors.grey.shade700,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInnerTabContent(bool isSmallMobile) {
    return Padding(
      padding: isSmallMobile
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          try {
            if (!_formScrollController.hasClients) return false;
            final parent = _formScrollController;
            if (n is ScrollUpdateNotification && n.scrollDelta != null) {
              final metrics = n.metrics;
              final delta = n.scrollDelta!;
              if (metrics.pixels >= metrics.maxScrollExtent && delta > 0) {
                final newOffset = (parent.offset + delta).clamp(
                  0.0,
                  parent.position.maxScrollExtent,
                );
                parent.jumpTo(newOffset as double);
              } else if (metrics.pixels <= metrics.minScrollExtent &&
                  delta < 0) {
                final newOffset = (parent.offset + delta).clamp(
                  0.0,
                  parent.position.maxScrollExtent,
                );
                parent.animateTo(
                  newOffset as double,
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                );
              }
            } else if (n is OverscrollNotification) {
              final metrics = n.metrics;
              final over = n.overscroll;
              if (metrics.pixels >= metrics.maxScrollExtent && over > 0) {
                final newOffset = (parent.offset + over).clamp(
                  0.0,
                  parent.position.maxScrollExtent,
                );
                parent.animateTo(
                  newOffset as double,
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                );
              } else if (metrics.pixels <= metrics.minScrollExtent &&
                  over < 0) {
                final newOffset = (parent.offset + over).clamp(
                  0.0,
                  parent.position.maxScrollExtent,
                );
                parent.animateTo(
                  newOffset as double,
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOut,
                );
              }
            }
          } catch (_) {}
          return false;
        },
        child: _getCurrentTabContent(isSmallMobile),
      ),
    );
  }

  Widget _getCurrentTabContent(bool isSmallMobile) {
    switch (_innerTabIndex) {
      case 0:
        return PersonalInfoTab(
          personalInfo: widget.personalInfo,
          onPersonalInfoUpdated: widget.onPersonalInfoUpdated,
          isSmallMobile: isSmallMobile,
          parentScrollController: _formScrollController,
        );
      case 1:
        return ExperienceTab(
          experiences: widget.experiences,
          onExperienceAdded: widget.onExperienceAdded,
          onExperienceUpdated: widget.onExperienceUpdated,
          onExperienceRemoved: widget.onExperienceRemoved,
          onExperienceReordered: widget.onExperienceReordered,
          isSmallMobile: isSmallMobile,
        );
      case 2:
        return EducationTab(
          education: widget.education,
          onEducationAdded: widget.onEducationAdded,
          onEducationUpdated: widget.onEducationUpdated,
          onEducationRemoved: widget.onEducationRemoved,
          onEducationReordered: widget.onEducationReordered,
          isSmallMobile: isSmallMobile,
        );
      case 3:
        return SkillsTab(
          skills: widget.skills,
          onSkillAdded: widget.onSkillAdded,
          onSkillUpdated: widget.onSkillUpdated,
          onSkillRemoved: widget.onSkillRemoved,
          onSkillReordered: widget.onSkillReordered,
          isSmallMobile: isSmallMobile,
        );
      case 4: // NEW PROJECTS TAB
        return ProjectsTab(
          projects: widget.projects,
          onProjectAdded: widget.onProjectAdded,
          onProjectUpdated: widget.onProjectUpdated,
          onProjectRemoved: widget.onProjectRemoved,
          onProjectReordered: widget.onProjectReordered,
          isSmallMobile: isSmallMobile,
        );
      case 5: // NEW CERTIFICATIONS TAB
        return CertificationsTab(
          certifications: widget.certifications,
          onCertificationAdded: widget.onCertificationAdded,
          onCertificationUpdated: widget.onCertificationUpdated,
          onCertificationRemoved: widget.onCertificationRemoved,
          onCertificationReordered: widget.onCertificationReordered,
          isSmallMobile: isSmallMobile,
        );
      // case 6:
      // return HobbiesTab(
      //   hobbiees: widget.hobbies,
      //   onHobbiesAdd: widget.onHobbiesAdd,
      //   onHobbiesUpdated: widget.onHobbiesUpdated,
      //   onHobbiesRemoved: widget.onHobbiesRemoved,
      //   isSmallMobile: isSmallMobile,
      // );
      case 6:
        return HobbiesTab(
          hobbies: widget.hobbies,
          onHobbyAdded: widget.onHobbyAdded,
          onHobbyUpdated: widget.onHobbyUpdated,
          onHobbyRemoved: widget.onHobbyRemoved,
          onHobbyReordered: widget.onHobbyReordered,
          isSmallMobile: isSmallMobile,
        );

      default:
        return PersonalInfoTab(
          personalInfo: widget.personalInfo,
          onPersonalInfoUpdated: widget.onPersonalInfoUpdated,
          isSmallMobile: isSmallMobile,
        );
    }
  }

  Widget _buildResumePreview() {
    final controller = Provider.of<ResumeController>(context);
    final personal = controller.resume.personalInfo;
    final experiences = controller.resume.experiences;
    final education = controller.resume.education;
    final skills = controller.resume.skills;
    final projects = controller.resume.projects;
    final certifications = controller.resume.certifications;

    final bool hasData =
        personal.fullName.isNotEmpty ||
        personal.email.isNotEmpty ||
        personal.phone.isNotEmpty ||
        personal.professionalSummary.isNotEmpty ||
        (personal.profileImageBytes != null) ||
        (personal.profileImage != null && personal.profileImage!.isNotEmpty) ||
        (personal.hobbies != null && personal.hobbies!.isNotEmpty) ||
        widget.hobbies.isNotEmpty ||
        experiences.isNotEmpty ||
        education.isNotEmpty ||
        skills.isNotEmpty ||
        projects.isNotEmpty ||
        certifications.isNotEmpty;

    if (!hasData) {
      if (widget.customPreviewChild != null &&
          widget.alwaysShowTemplatePreview) {
        return SingleChildScrollView(
          controller: _previewScrollController,
          child: Transform.scale(
            scale: _zoomScale,
            alignment: Alignment.topCenter,
            child: _buildPreviewBody(),
          ),
        );
      }
      return _buildEmptyPreviewState();
    }

    return SingleChildScrollView(
      controller: _previewScrollController,
      child: Transform.scale(
        scale: _zoomScale,
        alignment: Alignment.topCenter,
        child: _buildPreviewBody(),
      ),
    );
  }

  Widget _buildEmptyPreviewState() {
    final bool isMobile = MediaQuery.of(context).size.width < 768;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.description,
              size: isMobile ? 48 : 64,
              color: const Color(0xffff6900),
            ),
            const SizedBox(height: 16),
            Text(
              '${widget.selectedTemplateDesign.toUpperCase()} Template',
              style: TextStyle(
                fontSize: isMobile ? 16 : 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Fill in your information to see the ${widget.selectedTemplateDesign} design',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 12 : 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ========== TEMPLATE DESIGN BUILDER ==========
  Widget _buildTemplateDesign(
    String designType,
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects, // NEW
    List<Certification> certifications, // NEW
  ) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;
    final bool isSmallMobile = screenWidth < 400;

    double scaleFactor = 1.0;
    if (isSmallMobile) {
      scaleFactor = 0.7;
    } else if (isMobile) {
      scaleFactor = 0.85;
    }

    final designKey = designType.toLowerCase();

    // For Basic template apply Creative-like truncation so Basic gains
    // Creative functionality while keeping its layout unchanged.
    PersonalInfo personalForPreview = personalInfo;
    List<Experience> experiencesForPreview = experiences;
    List<Education> educationForPreview = education;
    List<String> skillsForPreview = skills;
    List<Project> projectsForPreview = projects;
    List<Certification> certificationsForPreview = certifications;
    List<String> hobbiesForPreview = widget.hobbies;

    if (designKey == 'basic') {
      final normalized = _normalizeForCreativeEditor(
        personalInfo,
        experiences,
        education,
        skills,
        projects,
        certifications,
        widget.hobbies,
      );

      personalForPreview = normalized['personalInfo'] as PersonalInfo;
      experiencesForPreview = (normalized['experiences'] as List)
          .cast<Experience>();
      educationForPreview = (normalized['education'] as List).cast<Education>();
      skillsForPreview = (normalized['skills'] as List).cast<String>();
      projectsForPreview = (normalized['projects'] as List).cast<Project>();
      certificationsForPreview = (normalized['certifications'] as List)
          .cast<Certification>();
      hobbiesForPreview = (normalized['hobbies'] as List).cast<String>();
    }

    // Filter out entries that are completely empty so preview sections
    // only appear when the user has entered at least one field.
    List<Experience> experiencesFiltered = experiences
        .where(
          (e) =>
              e.jobTitle.trim().isNotEmpty ||
              e.company.trim().isNotEmpty ||
              e.location.trim().isNotEmpty ||
              e.startDate.trim().isNotEmpty ||
              e.endDate.trim().isNotEmpty ||
              e.description.trim().isNotEmpty,
        )
        .toList();

    List<Education> educationFiltered = education
        .where(
          (ed) =>
              ed.degree.trim().isNotEmpty ||
              ed.school.trim().isNotEmpty ||
              ed.location.trim().isNotEmpty ||
              ed.graduationDate.trim().isNotEmpty ||
              ed.description.trim().isNotEmpty,
        )
        .toList();

    final Map<String, Widget Function()> templateBuilders = {
      'creative': () => CreativeTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        certifications: certificationsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'basic': () => BasicTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'modern': () => ModernTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'executive': () => ExecutiveTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'simple': () => SimpleTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'professional': () => ProfessionalTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'minimalist': () => MinimalistTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'technical': () => TechnicalTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'academic': () => AcademicTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'portfolio': () => PortfolioTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsForPreview,
        projects: projectsForPreview,
        hobbies: hobbiesForPreview,
        certifications: certificationsForPreview,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
    };

    final templateBuilder =
        templateBuilders[designType.toLowerCase()] ??
        () => ProfessionalTemplate(
          // context: context,
          personalInfo: personalInfo,
          experiences: experiences,
          education: education,
          skills: skills,
          projects: projects,
          hobbies: widget.hobbies,

          certifications: certifications,
          scaleFactor: scaleFactor,
          isMobile: isMobile,
        ).build(context);

    return templateBuilder();
  }

  // ========== BASIC TEMPLATE METHODS (You can add detailed implementations) ==========
  Widget _container() {
    return Container();
  }

  Widget _buildCreativeDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    return Padding(
      padding: EdgeInsets.all(0),
      child: Container(
        padding: EdgeInsets.all(10),
        // margin: EdgeInsets.all(10),
        // color: const Color.fromARGB(255, 253, 191, 191),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      // color: const Color.fromARGB(255, 255, 81, 174),
                      child: Wrap(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                personalInfo.fullName.isNotEmpty
                                    ? personalInfo.fullName.toUpperCase()
                                    : '',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  color: Color(0xff384c41),
                                  fontSize: 22 * scaleFactor,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 2 * scaleFactor),
                              if (personalInfo.info.isNotEmpty) ...[
                                Text(
                                  personalInfo.info,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FontStyle.italic,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                                SizedBox(height: 2 * scaleFactor),
                              ],
                              if (personalInfo
                                  .professionalSummary
                                  .isNotEmpty) ...[
                                Text(
                                  personalInfo.professionalSummary,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FontStyle.italic,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                              ],
                              SizedBox(height: 6 * scaleFactor),
                              Wrap(
                                children: [
                                  Container(
                                    width: 3 * scaleFactor,
                                    height: 3 * scaleFactor,
                                    decoration: const BoxDecoration(
                                      color: Color(0xff384c41),
                                      shape: BoxShape.circle,
                                    ),
                                    child: ClipOval(
                                      // child: _buildProfileImage(personalInfo),
                                    ),
                                  ),
                                  Text(
                                    ' ${personalInfo.email.isNotEmpty ? personalInfo.email : ''}',
                                    style: TextStyle(
                                      color: Color(0xff384c41),
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Roboto',
                                    ),
                                  ),
                                  SizedBox(width: 8 * scaleFactor),
                                  Container(
                                    width: 3 * scaleFactor,
                                    height: 3 * scaleFactor,
                                    decoration: const BoxDecoration(
                                      color: Color(0xff384c41),
                                      shape: BoxShape.circle,
                                    ),
                                    child: ClipOval(),
                                    // child: _buildProfileImage(personalInfo),
                                  ),
                                  Text(
                                    ' ${personalInfo.phone.isNotEmpty ? personalInfo.phone : ''}',

                                    style: TextStyle(
                                      color: Color(0xff384c41),
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Roboto',
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 6 * scaleFactor),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 3 * scaleFactor,
                                    height: 3 * scaleFactor,
                                    decoration: const BoxDecoration(
                                      color: Color(0xff384c41),
                                      shape: BoxShape.circle,
                                    ),
                                    child: ClipOval(
                                      // child: _buildProfileImage(personalInfo),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ' ${personalInfo.linkedIn.isNotEmpty ? personalInfo.linkedIn : ''}${personalInfo.location.isNotEmpty ? ', ${personalInfo.location}' : ''}',
                                      style: TextStyle(
                                        color: Color(0xff384c41),
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (personalInfo.website.isNotEmpty) ...[
                                SizedBox(height: 6 * scaleFactor),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 3 * scaleFactor,
                                      height: 3 * scaleFactor,
                                      decoration: const BoxDecoration(
                                        color: Color(0xff384c41),
                                        shape: BoxShape.circle,
                                      ),
                                      child: ClipOval(),
                                    ),
                                    Expanded(
                                      child: Text(
                                        ' ${personalInfo.website}',
                                        style: TextStyle(
                                          color: Color(0xff384c41),
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                          SizedBox(width: isMobile ? 8 : 16),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10 * scaleFactor),
                  Container(
                    child: Row(
                      children: [
                        Container(
                          width: 80 * scaleFactor,
                          height: 80 * scaleFactor,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: _buildProfileImage(personalInfo),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 14 * scaleFactor),
                    child: Row(
                      children: [
                        Text(
                          'OBJECTIVE',
                          style: TextStyle(
                            color: Color(0xff384c41),
                            fontSize: 10 * scaleFactor,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 3 * scaleFactor),
                    child: Divider(
                      color: Color(0xff384c41),
                      thickness: 1 * scaleFactor,
                      height: 0,
                      indent: 0,
                      endIndent: 0,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 12 * scaleFactor),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            personalInfo.professionalSummary.isNotEmpty
                                ? personalInfo.professionalSummary
                                : "",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 8 * scaleFactor,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'OpenSans',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // WORK EXPERIENCE SECTION
                  if (experiences.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.only(top: 16 * scaleFactor),
                      child: Row(
                        children: [
                          Text(
                            'WORK EXPERIENCE',
                            style: TextStyle(
                              color: Color(0xff384c41),
                              fontSize: 10 * scaleFactor,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 3 * scaleFactor),
                      child: Divider(
                        color: Color(0xff384c41),
                        thickness: 1 * scaleFactor,
                        height: 0,
                        indent: 0,
                        endIndent: 0,
                      ),
                    ),

                    ...experiences.map(
                      (experience) => Padding(
                        padding: EdgeInsets.only(top: 12 * scaleFactor),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              '${experience.location},',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                // fontWeight: FontWeight.bold,
                                fontFamily: 'OpenSans',
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 0 * scaleFactor),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${experience.jobTitle},',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    experience.company,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (experience.description.isNotEmpty) ...[
                              SizedBox(height: 1 * scaleFactor),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: experience.description
                                    .split('\n')
                                    .map(
                                      (point) => point.trim().isNotEmpty
                                          ? Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '• ',
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 8 * scaleFactor,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Roboto',
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    point,
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 8 * scaleFactor,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Roboto',
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          : SizedBox(),
                                    )
                                    .toList(),
                              ),
                            ],
                            SizedBox(height: 0 * scaleFactor),
                          ],
                        ),
                      ),
                    ),
                  ],

                  // EDUCATION SECTION
                  if (education.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.only(top: 16 * scaleFactor),
                      child: Row(
                        children: [
                          Text(
                            'EDUCATION',
                            style: TextStyle(
                              color: Color(0xff384c41),
                              fontSize: 10 * scaleFactor,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 3 * scaleFactor),
                      child: Divider(
                        color: Color(0xff384c41),
                        thickness: 1 * scaleFactor,
                        height: 0,
                        indent: 0,
                        endIndent: 0,
                      ),
                    ),
                    ...education.map(
                      (edu) => Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 12 * scaleFactor),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${edu.degree}${edu.school.isNotEmpty ? ',' : ''}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    '${edu.graduationDate}${edu.location.isNotEmpty ? ',' : ''}',

                                    // edu.graduationDate,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Roboto',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  edu.school,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  edu.location,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2 * scaleFactor),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  edu.fieldOfStudy,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                              ),

                              Flexible(
                                child: Text(
                                  edu.gpa,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2 * scaleFactor),

                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  edu.description,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 8 * scaleFactor),
                        ],
                      ),
                    ),
                  ],

                  // SKILLS SECTION
                  if (skills.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.only(top: 16 * scaleFactor),
                      child: Row(
                        children: [
                          Text(
                            'SKILLS',
                            style: TextStyle(
                              color: Color(0xff384c41),
                              fontSize: 10 * scaleFactor,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 3 * scaleFactor),
                      child: Divider(
                        color: Color(0xff384c41),
                        thickness: 1 * scaleFactor,
                        height: 0,
                        indent: 0,
                        endIndent: 0,
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 12 * scaleFactor),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildSkillsColumn(
                                    skills,
                                    0,
                                    (skills.length / 3).ceil(),
                                    scaleFactor,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10 * scaleFactor),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildSkillsColumn(
                                    skills,
                                    (skills.length / 3).ceil(),
                                    (skills.length / 3 * 2).ceil(),
                                    scaleFactor,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10 * scaleFactor),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildSkillsColumn(
                                    skills,
                                    (skills.length / 3 * 2).ceil(),
                                    skills.length,
                                    scaleFactor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],

                  // PROJECTS
                  if (projects.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.only(top: 16 * scaleFactor),
                      child: Row(
                        children: [
                          Text(
                            'PROJECTS',
                            style: TextStyle(
                              color: Color(0xff384c41),
                              fontSize: 10 * scaleFactor,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.only(top: 3 * scaleFactor),
                      child: Divider(
                        color: Color(0xff384c41),
                        thickness: 1 * scaleFactor,
                        height: 0,
                      ),
                    ),

                    ...projects.map((project) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 12 * scaleFactor),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    project.name,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                ),
                                SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    project.startDate ?? '',
                                    style: TextStyle(
                                      fontSize: 8 * scaleFactor,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 3 * scaleFactor),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  project.description,
                                  softWrap: true,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ),
                              SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  project.endDate ?? '',
                                  style: TextStyle(
                                    fontSize: 8 * scaleFactor,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 3 * scaleFactor),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  project.technologies.join(', '),
                                  // maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 8 * scaleFactor,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ),
                              SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  project.link ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 8 * scaleFactor,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 8 * scaleFactor),
                        ],
                      );
                    }),
                  ],

                  // CERTIFICATIONS SECTION
                  if (certifications.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.only(top: 16 * scaleFactor),
                      child: Row(
                        children: [
                          Text(
                            'CERTIFICATIONS',
                            style: TextStyle(
                              color: Color(0xff384c41),
                              fontSize: 10 * scaleFactor,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 3 * scaleFactor),
                      child: Divider(
                        color: Color(0xff384c41),
                        thickness: 1 * scaleFactor,
                        height: 0,
                        indent: 0,
                        endIndent: 0,
                      ),
                    ),
                    ...certifications.map(
                      (cert) => Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 12 * scaleFactor),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${cert.name}, ${cert.organization}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    cert.issueDate,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Roboto',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: 12 * scaleFactor),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Expanded(
                                  child: Text(
                                    '${cert.expiryDate}, ${cert.credentialId}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                ),
                                // Flexible(
                                //   child: Text(
                                //     // "",
                                //     cert.url!,
                                //     // cert.url.isEmpty ? '' : cert.url,
                                //     style: TextStyle(
                                //       color: Colors.black,
                                //       fontSize: 8 * scaleFactor,
                                //       fontWeight: FontWeight.normal,
                                //       fontFamily: 'Roboto',
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8 * scaleFactor),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSkillsColumn(
    List<String> skills,
    int start,
    int end,
    double scaleFactor,
  ) {
    List<Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        Padding(
          padding: EdgeInsets.only(top: i == start ? 0 : 4 * scaleFactor),
          child: Row(
            children: [
              Container(
                width: 3 * scaleFactor,
                height: 3 * scaleFactor,
                decoration: const BoxDecoration(
                  color: Color(0xff384c41),
                  shape: BoxShape.circle,
                ),
                child: ClipOval(),
              ),
              Expanded(
                child: Text(
                  ' ${skills[i]}',
                  style: TextStyle(
                    fontSize: 7 * scaleFactor,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildBasicDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    return Column(
      children: [
        Container(
          // color: Colors.amber,
          child: Column(
            children: [
              Column(
                children: [
                  Container(
                    // height: 150 * scaleFactor,
                    width: double.infinity,
                    // color: Colors.black,
                    color: Color(0xffB9CDC2),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 4 * scaleFactor),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  personalInfo.fullName.isNotEmpty
                                      ? personalInfo.fullName.toUpperCase()
                                      : '',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 28 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2 * scaleFactor),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    if (personalInfo.info.isNotEmpty)
                                      Text(
                                        personalInfo.info,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 9 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    if (personalInfo
                                        .professionalSummary
                                        .isNotEmpty)
                                      Text(
                                        personalInfo.professionalSummary,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 9 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8 * scaleFactor),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 4 * scaleFactor,
                                height: 4 * scaleFactor,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(),
                              ),
                              SizedBox(width: 4 * scaleFactor),
                              Expanded(
                                child: Text(
                                  personalInfo.email.isNotEmpty
                                      ? personalInfo.email
                                      : '',

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10 * scaleFactor),
                              Container(
                                width: 4 * scaleFactor,
                                height: 4 * scaleFactor,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(),
                              ),
                              SizedBox(width: 4 * scaleFactor),
                              Expanded(
                                child: Text(
                                  personalInfo.phone.isNotEmpty
                                      ? personalInfo.phone
                                      : '',

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 4 * scaleFactor,
                                height: 4 * scaleFactor,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(),
                              ),
                              SizedBox(width: 4 * scaleFactor),
                              Expanded(
                                child: Text(
                                  personalInfo.location.isNotEmpty
                                      ? personalInfo.location
                                      : '',

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10 * scaleFactor),
                              Container(
                                width: 4 * scaleFactor,
                                height: 4 * scaleFactor,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(),
                              ),
                              SizedBox(width: 4 * scaleFactor),
                              Expanded(
                                child: Text(
                                  personalInfo.website.isNotEmpty
                                      ? personalInfo.website
                                      : '',

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 4 * scaleFactor,
                                height: 4 * scaleFactor,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(),
                              ),
                              SizedBox(width: 4 * scaleFactor),
                              Expanded(
                                child: Text(
                                  personalInfo.linkedIn.isNotEmpty
                                      ? personalInfo.linkedIn
                                      : '',

                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 14 * scaleFactor),
                          child: Row(
                            children: [
                              Text(
                                'OBJECTIVE',
                                style: TextStyle(
                                  color: Color(0xff384c41),
                                  fontSize: 10 * scaleFactor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 3 * scaleFactor),
                          child: Divider(
                            color: Color(0xff384c41),
                            thickness: 1 * scaleFactor,
                            height: 0,
                            indent: 0,
                            endIndent: 0,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 12 * scaleFactor),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  personalInfo.professionalSummary.isNotEmpty
                                      ? personalInfo.professionalSummary
                                      : "",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // WORK EXPERIENCE SECTION
                        if (experiences.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.only(top: 16 * scaleFactor),
                            child: Row(
                              children: [
                                Text(
                                  'WORK EXPERIENCE',
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 3 * scaleFactor),
                            child: Divider(
                              color: Color(0xff384c41),
                              thickness: 1 * scaleFactor,
                              height: 0,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          ...experiences.map(
                            (experience) => Padding(
                              padding: EdgeInsets.only(top: 12 * scaleFactor),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '${experience.location},',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 8 * scaleFactor,
                                      // fontWeight: FontWeight.bold,
                                      fontFamily: 'OpenSans',
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: 0 * scaleFactor,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            '${experience.jobTitle},',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 8 * scaleFactor,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'OpenSans',
                                            ),
                                          ),
                                        ),
                                        Flexible(
                                          child: Text(
                                            '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 8 * scaleFactor,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Roboto',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          experience.company,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontStyle: FontStyle.italic,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (experience.description.isNotEmpty) ...[
                                    SizedBox(height: 1 * scaleFactor),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: experience.description
                                          .split('\n')
                                          .map(
                                            (point) => point.trim().isNotEmpty
                                                ? Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        '• ',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize:
                                                              8 * scaleFactor,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Roboto',
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          point,
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize:
                                                                8 * scaleFactor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Roboto',
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                : SizedBox(),
                                          )
                                          .toList(),
                                    ),
                                  ],
                                  SizedBox(height: 8 * scaleFactor),
                                ],
                              ),
                            ),
                          ),
                        ],

                        // EDUCATION SECTION
                        if (education.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.only(top: 16 * scaleFactor),
                            child: Row(
                              children: [
                                Text(
                                  'EDUCATION',
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 3 * scaleFactor),
                            child: Divider(
                              color: Color(0xff384c41),
                              thickness: 1 * scaleFactor,
                              height: 0,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          ...education.map(
                            (edu) => Column(
                              children: [
                                // Degree + Graduation Date + Location
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 12 * scaleFactor,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${edu.degree}${edu.school.isNotEmpty ? ',' : ''}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          '${edu.graduationDate}${edu.location.isNotEmpty ? ',' : ''}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Roboto',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // School + Location
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        edu.school,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        edu.location,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 2 * scaleFactor),

                                // Field of Study + GPA
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        edu.fieldOfStudy,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        edu.gpa,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 2 * scaleFactor),

                                // Description
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        edu.description,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 8 * scaleFactor),
                              ],
                            ),
                          ),
                        ],

                        // SKILLS SECTION
                        if (skills.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.only(top: 16 * scaleFactor),
                            child: Row(
                              children: [
                                Text(
                                  'SKILLS',
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 3 * scaleFactor),
                            child: Divider(
                              color: Color(0xff384c41),
                              thickness: 1 * scaleFactor,
                              height: 0,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 12 * scaleFactor),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: _buildSkillssColumn(
                                          skills,
                                          0,
                                          (skills.length / 3).ceil(),
                                          scaleFactor,
                                          8,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: _buildSkillssColumn(
                                          skills,
                                          (skills.length / 3).ceil(),
                                          (skills.length / 3 * 2).ceil(),
                                          scaleFactor,
                                          8,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: _buildSkillssColumn(
                                          skills,
                                          (skills.length / 3 * 2).ceil(),
                                          skills.length,
                                          scaleFactor,
                                          8,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],

                        // PROJECTS SECTION
                        if (projects.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.only(top: 16 * scaleFactor),
                            child: Row(
                              children: [
                                Text(
                                  'PROJECTS',
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: 3 * scaleFactor),
                            child: Divider(
                              color: Color(0xff384c41),
                              thickness: 1 * scaleFactor,
                              height: 0,
                            ),
                          ),

                          ...projects.map((project) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// Project Name + Start Date
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 12 * scaleFactor,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          project.name,
                                          // maxLines: 1,
                                          // overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          project.startDate ?? '',
                                          style: TextStyle(
                                            fontSize: 8 * scaleFactor,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(height: 3 * scaleFactor),

                                /// Description + End Date
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        project.description,
                                        softWrap: true,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        project.endDate ?? '',
                                        style: TextStyle(
                                          fontSize: 8 * scaleFactor,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 3 * scaleFactor),

                                /// Technologies + Link
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        project.technologies.join(', '),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 8 * scaleFactor,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        project.link ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 8 * scaleFactor,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 8 * scaleFactor),
                              ],
                            );
                          }),
                        ],
                        // CERTIFICATIONS SECTION
                        if (certifications.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.only(top: 16 * scaleFactor),
                            child: Row(
                              children: [
                                Text(
                                  'CERTIFICATIONS',
                                  style: TextStyle(
                                    color: Color(0xff384c41),
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 3 * scaleFactor),
                            child: Divider(
                              color: Color(0xff384c41),
                              thickness: 1 * scaleFactor,
                              height: 0,
                              indent: 0,
                              endIndent: 0,
                            ),
                          ),
                          ...certifications.map(
                            (cert) => Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 12 * scaleFactor,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${cert.name}, ${cert.organization}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          cert.issueDate,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Roboto',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 12 * scaleFactor,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,

                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${cert.expiryDate}, ${cert.credentialId}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                      // Flexible(
                                      //   child: Text(
                                      //     // "",
                                      //     cert.url!,
                                      //     // cert.url.isEmpty ? '' : cert.url,
                                      //     style: TextStyle(
                                      //       color: Colors.black,
                                      //       fontSize: 8 * scaleFactor,
                                      //       fontWeight: FontWeight.normal,
                                      //       fontFamily: 'Roboto',
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 8 * scaleFactor),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSkillssColumn(
    List<String> skills,
    int start,
    int end,
    double scaleFactor,
    double fontSize,
  ) {
    List<Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        Padding(
          padding: EdgeInsets.only(top: i == start ? 0 : 4 * scaleFactor),
          child: Row(
            children: [
              Container(
                width: 3 * scaleFactor,
                height: 3 * scaleFactor,
                decoration: const BoxDecoration(
                  color: Color(0xff384c41),
                  shape: BoxShape.circle,
                ),
                child: ClipOval(),
              ),
              Expanded(
                child: Text(
                  ' ${skills[i]}',
                  style: TextStyle(fontSize: fontSize * scaleFactor),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildModernDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(0),
          child: Container(
            child: Column(
              children: [
                SizedBox(
                  // height: 150 * scaleFactor,
                  width: double.infinity,
                  // color: Colors.black,
                  // color: Color(0xffB9CDC2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 4 * scaleFactor),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              personalInfo.fullName.isNotEmpty
                                  ? personalInfo.fullName.toUpperCase()
                                  : '',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.green[800],
                                fontSize: 28 * scaleFactor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 2 * scaleFactor),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (personalInfo.info.isNotEmpty)
                                  Text(
                                    personalInfo.info,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 9 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                if (personalInfo.professionalSummary.isNotEmpty)
                                  Text(
                                    personalInfo.professionalSummary,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 9 * scaleFactor,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8 * scaleFactor),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 4 * scaleFactor,
                            height: 4 * scaleFactor,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(),
                          ),
                          SizedBox(width: 4 * scaleFactor),
                          Expanded(
                            child: Text(
                              personalInfo.email.isNotEmpty
                                  ? personalInfo.email
                                  : '',

                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          SizedBox(width: 10 * scaleFactor),
                          Container(
                            width: 4 * scaleFactor,
                            height: 4 * scaleFactor,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(),
                          ),
                          SizedBox(width: 4 * scaleFactor),
                          Expanded(
                            child: Text(
                              personalInfo.phone.isNotEmpty
                                  ? personalInfo.phone
                                  : '',

                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 4 * scaleFactor,
                            height: 4 * scaleFactor,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(),
                          ),
                          SizedBox(width: 4 * scaleFactor),
                          Expanded(
                            child: Text(
                              personalInfo.location.isNotEmpty
                                  ? personalInfo.location
                                  : '',

                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          SizedBox(width: 10 * scaleFactor),
                          Container(
                            width: 4 * scaleFactor,
                            height: 4 * scaleFactor,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(),
                          ),
                          SizedBox(width: 4 * scaleFactor),
                          Expanded(
                            child: Text(
                              personalInfo.website.isNotEmpty
                                  ? personalInfo.website
                                  : '',

                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 4 * scaleFactor,
                            height: 4 * scaleFactor,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: ClipOval(),
                          ),
                          SizedBox(width: 4 * scaleFactor),
                          Expanded(
                            child: Text(
                              personalInfo.linkedIn.isNotEmpty
                                  ? personalInfo.linkedIn
                                  : '',

                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 28 * scaleFactor),
                Container(
                  child: Column(
                    children: [
                      // OBJECTIVE SECTION
                      Container(
                        height: 20 * scaleFactor,
                        width: double.infinity,
                        color: Colors.grey[200],
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'OBJECTIVE',
                              style: TextStyle(
                                color: Colors.green[800],
                                fontSize: 10 * scaleFactor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 12 * scaleFactor),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                personalInfo.professionalSummary.isNotEmpty
                                    ? personalInfo.professionalSummary
                                    : "",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8 * scaleFactor,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // // WORK EXPERIENCE SECTION
                      if (experiences.isNotEmpty) ...[
                        Padding(
                          padding: EdgeInsets.only(top: 16 * scaleFactor),
                          child: Container(
                            height: 20 * scaleFactor,
                            width: double.infinity,
                            color: Colors.grey[200],
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'EXPERIENCE',
                                  style: TextStyle(
                                    color: Colors.green[800],
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        ...experiences.map(
                          (experience) => Padding(
                            padding: EdgeInsets.only(top: 12 * scaleFactor),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  '${experience.location},',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8 * scaleFactor,
                                    // fontWeight: FontWeight.bold,
                                    fontFamily: 'OpenSans',
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: 0 * scaleFactor,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${experience.jobTitle},',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'OpenSans',
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 8 * scaleFactor,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Roboto',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        experience.company,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (experience.description.isNotEmpty) ...[
                                  SizedBox(height: 1 * scaleFactor),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: experience.description
                                        .split('\n')
                                        .map(
                                          (point) => point.trim().isNotEmpty
                                              ? Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      '• ',
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize:
                                                            8 * scaleFactor,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily: 'Roboto',
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Text(
                                                        point,
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize:
                                                              8 * scaleFactor,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Roboto',
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              : SizedBox(),
                                        )
                                        .toList(),
                                  ),
                                ],
                                SizedBox(height: 8 * scaleFactor),
                              ],
                            ),
                          ),
                        ),
                      ],

                      // EDUCATION SECTION
                      if (education.isNotEmpty) ...[
                        SizedBox(height: 20 * scaleFactor),
                        Container(
                          height: 20 * scaleFactor,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'EDUCATION',
                                style: TextStyle(
                                  color: Colors.green[800],
                                  fontSize: 10 * scaleFactor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        ...education.map(
                          (edu) => Column(
                            children: [
                              // Degree + Graduation Date + Location
                              Padding(
                                padding: EdgeInsets.only(top: 12 * scaleFactor),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${edu.degree}${edu.school.isNotEmpty ? ',' : ''}',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        '${edu.graduationDate}${edu.location.isNotEmpty ? ',' : ''}',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // School + Location
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      edu.school,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      edu.location,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 2 * scaleFactor),

                              // Field of Study + GPA
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      edu.fieldOfStudy,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      edu.gpa,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 2 * scaleFactor),

                              // Description
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      edu.description,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                        fontSize: 8 * scaleFactor,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'OpenSans',
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 8 * scaleFactor),
                            ],
                          ),
                        ),
                      ],

                      // // SKILLS SECTION
                      if (skills.isNotEmpty) ...[
                        SizedBox(height: 20 * scaleFactor),
                        Container(
                          height: 20 * scaleFactor,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'SKILLS',
                                    style: TextStyle(
                                      color: Colors.green[800],
                                      fontSize: 10 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 12 * scaleFactor),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: _buildSkillssColumn(
                                        skills,
                                        0,
                                        (skills.length / 3).ceil(),
                                        scaleFactor,
                                        8,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: _buildSkillssColumn(
                                        skills,
                                        (skills.length / 3).ceil(),
                                        (skills.length / 3 * 2).ceil(),
                                        scaleFactor,
                                        8,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: _buildSkillssColumn(
                                        skills,
                                        (skills.length / 3 * 2).ceil(),
                                        skills.length,
                                        scaleFactor,
                                        8,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],

                      // PROJECTS SECTION
                      if (projects.isNotEmpty) ...[
                        SizedBox(height: 20 * scaleFactor),
                        Container(
                          height: 20 * scaleFactor,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'PROJECTS',
                                style: TextStyle(
                                  color: Colors.green[800],
                                  fontSize: 10 * scaleFactor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ...projects.map((project) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Project Name + Start Date
                              Padding(
                                padding: EdgeInsets.only(top: 12 * scaleFactor),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        project.name,
                                        // maxLines: 1,
                                        // overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        project.startDate ?? '',
                                        style: TextStyle(
                                          fontSize: 8 * scaleFactor,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 3 * scaleFactor),

                              /// Description + End Date
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      project.description,
                                      softWrap: true,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 8 * scaleFactor,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      project.endDate ?? '',
                                      style: TextStyle(
                                        fontSize: 8 * scaleFactor,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 3 * scaleFactor),

                              /// Technologies + Link
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      project.technologies.join(', '),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 8 * scaleFactor,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      project.link ?? '',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 8 * scaleFactor,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 8 * scaleFactor),
                            ],
                          );
                        }),
                      ],

                      //CERTIFICATIONS SECTION
                      if (certifications.isNotEmpty) ...[
                        SizedBox(height: 20 * scaleFactor),
                        Container(
                          height: 20 * scaleFactor,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'CERTIFICATIONS',
                                style: TextStyle(
                                  color: Colors.green[800],
                                  fontSize: 10 * scaleFactor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        ...certifications.map(
                          (cert) => Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 12 * scaleFactor),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${cert.name}, ${cert.organization}',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        cert.issueDate,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: EdgeInsets.only(top: 12 * scaleFactor),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${cert.expiryDate}, ${cert.credentialId}',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 8 * scaleFactor,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'OpenSans',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 8 * scaleFactor),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSkillszColumn(
    List<String> skills,
    int start,
    int end,
    double scaleFactor,
  ) {
    List<Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        Padding(
          padding: EdgeInsets.only(
            top: skillWidgets.isEmpty ? 0 : 4 * scaleFactor,
          ),
          child: Row(
            children: [
              Container(
                width: 3 * scaleFactor,
                height: 3 * scaleFactor,
                decoration: const BoxDecoration(
                  color: Color(0xff384c41),
                  shape: BoxShape.circle,
                ),
                child: ClipOval(),
              ),
              Text(
                ' ${skills[i]}',
                style: TextStyle(fontSize: 7 * scaleFactor),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildExecutiveDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    var size = MediaQuery.of(context).size;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(0),
          child: Container(
            child: Column(
              children: [
                Container(
                  // color: Color(0xff495963),
                  child: Column(
                    children: [
                      // Header Section
                      Container(
                        color: Color(0xff495963),
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(width: 10 * scaleFactor),
                              Container(
                                color: Color(0xff495963),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 80 * scaleFactor,
                                      height: 80 * scaleFactor,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade300,
                                        shape: BoxShape.circle,
                                      ),
                                      child: ClipOval(
                                        child: _buildProfileImage(personalInfo),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  // color: const Color.fromARGB(255, 255, 81, 174),
                                  child: Wrap(
                                    // mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            personalInfo.fullName.isNotEmpty
                                                ? personalInfo.fullName
                                                      .toUpperCase()
                                                : '',
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 22 * scaleFactor,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Montserrat',
                                            ),
                                          ),
                                          SizedBox(height: 2 * scaleFactor),
                                          if (personalInfo.info.isNotEmpty)
                                            Text(
                                              personalInfo.info,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 8 * scaleFactor,
                                                fontWeight: FontWeight.normal,
                                                fontStyle: FontStyle.italic,
                                                fontFamily: 'OpenSans',
                                              ),
                                            ),
                                          if (personalInfo
                                              .professionalSummary
                                              .isNotEmpty)
                                            Text(
                                              personalInfo.professionalSummary,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 8 * scaleFactor,
                                                fontWeight: FontWeight.normal,
                                                fontStyle: FontStyle.italic,
                                                fontFamily: 'OpenSans',
                                              ),
                                            ),
                                          SizedBox(height: 6 * scaleFactor),
                                          Wrap(
                                            children: [
                                              Container(
                                                width: 3 * scaleFactor,
                                                height: 3 * scaleFactor,
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: ClipOval(
                                                  // child: _buildProfileImage(personalInfo),
                                                ),
                                              ),
                                              Text(
                                                ' ${personalInfo.email.isNotEmpty ? personalInfo.email : ''}',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 8 * scaleFactor,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Roboto',
                                                ),
                                              ),
                                              SizedBox(width: 8 * scaleFactor),
                                              Container(
                                                width: 3 * scaleFactor,
                                                height: 3 * scaleFactor,
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: ClipOval(),
                                                // child: _buildProfileImage(personalInfo),
                                              ),
                                              Text(
                                                ' ${personalInfo.phone.isNotEmpty ? personalInfo.phone : ''}',

                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 8 * scaleFactor,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Roboto',
                                                ),
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 6 * scaleFactor),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                width: 3 * scaleFactor,
                                                height: 3 * scaleFactor,
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: ClipOval(
                                                  // child: _buildProfileImage(personalInfo),
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  ' ${personalInfo.location.isNotEmpty ? personalInfo.location : ''}',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 8 * scaleFactor,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Roboto',
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(width: 8 * scaleFactor),

                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                width: 3 * scaleFactor,
                                                height: 3 * scaleFactor,
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: ClipOval(),
                                                // child: _buildProfileImage(personalInfo),
                                              ),

                                              Expanded(
                                                child: Text(
                                                  ' ${personalInfo.website.isNotEmpty ? personalInfo.website : ''}',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 8 * scaleFactor,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Roboto',
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 6 * scaleFactor),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(width: 8 * scaleFactor),
                                              Container(
                                                width: 3 * scaleFactor,
                                                height: 3 * scaleFactor,
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                // child: ClipOval(),
                                                child: ClipOval(
                                                  // child: _buildProfileImage(personalInfo),
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  ' ${personalInfo.linkedIn.isNotEmpty ? personalInfo.linkedIn : ''}',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 8 * scaleFactor,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Roboto',
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(width: isMobile ? 8 : 16),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 20 * scaleFactor),

                      // Main Content - Two Column Layout
                      Container(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Left Column
                            Expanded(
                              flex: 1,
                              child: _buildLeftjColumn(
                                personalInfo,
                                experiences,
                                education,
                                scaleFactor,
                                size,
                              ),
                            ),

                            SizedBox(width: 20 * scaleFactor),

                            // Right Column
                            Expanded(
                              flex: 1,
                              child: _buildRightjColumn(
                                skills,
                                projects,
                                certifications,
                                scaleFactor,
                                size,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // Template Info Card
                _buildTemplateInfojCard(),
                SizedBox(height: 20),
                // Customize Button
                _buildCustomizejButton(3),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Template Info Card Method
  Widget _buildTemplateInfojCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.mediumGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _getTemplatejColor(3).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _getTemplatejColor(3).withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  'Executive',
                  style: TextStyle(
                    color: _getTemplatejColor(3),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.primaryPurple,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Selected',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Executive Profile',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Executive resume sample with a contemporary approach and eye-catching design that makes sure spotted first',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
              fontFamily: 'Poppins',
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Customize Button Method
  Widget _buildCustomizejButton(int templateIndex) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primaryPurple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Customize functionality
            _onTemplatejSelected(templateIndex);
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.edit_outlined,
                  color: AppColors.primaryPurple,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  'Customize This Template',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Get Template Color Method
  Color _getTemplatejColor(int index) {
    switch (index) {
      case 0:
        return Colors.blue;
      case 1:
        return Colors.green;
      case 2:
        return Colors.orange;
      case 3:
        return Color(0xff495963); // Executive template color
      default:
        return Colors.blue;
    }
  }

  // Template Selection Handler
  void _onTemplatejSelected(int index) {
    // Handle template selection logic here
    // You need to implement this method based on your app's state management
    // Example:
    // if (onTemplateSelected != null) {
    //   onTemplateSelected(index);
    // }
  }

  Widget _buildLeftjColumn(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      children: [
        // OBJECTIVE Section
        _buildSectionjHeader('OBJECTIVE', scaleFactor),
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  personalInfo.professionalSummary.isNotEmpty
                      ? personalInfo.professionalSummary
                      : "",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20 * scaleFactor),

        // WORK Section
        // if (experiences.isNotEmpty) ...[
        //   _buildSectionjHeader('WORK', scaleFactor),
        //   ...experiences
        //       .map(
        //         (experience) =>
        //             _buildSimpleExperiencejItem(experience, scaleFactor, size),
        //       )
        //       .toList(),
        // ],

        // EDUCATION Section
        if (education.isNotEmpty) ...[
          _buildSectionjHeader('EDUCATION', scaleFactor),
          ...education.map(
            (edu) => _buildEducationjItem(edu, scaleFactor, size),
          ),
          SizedBox(height: 20 * scaleFactor),
        ],

        // EXPERIENCES Section (Detailed)
        if (experiences.isNotEmpty) ...[
          _buildSectionjHeader('EXPERIENCES', scaleFactor),
          ...experiences.map(
            (experience) =>
                _buildDetailedExperiencejItem(experience, scaleFactor, size),
          ),
        ],
      ],
    );
  }

  Widget _buildRightjColumn(
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      children: [
        // SKILLS Section
        if (skills.isNotEmpty) ...[
          _buildSectionjHeader('SKILLS', scaleFactor),
          _buildSkillsjSection(skills, scaleFactor, size),
          SizedBox(height: 20 * scaleFactor),
        ],
        // PROJECTS Section
        if (projects.isNotEmpty) ...[
          _buildSectionjHeader('PROJECTS', scaleFactor),
          ...projects.map(
            (project) => _buildProjectjItem(project, scaleFactor, size),
          ),
        ],

        // CERTIFICATION Section
        if (certifications.isNotEmpty) ...[
          _buildSectionjHeader('CERTIFICATION', scaleFactor),
          ...certifications.map(
            (cert) => _buildCertificationjItem(cert, scaleFactor, size),
          ),
          SizedBox(height: 20 * scaleFactor),
        ],

        // HOBBIES Section
        if (widget.hobbies.isNotEmpty) ...[
          _buildSectionjHeader('HOBBIES', scaleFactor),
          _buildHobbiesjSection(widget.hobbies, scaleFactor, size),
        ],
      ],
    );
  }

  // Hobbies Section Builder
  Widget _buildHobbiesjSection(
    List<String> hobbies,
    double scaleFactor,
    Size size,
  ) {
    if (hobbies.isEmpty) {
      return Padding(
        padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
        child: Text(
          "No hobbies listed.",
          style: TextStyle(
            color: Colors.black54,
            fontSize: 8 * scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
      );
    }

    // Render hobbies in multiple columns (try 3 columns) so items can appear
    // on the same row when there's enough horizontal space (matches preview).
    int columns = 3;
    int itemsPerColumn = (hobbies.length / columns).ceil();
    List<Widget> hobbyColumns = [];

    for (int i = 0; i < columns; i++) {
      int start = i * itemsPerColumn;
      int end = (i + 1) * itemsPerColumn;
      if (start >= hobbies.length) {
        hobbyColumns.add(Expanded(child: Column()));
        continue;
      }
      if (end > hobbies.length) end = hobbies.length;

      hobbyColumns.add(
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: hobbies
                .sublist(start, end)
                .map(
                  (hobby) => Padding(
                    padding: EdgeInsets.only(
                      top: size.height * 0.004 * scaleFactor,
                    ),
                    child: Row(
                      children: [
                        _buildContactjDot(
                          3 * scaleFactor,
                          const Color(0xff384c41),
                        ),
                        SizedBox(width: 6 * scaleFactor),
                        Expanded(
                          child: Text(
                            ' $hobby',
                            style: TextStyle(fontSize: 8 * scaleFactor),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: hobbyColumns,
      ),
    );
  }

  Widget _buildSimpleExperiencejItem(
    Experience experience,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '${experience.location},',
          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            // fontWeight: FontWeight.bold,
            fontFamily: 'OpenSans',
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 0 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${experience.jobTitle},',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                experience.company,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        if (experience.description.isNotEmpty) ...[
          SizedBox(height: 1 * scaleFactor),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: experience.description
                .split('\n')
                .map(
                  (point) => point.trim().isNotEmpty
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Roboto',
                              ),
                            ),
                            Expanded(
                              child: Text(
                                point,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8 * scaleFactor,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: 'Roboto',
                                ),
                              ),
                            ),
                          ],
                        )
                      : SizedBox(),
                )
                .toList(),
          ),
        ],
        SizedBox(height: 8 * scaleFactor),
      ],
    );

    //  Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child: Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Text(
    //             '${experience.jobTitle},',
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //           SizedBox(width: size.width * 0.020 * scaleFactor),
    //           Text(
    //             '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     Row(
    //       children: [
    //         Text(
    //           experience.company,
    //           style: TextStyle(
    //             color: Colors.black,
    //             fontStyle: FontStyle.italic,
    //             fontSize: 8 * scaleFactor,
    //             fontWeight: FontWeight.normal,
    //           ),
    //         ),
    //       ],
    //     ),
    //     SizedBox(height: 1 * scaleFactor),
    //     if (experience.website != null && experience.website!.isNotEmpty)
    //       Padding(
    //         padding: EdgeInsets.only(top: 0),
    //         child: Row(
    //           children: [
    //             Text(
    //               experience.website!,
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.normal,
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     SizedBox(height: 20 * scaleFactor),
    //   ],
    // );
  }

  Widget _buildDetailedExperiencejItem(
    Experience experience,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '${experience.location},',
          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            // fontWeight: FontWeight.bold,
            fontFamily: 'OpenSans',
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 0 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${experience.jobTitle},',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                experience.company,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        if (experience.description.isNotEmpty) ...[
          SizedBox(height: 1 * scaleFactor),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: experience.description
                .split('\n')
                .map(
                  (point) => point.trim().isNotEmpty
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Roboto',
                              ),
                            ),
                            Expanded(
                              child: Text(
                                point,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8 * scaleFactor,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: 'Roboto',
                                ),
                              ),
                            ),
                          ],
                        )
                      : SizedBox(),
                )
                .toList(),
          ),
        ],
        SizedBox(height: 8 * scaleFactor),
      ],
    );

    // Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child: Row(
    //         children: [
    //           Expanded(
    //             child: Text(
    //               '${experience.jobTitle},',
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.bold,
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     Row(
    //       children: [
    //         Text(
    //           experience.company,
    //           style: TextStyle(
    //             color: Colors.black,
    //             fontStyle: FontStyle.italic,
    //             fontSize: 8 * scaleFactor,
    //             fontWeight: FontWeight.normal,
    //           ),
    //         ),
    //       ],
    //     ),
    //     SizedBox(height: 1 * scaleFactor),
    //     Padding(
    //       padding: EdgeInsets.only(top: 0),
    //       child: Row(
    //         children: [
    //           Text(
    //             '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     SizedBox(height: 4 * scaleFactor),
    //     ...experience.description
    //         .split('\n')
    //         .map(
    //           (point) => point.trim().isNotEmpty
    //               ? Column(
    //                   crossAxisAlignment: CrossAxisAlignment.start,
    //                   children: [
    //                     Row(
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                         Text(
    //                           '- ',
    //                           style: TextStyle(
    //                             color: Colors.black,
    //                             fontSize: 8 * scaleFactor,
    //                             fontWeight: FontWeight.normal,
    //                           ),
    //                         ),
    //                         Expanded(
    //                           child: Text(
    //                             point,
    //                             style: TextStyle(
    //                               color: Colors.black,
    //                               fontSize: 8 * scaleFactor,
    //                               fontWeight: FontWeight.normal,
    //                             ),
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ],
    //                 )
    //               : SizedBox(),
    //         )
    //         .toList(),
    //     SizedBox(height: 12 * scaleFactor),
    //   ],
    // );
  }

  Widget _buildEducationjItem(Education edu, double scaleFactor, Size size) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${edu.degree}${edu.school.isNotEmpty ? ',' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  '${edu.graduationDate}${edu.location.isNotEmpty ? ',' : ''}',

                  // edu.graduationDate,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.school,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
            Flexible(
              child: Text(
                edu.location,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2 * scaleFactor),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.fieldOfStudy,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),

            Flexible(
              child: Text(
                edu.gpa,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2 * scaleFactor),

        Row(
          children: [
            Flexible(
              child: Text(
                edu.description,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 8 * scaleFactor),
      ],
    );

    // Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child:
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Expanded(
    //             child: Text(
    //               '${edu.degree},',
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.bold,
    //               ),
    //             ),
    //           ),
    //           Text(
    //             edu.graduationDate,
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     Row(
    //       children: [
    //         Text(
    //           edu.school,
    //           style: TextStyle(
    //             color: Colors.black,
    //             fontStyle: FontStyle.italic,
    //             fontSize: 8 * scaleFactor,
    //             fontWeight: FontWeight.normal,
    //           ),
    //         ),
    //       ],
    //     ),
    //     SizedBox(height: 8 * scaleFactor),
    //   ],
    // );
  }

  Widget _buildSkillsjSection(
    List<String> skills,
    double scaleFactor,
    Size size,
  ) {
    int columns = 2;
    int itemsPerColumn = (skills.length / columns).ceil();

    List<Widget> skillColumns = [];

    for (int i = 0; i < columns; i++) {
      int start = i * itemsPerColumn;
      int end = (i + 1) * itemsPerColumn;
      if (start >= skills.length) {
        // no items for this column
        skillColumns.add(Expanded(child: Column()));
        continue;
      }

      if (end > skills.length) end = skills.length;

      skillColumns.add(
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: skills
                .sublist(start, end)
                .map(
                  (skill) => Padding(
                    padding: EdgeInsets.only(
                      top: size.height * 0.004 * scaleFactor,
                    ),
                    child: Row(
                      children: [
                        _buildContactjDot(3 * scaleFactor, Color(0xff384c41)),
                        Expanded(
                          child: Text(
                            ' $skill',
                            style: TextStyle(fontSize: 7 * scaleFactor),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: skillColumns,
      ),
    );
  }

  Widget _buildCertificationjItem(
    Certification cert,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${cert.name}, ${cert.organization}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  cert.issueDate,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),

        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Expanded(
                child: Text(
                  '${cert.expiryDate}, ${cert.credentialId}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              // Flexible(
              //   child: Text(
              //     // "",
              //     cert.url!,
              //     // cert.url.isEmpty ? '' : cert.url,
              //     style: TextStyle(
              //       color: Colors.black,
              //       fontSize: 8 * scaleFactor,
              //       fontWeight: FontWeight.normal,
              //       fontFamily: 'Roboto',
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
        SizedBox(height: 8 * scaleFactor),
      ],
    );
    // Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child: Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Expanded(
    //             child: Text(
    //               '${cert.name},',
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.bold,
    //               ),
    //             ),
    //           ),
    //           SizedBox(width: size.width * 0.020 * scaleFactor),
    //           Flexible(
    //             child: Text(
    //               cert.issueDate,
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.normal,
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     Row(
    //       children: [
    //         Text(
    //           cert.organization,
    //           style: TextStyle(
    //             color: Colors.black,
    //             fontStyle: FontStyle.italic,
    //             fontSize: 8 * scaleFactor,
    //             fontWeight: FontWeight.normal,
    //           ),
    //         ),
    //       ],
    //     ),
    //     SizedBox(height: 1 * scaleFactor),
    //     // if (cert.url != null && cert.url!.isNotEmpty)
    //     Padding(
    //       padding: EdgeInsets.only(top: 0),
    //       child: Row(
    //         children: [
    //           Text(
    //             "",
    //             // cert.url!,
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     SizedBox(height: 20 * scaleFactor),
    //   ],
    // );
  }

  Widget _buildProjectjItem(Project project, double scaleFactor, Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  project.name,
                  // maxLines: 1,
                  // overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              SizedBox(width: 6),
              Flexible(
                child: Text(
                  project.startDate ?? '',
                  style: TextStyle(
                    fontSize: 8 * scaleFactor,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 3 * scaleFactor),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                project.description,
                softWrap: true,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                project.endDate ?? '',
                style: TextStyle(
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 3 * scaleFactor),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                project.technologies.join(', '),
                // maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                project.link ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 8 * scaleFactor),
      ],
    );

    // Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child: Row(
    //         children: [
    //           Text(
    //             project.name,
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     SizedBox(height: 3 * scaleFactor),
    //     Padding(
    //       padding: EdgeInsets.only(top: 0),
    //       child: Row(
    //         children: [
    //           Expanded(
    //             child: Text(
    //               project.description,
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.normal,
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     SizedBox(height: 12 * scaleFactor),
    //   ],
    // );
  }

  Widget _buildVolunteerjExperience(double scaleFactor, Size size) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
          child: Row(
            children: [
              Text(
                '',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 4 * scaleFactor),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 2 * scaleFactor),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12 * scaleFactor),

        // Second volunteer experience
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.008 * scaleFactor),
          child: Row(
            children: [
              Text(
                '',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '',
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 4 * scaleFactor),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 2 * scaleFactor),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactjDot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: ClipOval(),
    );
  }

  Widget _buildSectionjHeader(String title, double scaleFactor) {
    return Container(
      height: 20 * scaleFactor,
      width: double.infinity,
      color: Color(0xffeeeef6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Color(0xff384c41),
              fontSize: 10 * scaleFactor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildSimpleDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    var size = MediaQuery.of(context).size;

    return Container(
      // margin: EdgeInsets.only(left: 5, right: 5),
      // color: Colors.amber,
      child: Padding(
        padding: EdgeInsets.all(0),

        child: Column(
          children: [
            Container(
              // height: 150 * scaleFactor,
              width: double.infinity,
              color: Color(0xffA52C4A),
              child: Padding(
                padding: const EdgeInsets.only(top: 7, left: 9, right: 9),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 6 * scaleFactor),
                    // Profile Image
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildProfileImage(
                          personalInfo,
                          size: 60 * scaleFactor,
                        ),
                      ],
                    ),
                    SizedBox(height: 4 * scaleFactor),

                    Text(
                      personalInfo.fullName.isNotEmpty
                          ? personalInfo.fullName.toUpperCase()
                          : '',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22 * scaleFactor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    SizedBox(height: 2 * scaleFactor),
                    // Show the Intro (info) under the name in the Simple template header
                    Text(
                      personalInfo.info.isNotEmpty ? personalInfo.info : '',
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8 * scaleFactor,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                        fontFamily: 'OpenSans',
                      ),
                    ),
                    // SizedBox(height: 6 * scaleFactor),
                    Wrap(
                      children: [
                        Container(
                          width: 3 * scaleFactor,
                          height: 3 * scaleFactor,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: personalInfo.profileImageBytes != null
                              ? ClipOval(
                                  child: Image.memory(
                                    personalInfo.profileImageBytes!,
                                    fit: BoxFit.cover,
                                    width: 3 * scaleFactor,
                                    height: 3 * scaleFactor,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                        Text(
                          ' ${personalInfo.email.isNotEmpty ? personalInfo.email : ''}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8 * scaleFactor,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Roboto',
                          ),
                        ),
                        SizedBox(width: 8 * scaleFactor),
                        Container(
                          width: 3 * scaleFactor,
                          height: 3 * scaleFactor,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: personalInfo.profileImageBytes != null
                              ? ClipOval(
                                  child: Image.memory(
                                    personalInfo.profileImageBytes!,
                                    fit: BoxFit.cover,
                                    width: 3 * scaleFactor,
                                    height: 3 * scaleFactor,
                                  ),
                                )
                              : const SizedBox.shrink(),
                          // child: _buildProfileImage(personalInfo),
                        ),
                        Text(
                          ' ${personalInfo.phone.isNotEmpty ? personalInfo.phone : ''}',
                          textAlign: TextAlign.center,

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8 * scaleFactor,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6 * scaleFactor),
                    // SizedBox(height: 6 * scaleFactor),
                    Wrap(
                      children: [
                        Container(
                          width: 3 * scaleFactor,
                          height: 3 * scaleFactor,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            // child: _buildProfileImage(personalInfo),
                          ),
                        ),
                        Text(
                          ' ${personalInfo.location.isNotEmpty ? personalInfo.location : ''}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8 * scaleFactor,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Roboto',
                          ),
                        ),
                        SizedBox(width: 8 * scaleFactor),
                        Container(
                          width: 3 * scaleFactor,
                          height: 3 * scaleFactor,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: personalInfo.profileImageBytes != null
                              ? ClipOval(
                                  child: Image.memory(
                                    personalInfo.profileImageBytes!,
                                    fit: BoxFit.cover,
                                    width: 3 * scaleFactor,
                                    height: 3 * scaleFactor,
                                  ),
                                )
                              : const SizedBox.shrink(),
                          // child: _buildProfileImage(personalInfo),
                        ),
                        Text(
                          ' ${personalInfo.website.isNotEmpty ? personalInfo.website : ''}',
                          textAlign: TextAlign.center,

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8 * scaleFactor,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                    Text(
                      personalInfo.website.isNotEmpty
                          ? personalInfo.website
                          : '',
                      textAlign: TextAlign.center,
                      // overflow: TextOverflow.ellipsis,
                      // maxLines: 1,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8 * scaleFactor,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                        fontFamily: 'OpenSans',
                      ),
                    ),

                    SizedBox(height: 6 * scaleFactor),
                  ],
                ),
              ),
            ),

            // Main Content
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 7, left: 9, right: 9),
                child: Column(
                  children: [
                    // OBJECTIVE Section
                    _buildSectionWithvDivider('OBJECTIVE', scaleFactor),
                    Padding(
                      padding: EdgeInsets.only(
                        top: size.height * 0.012 * scaleFactor,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              personalInfo.professionalSummary.isNotEmpty
                                  ? personalInfo.professionalSummary
                                  : "",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // WORK Section
                    if (experiences.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _buildSectionWithvDivider('WORK', scaleFactor),
                      ...experiences.map(
                        (experience) => _buildWorkExperiencevItem(
                          experience,
                          scaleFactor,
                          size,
                        ),
                      ),
                    ],

                    // EDUCATION Section
                    if (education.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _buildSectionWithvDivider('EDUCATION', scaleFactor),
                      ...education.map(
                        (edu) => _buildEducationvItem(edu, scaleFactor, size),
                      ),
                    ],

                    // SKILLS Section
                    if (skills.isNotEmpty) ...[
                      _buildSectionWithvDivider('SKILLS', scaleFactor),
                      _buildSkillsjSection(skills, scaleFactor, size),
                      SizedBox(height: 20 * scaleFactor),
                    ],

                    // CERTIFICATION Section
                    if (certifications.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _buildSectionWithvDivider('CERTIFICATION', scaleFactor),
                      ...certifications.map(
                        (cert) =>
                            _buildCertificationvItem(cert, scaleFactor, size),
                      ),
                    ],

                    // HOBBIES Section
                    SizedBox(height: 16 * scaleFactor),
                    if ((personalInfo.hobbies ?? <String>[]).isNotEmpty ||
                        widget.hobbies.isNotEmpty) ...[
                      _buildSectionWithvDivider('HOBBIES', scaleFactor),
                      _buildHobbiesjSection(
                        (personalInfo.hobbies ?? widget.hobbies),
                        scaleFactor,
                        size,
                      ),
                    ],

                    // PROJECTS Section (moved to end)
                    if (projects.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _buildSectionWithvDivider('PROJECTS ', scaleFactor),
                      ...projects.map(
                        (project) =>
                            _buildProjectvItem(project, scaleFactor, size),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkExperiencevItem(
    Experience experience,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '${experience.location},',
          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            // fontWeight: FontWeight.bold,
            fontFamily: 'OpenSans',
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 0 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${experience.jobTitle},',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                experience.company,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        if (experience.description.isNotEmpty) ...[
          SizedBox(height: 1 * scaleFactor),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: experience.description
                .split('\n')
                .map(
                  (point) => point.trim().isNotEmpty
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Roboto',
                              ),
                            ),
                            Expanded(
                              child: Text(
                                point,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8 * scaleFactor,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: 'Roboto',
                                ),
                              ),
                            ),
                          ],
                        )
                      : SizedBox(),
                )
                .toList(),
          ),
        ],
        SizedBox(height: 8 * scaleFactor),
      ],
    );

    //  Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child: Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Text(
    //             '${experience.jobTitle},',
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 9 * scaleFactor,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //           SizedBox(width: size.width * 0.180 * scaleFactor),
    //           Text(
    //             '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     Row(
    //       children: [
    //         Text(
    //           experience.company,
    //           style: TextStyle(
    //             color: Colors.black,
    //             fontStyle: FontStyle.italic,
    //             fontSize: 8 * scaleFactor,
    //             fontWeight: FontWeight.normal,
    //           ),
    //         ),
    //       ],
    //     ),
    //     SizedBox(height: 1 * scaleFactor),
    //     if (experience.website != null && experience.website!.isNotEmpty)
    //       Padding(
    //         padding: EdgeInsets.only(top: 0),
    //         child: Row(
    //           children: [
    //             Text(
    //               experience.website!,
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.normal,
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //   ],
    // );
  }

  Widget _buildDetailedExperiencevItem(
    Experience experience,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${experience.jobTitle},',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                experience.company,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 1 * scaleFactor),
        Padding(
          padding: EdgeInsets.only(top: 0),
          child: Row(
            children: [
              Flexible(
                child: Text(
                  '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 4 * scaleFactor),
        ...experience.description
            .split('\n')
            .map(
              (point) => point.trim().isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 7 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                point,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 7 * scaleFactor,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : SizedBox(),
            ),
      ],
    );
  }

  Widget _buildEducationvItem(Education edu, double scaleFactor, Size size) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${edu.degree}${edu.school.isNotEmpty ? ',' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  '${edu.graduationDate}${edu.location.isNotEmpty ? ',' : ''}',

                  // edu.graduationDate,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.school,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
            Flexible(
              child: Text(
                edu.location,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2 * scaleFactor),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.fieldOfStudy,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),

            Flexible(
              child: Text(
                edu.gpa,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2 * scaleFactor),

        Row(
          children: [
            Flexible(
              child: Text(
                edu.description,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 8 * scaleFactor),
      ],
    );
  }

  Widget _buildSkillsvSection(
    List<String> skills,
    double scaleFactor,
    Size size,
  ) {
    int columns = 3;
    int itemsPerColumn = (skills.length / columns).ceil();

    List<Widget> skillColumns = [];

    for (int i = 0; i < columns; i++) {
      int start = i * itemsPerColumn;
      int end = (i + 1) * itemsPerColumn;
      if (start >= skills.length) {
        skillColumns.add(Expanded(child: Column()));
        continue;
      }

      if (end > skills.length) end = skills.length;

      skillColumns.add(
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: skills
                .sublist(start, end)
                .map(
                  (skill) => Padding(
                    padding: EdgeInsets.only(
                      top: size.height * 0.004 * scaleFactor,
                    ),
                    child: Row(
                      children: [
                        _buildContactvDot(3 * scaleFactor, Color(0xffA52C4A)),
                        Expanded(
                          child: Text(
                            ' $skill',
                            style: TextStyle(fontSize: 8 * scaleFactor),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: skillColumns,
      ),
    );
  }

  Widget _buildProjectvItem(Project project, double scaleFactor, Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  project.name,
                  // maxLines: 1,
                  // overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              SizedBox(width: 6),
              Flexible(
                child: Text(
                  project.startDate ?? '',
                  style: TextStyle(
                    fontSize: 8 * scaleFactor,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 3 * scaleFactor),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                project.description,
                softWrap: true,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                project.endDate ?? '',
                style: TextStyle(
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 3 * scaleFactor),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                project.technologies.join(', '),
                // maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                project.link ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 8 * scaleFactor,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 8 * scaleFactor),
      ],
    );
  }

  Widget _buildCertificationvItem(
    Certification cert,
    double scaleFactor,
    Size size,
  ) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${cert.name}, ${cert.organization}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  cert.issueDate,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),

        Padding(
          padding: EdgeInsets.only(top: 12 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Expanded(
                child: Text(
                  '${cert.expiryDate}, ${cert.credentialId}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              // Flexible(
              //   child: Text(
              //     // "",
              //     cert.url!,
              //     // cert.url.isEmpty ? '' : cert.url,
              //     style: TextStyle(
              //       color: Colors.black,
              //       fontSize: 8 * scaleFactor,
              //       fontWeight: FontWeight.normal,
              //       fontFamily: 'Roboto',
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
        SizedBox(height: 8 * scaleFactor),
      ],
    );

    // Column(
    //   children: [
    //     Padding(
    //       padding: EdgeInsets.only(top: size.height * 0.012 * scaleFactor),
    //       child: Row(
    //         children: [
    //           Expanded(
    //             child: Text(
    //               '${cert.name},',
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontSize: 9 * scaleFactor,
    //                 fontWeight: FontWeight.bold,
    //               ),
    //             ),
    //           ),
    //           Flexible(
    //             child: Text(
    //               ' ${cert.organization}',
    //               style: TextStyle(
    //                 color: Colors.black,
    //                 fontStyle: FontStyle.italic,
    //                 fontSize: 8 * scaleFactor,
    //                 fontWeight: FontWeight.normal,
    //               ),
    //             ),
    //           ),
    //           SizedBox(width: size.width * 0.130 * scaleFactor),
    //           Text(
    //             cert.issueDate,
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //     SizedBox(height: 3 * scaleFactor),
    //     // if (cert.url != null && cert.url!.isNotEmpty)
    //     Padding(
    //       padding: EdgeInsets.only(top: 0),
    //       child: Row(
    //         children: [
    //           Text(
    //             "",
    //             // cert.url!,
    //             style: TextStyle(
    //               color: Colors.black,
    //               fontSize: 8 * scaleFactor,
    //               fontWeight: FontWeight.normal,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ],
    // );
  }

  Widget _buildContactvDot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: ClipOval(),
    );
  }

  Widget _buildSectionWithvDivider(String title, double scaleFactor) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 16 * scaleFactor),
          child: Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Color(0xffA52C4A),
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 3 * scaleFactor),
          child: Divider(
            color: Color(0xffA52C4A),
            thickness: 1 * scaleFactor,
            height: 0,
            indent: 0,
            endIndent: 0,
          ),
        ),
      ],
    );
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildProfessionalDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    var size = MediaQuery.of(context).size;

    return Container(
      // margin: EdgeInsets.only(left: 5, right: 5),
      // color: Colors.amber,
      child: Padding(
        padding: EdgeInsets.all(0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 4 * scaleFactor),

            Text(
              personalInfo.fullName.isNotEmpty
                  ? personalInfo.fullName.toUpperCase()
                  : '',
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                color: Colors.black,
                fontSize: 22 * scaleFactor,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
            SizedBox(height: 2 * scaleFactor),
            Text(
              personalInfo.professionalSummary.isNotEmpty
                  ? personalInfo.professionalSummary
                  : '',
              // textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8 * scaleFactor,
                fontWeight: FontWeight.normal,
                fontStyle: FontStyle.italic,
                fontFamily: 'OpenSans',
              ),
            ),
            // SizedBox(height: 6 * scaleFactor),
            Text(
              ' ${personalInfo.email.isNotEmpty ? personalInfo.email : ''}',
              // textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8 * scaleFactor,
                fontWeight: FontWeight.normal,
                fontFamily: 'Roboto',
              ),
            ),
            SizedBox(width: 8 * scaleFactor),
            Text(
              ' ${personalInfo.phone.isNotEmpty ? personalInfo.phone : ''}',

              // textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8 * scaleFactor,
                fontWeight: FontWeight.normal,
                fontFamily: 'Roboto',
              ),
            ),
            SizedBox(height: 6 * scaleFactor),
            Text(
              ' ${personalInfo.location.isNotEmpty ? personalInfo.location : ''}',
              // textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8 * scaleFactor,
                fontWeight: FontWeight.normal,
                fontFamily: 'Roboto',
              ),
            ),
            SizedBox(width: 8 * scaleFactor),
            Text(
              ' ${personalInfo.website.isNotEmpty ? personalInfo.website : ''}',

              // textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8 * scaleFactor,
                fontWeight: FontWeight.normal,
                fontFamily: 'Roboto',
              ),
            ),
            Text(
              personalInfo.website.isNotEmpty ? personalInfo.website : '',
              // textAlign: TextAlign.center,
              // overflow: TextOverflow.ellipsis,
              // maxLines: 1,
              style: TextStyle(
                color: Colors.black,
                fontSize: 8 * scaleFactor,
                fontWeight: FontWeight.normal,
                fontStyle: FontStyle.italic,
                fontFamily: 'OpenSans',
              ),
            ),

            SizedBox(height: 6 * scaleFactor),

            // Main Content
            Container(
              child: Padding(
                padding: const EdgeInsets.only(top: 7, left: 9, right: 9),
                child: Column(
                  children: [
                    // OBJECTIVE Section
                    _build1SectionWithvDivider('OBJECTIVE', scaleFactor),
                    Padding(
                      padding: EdgeInsets.only(
                        top: size.height * 0.012 * scaleFactor,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              personalInfo.professionalSummary.isNotEmpty
                                  ? personalInfo.professionalSummary
                                  : "",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // WORK Section
                    if (experiences.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _build1SectionWithvDivider('WORK', scaleFactor),
                      ...experiences.map(
                        (experience) => _buildWorkExperiencevItem(
                          experience,
                          scaleFactor,
                          size,
                        ),
                      ),
                    ],

                    // EDUCATION Section
                    if (education.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _build1SectionWithvDivider('EDUCATION', scaleFactor),
                      ...education.map(
                        (edu) => _buildEducationvItem(edu, scaleFactor, size),
                      ),
                    ],

                    // SKILLS Section
                    if (skills.isNotEmpty) ...[
                      // _buildSectionjHeader('SKILLS', scaleFactor),
                      _build1SectionWithvDivider('SKILLS', scaleFactor),
                      _buildSkillsjSection(skills, scaleFactor, size),
                      SizedBox(height: 20 * scaleFactor),
                    ],

                    // PROJECTS Section
                    if (projects.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _build1SectionWithvDivider(
                        'PROJECTS (MOBILE APPLICATION)',
                        scaleFactor,
                      ),
                      ...projects.map(
                        (project) =>
                            _buildProjectvItem(project, scaleFactor, size),
                      ),
                    ],

                    // CERTIFICATION Section
                    if (certifications.isNotEmpty) ...[
                      SizedBox(height: 16 * scaleFactor),
                      _build1SectionWithvDivider('CERTIFICATION', scaleFactor),
                      ...certifications.map(
                        (cert) =>
                            _buildCertificationvItem(cert, scaleFactor, size),
                      ),
                    ],

                    // HOBBIES Section
                    SizedBox(height: 16 * scaleFactor),
                    // _buildSectionWithvDivider('HOBBIES', scaleFactor),
                    Padding(
                      padding: EdgeInsets.only(
                        top: size.height * 0.012 * scaleFactor,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _build1SectionWithvDivider(String title, double scaleFactor) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 16 * scaleFactor),
          child: Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 3 * scaleFactor),
          child: Divider(
            color: Colors.black,
            thickness: 1 * scaleFactor,
            height: 0,
            indent: 0,
            endIndent: 0,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewcHeader(PersonalInfo personalInfo, double scaleFactor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 4 * scaleFactor),
        Text(
          personalInfo.fullName.isNotEmpty
              ? personalInfo.fullName.toUpperCase()
              : '',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black,
            fontSize: 28 * scaleFactor,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 2 * scaleFactor),
        if (personalInfo.info.isNotEmpty)
          Text(
            personalInfo.info,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: TextStyle(
              color: Colors.black,
              fontSize: 9 * scaleFactor,
              fontWeight: FontWeight.normal,
              fontStyle: FontStyle.italic,
            ),
          ),
        if (personalInfo.professionalSummary.isNotEmpty)
          Text(
            personalInfo.professionalSummary,
            style: TextStyle(
              color: Colors.black,
              fontSize: 9 * scaleFactor,
              fontWeight: FontWeight.normal,
              fontStyle: FontStyle.italic,
            ),
          ),
        SizedBox(height: 8 * scaleFactor),
        // ClipOval(),
        // SizedBox(width: 4 * scaleFactor),
        Text(
          personalInfo.email.isNotEmpty ? personalInfo.email : '',

          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
        // SizedBox(width: 10 * scaleFactor),
        // SizedBox(width: 4 * scaleFactor),
        Text(
          personalInfo.phone.isNotEmpty ? personalInfo.phone : '',

          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
        SizedBox(width: 4 * scaleFactor),
        Text(
          personalInfo.location.isNotEmpty ? personalInfo.location : '',

          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
        SizedBox(width: 10 * scaleFactor),
        Text(
          personalInfo.website.isNotEmpty ? personalInfo.website : '',

          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
        SizedBox(width: 4 * scaleFactor),
        Text(
          personalInfo.linkedIn.isNotEmpty ? personalInfo.linkedIn : '',

          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewSectioncTitle(String title, double scaleFactor) {
    return Text(
      title,
      style: TextStyle(fontSize: 20 * scaleFactor, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildPreviewcSummary(PersonalInfo personalInfo, double scaleFactor) {
    return Text(
      personalInfo.professionalSummary.isNotEmpty
          ? personalInfo.professionalSummary
          : "",
      style: TextStyle(fontSize: 12 * scaleFactor),
    );
  }

  Widget _buildPreviewEducationcItem(Education edu, double scaleFactor) {
    return _buildPreviewEducEntryUI(
      school: edu.degree,
      location: edu.school,
      date: edu.graduationDate,
      detail: edu.fieldOfStudy, // Fixed: Use empty string if null
      scaleFactor: scaleFactor,
    );
  }

  Widget _buildPreviewExperiencecItem(
    Experience experience,
    double scaleFactor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '${experience.location},',
          style: TextStyle(
            color: Colors.black,
            fontSize: 8 * scaleFactor,
            // fontWeight: FontWeight.bold,
            fontFamily: 'OpenSans',
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 0 * scaleFactor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${experience.jobTitle},',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'OpenSans',
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  '${experience.startDate}${experience.endDate.isNotEmpty ? '-${experience.endDate}' : ''}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 8 * scaleFactor,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                experience.company,
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8 * scaleFactor,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'OpenSans',
                ),
              ),
            ),
          ],
        ),
        if (experience.description.isNotEmpty) ...[
          SizedBox(height: 1 * scaleFactor),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: experience.description
                .split('\n')
                .map(
                  (point) => point.trim().isNotEmpty
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8 * scaleFactor,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Roboto',
                              ),
                            ),
                            Expanded(
                              child: Text(
                                point,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8 * scaleFactor,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: 'Roboto',
                                ),
                              ),
                            ),
                          ],
                        )
                      : SizedBox(),
                )
                .toList(),
          ),
        ],
        SizedBox(height: 8 * scaleFactor),
      ],
    );
  }

  List<Widget> _buildPreviewcSkills(List<String> skills, double scaleFactor) {
    // Use default skills if none provided
    final defaultSkills = [""];

    final skillsToUse = skills.isNotEmpty ? skills : defaultSkills;

    return skillsToUse
        .map(
          (skill) => _buildPreviewEducEntryUI(
            school: skill.contains('-') ? skill.split('-')[0].trim() : skill,
            location: "",
            date: "",
            detail: skill.contains('-') ? skill.split('-')[1].trim() : "",
            scaleFactor: scaleFactor,
          ),
        )
        .toList();
  }

  List<Widget> _buildPreviewDetailedcSkills(
    List<String> skills,
    double scaleFactor,
  ) {
    final defaultSkills = [""];

    final skillsToUse = skills.isNotEmpty ? skills : defaultSkills;

    return skillsToUse
        .map(
          (skill) => _buildPreviewJobcEntryUI(
            title: skill.contains('-') ? skill.split('-')[0].trim() : skill,
            location: "",
            date: "",
            description: skill.contains('-') ? skill.split('-')[1].trim() : "",
            scaleFactor: scaleFactor,
          ),
        )
        .toList();
  }

  Widget _buildPreviewProjectcItem(Project project, double scaleFactor) {
    return _buildPreviewJobcEntryUI(
      title: project.name,
      location: "",
      date: project.technologies.join(", "),
      description: project.description,
      scaleFactor: scaleFactor,
    );
  }

  Widget _buildPreviewProjectcSubtitle(String subtitle, double scaleFactor) {
    return Text(
      subtitle,
      style: TextStyle(fontSize: 14 * scaleFactor, color: Colors.grey),
    );
  }

  List<Widget> _buildPreviewWebcProjects(double scaleFactor) {
    final webProjects = [
      {'title': '', 'date': '', 'description': ''},
      {'title': '', 'date': '', 'description': ''},
    ];

    return webProjects
        .map(
          (project) => _buildPreviewJobcEntryUI(
            title: project['title']!,
            location: "",
            date: project['date']!,
            description: project['description']!,
            scaleFactor: scaleFactor,
          ),
        )
        .toList();
  }

  List<Widget> _buildDefaultExperiences(double scaleFactor) {
    return [
      _buildPreviewJobcEntryUI(
        title: "",
        location: "",
        date: "",
        description: "",
        scaleFactor: scaleFactor,
      ),
      _buildPreviewJobcEntryUI(
        title: "",
        location: "",
        date: "",
        description: "",
        scaleFactor: scaleFactor,
      ),
    ];
  }

  List<Widget> _buildDefaultProjects(double scaleFactor) {
    return [
      _buildPreviewJobcEntryUI(
        title: "",
        location: "",
        date: "",
        description: "",
        scaleFactor: scaleFactor,
      ),
      _buildPreviewJobcEntryUI(
        title: "",
        location: "",
        date: "",
        description: "",
        scaleFactor: scaleFactor,
      ),
    ];
  }

  Widget _buildPreviewEducEntryUI({
    required String school,

    required String location,
    required String date,
    required String detail,
    required double scaleFactor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                school,
                style: TextStyle(
                  fontSize: 12 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(date, style: TextStyle(fontSize: 10 * scaleFactor)),
          ],
        ),
        if (location.isNotEmpty) ...[
          Text(
            location,
            style: TextStyle(
              fontSize: 10 * scaleFactor,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        if (detail.isNotEmpty) ...[
          Text(detail, style: TextStyle(fontSize: 10 * scaleFactor)),
        ],
        SizedBox(height: 8 * scaleFactor),
      ],
    );
  }

  Widget _buildPreviewJobcEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
    required double scaleFactor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 12 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(date, style: TextStyle(fontSize: 10 * scaleFactor)),
          ],
        ),
        if (location.isNotEmpty) ...[
          Text(
            location,
            style: TextStyle(
              fontSize: 10 * scaleFactor,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
        SizedBox(height: 4 * scaleFactor),
        Text(description, style: TextStyle(fontSize: 10 * scaleFactor)),
        SizedBox(height: 16 * scaleFactor),
      ],
    );
  }

  ///////////////////////////////////////////////////////////////////////////
  Widget _buildMinimalistDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    final s = MediaQuery.of(context).size;

    // Use dynamic data from parameters
    final String nameLine1 = personalInfo.fullName.isNotEmpty
        ? personalInfo.fullName
        : '';
    final String phone = personalInfo.phone.isNotEmpty
        ? personalInfo.phone
        : "";
    final String email = personalInfo.email.isNotEmpty
        ? personalInfo.email
        : "";
    final String linkedIn = personalInfo.linkedIn.isNotEmpty
        ? personalInfo.linkedIn
        : "";

    final String title = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : '';

    final String summary = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : "";

    // Use skills from parameter
    final List<String> coreQualifications = skills.isNotEmpty ? skills : [""];

    final List<String> languages1 = [''];

    // Use education from parameter
    final List<Map<String, dynamic>> educationData = education.isNotEmpty
        ? education
              .map(
                (edu) => {
                  'degree': edu.degree,
                  'institution': edu.school,
                  'period': edu.graduationDate,
                  'details': edu.description,
                },
              )
              .toList()
        : [
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
          ];

    // Use experiences from parameter
    final List<Map<String, dynamic>> experienceData = experiences.isNotEmpty
        ? experiences
              .map(
                (exp) => {
                  'role': exp.jobTitle,
                  'company': exp.company,
                  'period':
                      '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                  'bullets': exp.description,
                },
              )
              .toList()
        : [
            {'role': '', 'company': '', 'period': '', 'bullets': ''},
            {'role': '', 'company': '', 'period': '', 'bullets': ''},
          ];

    // Use projects from parameter
    final List<Map<String, dynamic>> projectsData = projects.isNotEmpty
        ? projects
              .map(
                (proj) => {
                  'title': proj.name,
                  'type': '',
                  'description': proj.description,
                },
              )
              .toList()
        : [
            {'title': '', 'type': '', 'description': ''},
            {'title': '', 'type': '', 'description': ''},
          ];

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: s.width * 0.99,
                    constraints: BoxConstraints(maxWidth: 1200),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Panel (Black & Gray)
                        SizedBox(
                          width: 140 * scaleFactor,
                          child: Stack(
                            alignment: Alignment.topCenter,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    height: 90 * scaleFactor,
                                    color: Color(0xff3F3F3F),
                                  ),
                                  Container(
                                    height: 1740 * scaleFactor,
                                    color: Color(0xff9C8B85),
                                  ),
                                ],
                              ),
                              Positioned(
                                top: 20 * scaleFactor,
                                child: Container(
                                  height: 80 * scaleFactor,
                                  width: 80 * scaleFactor,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/rs.png"),
                                      fit: BoxFit.cover,
                                    ),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2 * scaleFactor,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      6 * scaleFactor,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 120 * scaleFactor,
                                left: 10 * scaleFactor,
                                right: 10 * scaleFactor,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Contact Info
                                    Text(
                                      "CONTACT",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14 * scaleFactor,
                                        fontFamily: "Poppins",
                                      ),
                                    ),
                                    SizedBox(height: 8 * scaleFactor),
                                    Text(
                                      email,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9 * scaleFactor,
                                      ),
                                    ),
                                    SizedBox(height: 3 * scaleFactor),
                                    Text(
                                      phone,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9 * scaleFactor,
                                      ),
                                    ),
                                    SizedBox(height: 3 * scaleFactor),
                                    Text(
                                      linkedIn,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9 * scaleFactor,
                                      ),
                                    ),
                                    SizedBox(height: 15 * scaleFactor),
                                    Divider(
                                      color: Colors.white,
                                      thickness: 1 * scaleFactor,
                                    ),

                                    // Summary
                                    Text(
                                      "SUMMARY",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14 * scaleFactor,
                                        fontFamily: "Poppins",
                                      ),
                                    ),
                                    SizedBox(height: 8 * scaleFactor),
                                    Text(
                                      summary,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9 * scaleFactor,
                                        height: 1.3,
                                      ),
                                    ),
                                    SizedBox(height: 15 * scaleFactor),
                                    Divider(
                                      color: Colors.white,
                                      thickness: 1 * scaleFactor,
                                    ),

                                    // Qualifications
                                    Text(
                                      "QUALIFICATIONS",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14 * scaleFactor,
                                        fontFamily: "Poppins",
                                      ),
                                    ),
                                    SizedBox(height: 8 * scaleFactor),
                                    ...coreQualifications.map(
                                      (q) => Padding(
                                        padding: EdgeInsets.only(
                                          bottom: 3 * scaleFactor,
                                        ),
                                        child: Text(
                                          "• $q",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 9 * scaleFactor,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 15 * scaleFactor),
                                    Divider(
                                      color: Colors.white,
                                      thickness: 1 * scaleFactor,
                                    ),

                                    // Languages
                                    Text(
                                      "LANGUAGES",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14 * scaleFactor,
                                        fontFamily: "Poppins",
                                      ),
                                    ),
                                    SizedBox(height: 8 * scaleFactor),
                                    ...languages1.map(
                                      (l) => Padding(
                                        padding: EdgeInsets.only(
                                          bottom: 3 * scaleFactor,
                                        ),
                                        child: Text(
                                          "• $l",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 9 * scaleFactor,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 15 * scaleFactor),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Right Panel (White Content)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(16 * scaleFactor),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Name and Title
                                Text(
                                  nameLine1,
                                  style: TextStyle(
                                    color: Color(0xff9C8B85),
                                    fontSize: 24 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Poppins",
                                  ),
                                ),
                                SizedBox(height: 4 * scaleFactor),
                                Container(
                                  height: 1.5 * scaleFactor,
                                  color: Color(0xff9C8B85),
                                ),
                                SizedBox(height: 6 * scaleFactor),
                                Text(
                                  title,
                                  style: TextStyle(
                                    fontSize: 10 * scaleFactor,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                                SizedBox(height: 20 * scaleFactor),

                                // Education Section
                                Text(
                                  "EDUCATION",
                                  style: TextStyle(
                                    fontSize: 16 * scaleFactor,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Poppins",
                                  ),
                                ),
                                Divider(
                                  thickness: 1.5 * scaleFactor,
                                  color: Color(0xff9C8B85),
                                ),
                                SizedBox(height: 12 * scaleFactor),
                                ...educationData.map(
                                  (edu) => _buildSimpleEduhEntryUI(
                                    school: edu['degree']!,
                                    location: edu['institution']!,
                                    date: edu['period']!,
                                    detail: edu['details']!,
                                    scaleFactor: scaleFactor,
                                  ),
                                ),
                                SizedBox(height: 20 * scaleFactor),

                                // Experience Section
                                if (experienceData.isNotEmpty) ...[
                                  Text(
                                    "EXPERIENCE",
                                    style: TextStyle(
                                      fontSize: 16 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins",
                                    ),
                                  ),
                                  Divider(
                                    thickness: 1.5 * scaleFactor,
                                    color: Color(0xff9C8B85),
                                  ),
                                  SizedBox(height: 12 * scaleFactor),
                                  ...experienceData.map(
                                    (exp) => _buildSimpleJobhEntryUI(
                                      title: exp['role']!,
                                      location: exp['company']!,
                                      date: exp['period']!,
                                      description: exp['bullets']!,
                                      scaleFactor: scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 20 * scaleFactor),
                                ],

                                // Projects Section
                                if (projectsData.isNotEmpty) ...[
                                  Text(
                                    "PROJECTS",
                                    style: TextStyle(
                                      fontSize: 16 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins",
                                    ),
                                  ),
                                  Divider(
                                    thickness: 1.5 * scaleFactor,
                                    color: Color(0xff9C8B85),
                                  ),
                                  SizedBox(height: 12 * scaleFactor),
                                  ...projectsData.map(
                                    (p) => _buildSimpleProjecthEntryUI(
                                      title: p['title']!,
                                      type: p['type']!,
                                      description: p['description']!,
                                      scaleFactor: scaleFactor,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16 * scaleFactor),

                  // Template Info Card
                  _buildSimpleTemplateInfohCard(scaleFactor),

                  SizedBox(height: 16 * scaleFactor),

                  // Customize Button
                  _buildSimpleCustomizehButton(4, scaleFactor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods for Simple Design
  Widget _buildSimpleEduhEntryUI({
    required String school,
    required String location,
    required String date,
    required String detail,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  school,
                  style: TextStyle(
                    fontSize: 11 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(fontSize: 9 * scaleFactor, color: Colors.grey),
              ),
            ],
          ),
          SizedBox(height: 2 * scaleFactor),
          Text(
            location,
            style: TextStyle(
              fontSize: 10 * scaleFactor,
              color: Colors.grey.shade700,
            ),
          ),
          SizedBox(height: 2 * scaleFactor),
          Text(detail, style: TextStyle(fontSize: 10 * scaleFactor)),
          SizedBox(height: 6 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildSimpleJobhEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 11 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(fontSize: 9 * scaleFactor, color: Colors.grey),
              ),
            ],
          ),
          SizedBox(height: 2 * scaleFactor),
          if (location.isNotEmpty)
            Text(
              location,
              style: TextStyle(
                fontSize: 10 * scaleFactor,
                color: Colors.grey.shade700,
              ),
            ),
          SizedBox(height: 3 * scaleFactor),
          Text(description, style: TextStyle(fontSize: 10 * scaleFactor)),
          SizedBox(height: 6 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildSimpleProjecthEntryUI({
    required String title,
    required String type,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 11 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                type,
                style: TextStyle(
                  fontSize: 9 * scaleFactor,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          SizedBox(height: 3 * scaleFactor),
          Text(description, style: TextStyle(fontSize: 10 * scaleFactor)),
          SizedBox(height: 6 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // Template Info Card for Simple Design
  Widget _buildSimpleTemplateInfohCard(double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(10 * scaleFactor),
        border: Border.all(color: AppColors.mediumGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 14 * scaleFactor,
                  vertical: 6 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: _getSimpleTemplatehColor(4).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(18 * scaleFactor),
                  border: Border.all(
                    color: _getSimpleTemplatehColor(4).withOpacity(0.3),
                    width: 1 * scaleFactor,
                  ),
                ),
                child: Text(
                  'Simple',
                  style: TextStyle(
                    color: _getSimpleTemplatehColor(4),
                    fontSize: 10 * scaleFactor,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10 * scaleFactor,
                  vertical: 5 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(18 * scaleFactor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.primaryPurple,
                      size: 14 * scaleFactor,
                    ),
                    SizedBox(width: 5 * scaleFactor),
                    Text(
                      'Selected',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                        fontSize: 11 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12 * scaleFactor),
          Text(
            'Simple Format',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16 * scaleFactor,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          SizedBox(height: 8 * scaleFactor),
          Text(
            'Simple resume layout for conservative industries, which is a minimalistic upgrade from the traditional resumes',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13 * scaleFactor,
              fontFamily: 'Poppins',
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // Customize Button for Simple Design
  Widget _buildSimpleCustomizehButton(int templateId, double scaleFactor) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primaryPurple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12 * scaleFactor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Customize functionality
            _onSimpleTemplatehSelected(templateId);
          },
          borderRadius: BorderRadius.circular(12 * scaleFactor),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: 16 * scaleFactor,
              horizontal: 24 * scaleFactor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.edit_outlined,
                  color: AppColors.primaryPurple,
                  size: 20 * scaleFactor,
                ),
                SizedBox(width: 10 * scaleFactor),
                Text(
                  'Customize This Template',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontSize: 16 * scaleFactor,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Get Template Color for Simple Design
  Color _getSimpleTemplatehColor(int templateId) {
    switch (templateId) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.purple;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  // Template Selection Handler for Simple Design
  void _onSimpleTemplatehSelected(int index) {
    // Handle template selection logic here
    // You need to implement this method based on your app's state management
  }

  //////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildTechnicalDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    final s = MediaQuery.of(context).size;

    // Use dynamic data from parameters
    final String nameLine1 = personalInfo.fullName.isNotEmpty
        ? personalInfo.fullName.toUpperCase()
        : '';
    final String phone = personalInfo.phone.isNotEmpty
        ? personalInfo.phone
        : "";
    final String email = personalInfo.email.isNotEmpty
        ? personalInfo.email
        : "";
    final String linkedIn = personalInfo.linkedIn.isNotEmpty
        ? personalInfo.linkedIn
        : "";

    final String title = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : '';

    final String summary = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : '';
    // Use education from parameter
    final List<Map<String, dynamic>> educationData = education.isNotEmpty
        ? education
              .map(
                (edu) => {
                  'degree': edu.degree,
                  'institution': edu.school,
                  'period': edu.graduationDate,
                  'details': edu.description,
                },
              )
              .toList()
        : [
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
          ];

    // Use experiences from parameter
    final List<Map<String, dynamic>> experienceData = experiences.isNotEmpty
        ? experiences
              .map(
                (exp) => {
                  'title': exp.jobTitle,
                  'company': exp.company,
                  'period':
                      '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                  'description': exp.description,
                },
              )
              .toList()
        : [
            {'title': '', 'company': '', 'period': '', 'description': ''},
            {'title': '', 'company': '', 'period': '', 'description': ''},
          ];

    // Organize skills into categories
    final List<Map<String, dynamic>> skillsData = [
      {
        'category': '',
        'items': skills.isNotEmpty
            ? skills
                  .where(
                    (skill) =>
                        skill.toLowerCase().contains('') ||
                        skill.toLowerCase().contains('') ||
                        skill.toLowerCase().contains(''),
                  )
                  .take(3)
                  .toList()
            : [''],
      },
      {
        'category': '',
        'items': skills.isNotEmpty
            ? skills
                  .where(
                    (skill) =>
                        skill.toLowerCase().contains('') ||
                        skill.toLowerCase().contains('') ||
                        skill.toLowerCase().contains(''),
                  )
                  .take(5)
                  .toList()
            : [''],
      },
      {
        'category': '',
        'items': skills.isNotEmpty
            ? skills
                  .where((skill) => skill.toLowerCase().contains(''))
                  .take(5)
                  .toList()
            : [''],
      },
    ];

    // Use projects from parameter
    final List<Map<String, dynamic>> projectsData = projects.isNotEmpty
        ? projects
              .map(
                (proj) => {
                  'title': proj.name,
                  'type': '',
                  'description': proj.description,
                },
              )
              .toList()
        : [
            {'title': '', 'type': '', 'description': ''},
            {'title': '', 'type': '', 'description': ''},
          ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.0 * scaleFactor),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: s.width * 0.95,
                    constraints: BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Header
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 100 * scaleFactor,
                              height: 100 * scaleFactor,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(
                                  8 * scaleFactor,
                                ),
                                image: DecorationImage(
                                  image: AssetImage("assets/images/rs.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 20 * scaleFactor),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    nameLine1,
                                    style: TextStyle(
                                      fontSize: 24 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins",
                                    ),
                                  ),
                                  SizedBox(height: 8 * scaleFactor),
                                  Text(
                                    title,
                                    style: TextStyle(
                                      fontSize: 14 * scaleFactor,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                  SizedBox(height: 12 * scaleFactor),
                                  Text(
                                    phone,
                                    style: TextStyle(
                                      fontSize: 10 * scaleFactor,
                                    ),
                                  ),
                                  Text(
                                    email,
                                    style: TextStyle(
                                      fontSize: 10 * scaleFactor,
                                    ),
                                  ),
                                  Text(
                                    linkedIn,
                                    style: TextStyle(
                                      fontSize: 10 * scaleFactor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30 * scaleFactor),

                        /// Professional Summary
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Heading on left
                            SizedBox(
                              width: 120 * scaleFactor,
                              child: _buildModernSectionHeader(
                                "PROFESSIONAL SUMMARY",
                                scaleFactor,
                              ),
                            ),
                            SizedBox(width: 20 * scaleFactor),

                            /// Content on right
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8 * scaleFactor),
                                  Text(
                                    summary,
                                    style: TextStyle(
                                      fontSize: 10 * scaleFactor,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 25 * scaleFactor),

                        /// Education
                        if (educationData.isNotEmpty) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Heading on left
                              SizedBox(
                                width: 120 * scaleFactor,
                                child: _buildModernSectionHeader(
                                  "EDUCATION",
                                  scaleFactor,
                                ),
                              ),
                              SizedBox(width: 20 * scaleFactor),

                              /// Content on right
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 8 * scaleFactor),
                                    ...educationData.map(
                                      (edu) => _buildModernEduEntryUI(
                                        school: edu['degree']!,
                                        location: edu['institution']!,
                                        date: edu['period']!,
                                        detail: edu['details']!,
                                        scaleFactor: scaleFactor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15 * scaleFactor),
                        ],

                        /// Experience
                        if (experienceData.isNotEmpty) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Heading on left
                              SizedBox(
                                width: 120 * scaleFactor,
                                child: _buildModernSectionHeader(
                                  "EXPERIENCE",
                                  scaleFactor,
                                ),
                              ),
                              SizedBox(width: 20 * scaleFactor),

                              /// Content on right
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 8 * scaleFactor),
                                    ...experienceData.map(
                                      (exp) => _buildModernJobEntryUI(
                                        title: exp['title']!,
                                        location: exp['company']!,
                                        date: exp['period']!,
                                        description: exp['description']!,
                                        scaleFactor: scaleFactor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15 * scaleFactor),
                        ],

                        /// Skills
                        if (skillsData.isNotEmpty) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Heading on left
                              SizedBox(
                                width: 120 * scaleFactor,
                                child: _buildModernSectionHeader(
                                  "SKILLS",
                                  scaleFactor,
                                ),
                              ),
                              SizedBox(width: 20 * scaleFactor),

                              /// Content on right
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 8 * scaleFactor),
                                    ...skillsData.map(
                                      (skill) => _buildModernSkillsEntryUI(
                                        category: skill['category']!,
                                        items: skill['items']!,
                                        scaleFactor: scaleFactor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15 * scaleFactor),
                        ],

                        /// Projects
                        if (projectsData.isNotEmpty) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Heading on left
                              SizedBox(
                                width: 120 * scaleFactor,
                                child: _buildModernSectionHeader(
                                  "PROJECTS",
                                  scaleFactor,
                                ),
                              ),
                              SizedBox(width: 20 * scaleFactor),

                              /// Content on right
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 8 * scaleFactor),
                                    ...projectsData.map(
                                      (p) => _buildModernProjectEntryUI(
                                        title: p['title']!,
                                        type: p['type']!,
                                        description: p['description']!,
                                        scaleFactor: scaleFactor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),

                  SizedBox(height: 10 * scaleFactor),

                  /// Template Info Card
                  _buildModernTemplateInfoCard(scaleFactor),

                  SizedBox(height: 20 * scaleFactor),

                  /// Customize Button
                  _buildModernCustomizeButton(8, scaleFactor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods for Modern Design
  Widget _buildModernSectionHeader(String title, double scaleFactor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 1 * scaleFactor,
          width: double.infinity,
          color: Color(0xffA2383F),
        ),
        SizedBox(height: 8 * scaleFactor),
        Text(
          title,
          style: TextStyle(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.bold,
            fontFamily: "Poppins",
            color: Color(0xffA2383F),
          ),
        ),
      ],
    );
  }

  Widget _buildModernEduEntryUI({
    required String school,
    required String location,
    required String date,
    required String detail,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  school,
                  style: TextStyle(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 10 * scaleFactor,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 4 * scaleFactor),
          Text(
            location,
            style: TextStyle(
              fontSize: 10 * scaleFactor,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4 * scaleFactor),
          Text(detail, style: TextStyle(fontSize: 10 * scaleFactor)),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildModernJobEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 10 * scaleFactor,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 4 * scaleFactor),
          Text(
            location,
            style: TextStyle(
              fontSize: 10 * scaleFactor,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8 * scaleFactor),
          Text(
            description,
            style: TextStyle(fontSize: 10 * scaleFactor, height: 1.4),
          ),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildModernSkillsEntryUI({
    required String category,
    required List<String> items,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: TextStyle(
              fontSize: 14 * scaleFactor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6 * scaleFactor),
          Wrap(
            spacing: 8 * scaleFactor,
            runSpacing: 4 * scaleFactor,
            children: items
                .map(
                  (item) => Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12 * scaleFactor,
                      vertical: 6 * scaleFactor,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xffA2383F).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16 * scaleFactor),
                      border: Border.all(
                        color: Color(0xffA2383F).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      item,
                      style: TextStyle(
                        fontSize: 11 * scaleFactor,
                        color: Color(0xffA2383F),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildModernProjectEntryUI({
    required String title,
    required String type,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                type,
                style: TextStyle(
                  fontSize: 11 * scaleFactor,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          SizedBox(height: 6 * scaleFactor),
          Text(
            description,
            style: TextStyle(fontSize: 10 * scaleFactor, height: 1.4),
          ),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // Template Info Card for Modern Design
  Widget _buildModernTemplateInfoCard(double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20 * scaleFactor),
      decoration: BoxDecoration(
        color: Color(0xfff5f5f5),
        borderRadius: BorderRadius.circular(12 * scaleFactor),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 16 * scaleFactor,
                  vertical: 8 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: _getModernTemplateColor(8).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20 * scaleFactor),
                  border: Border.all(
                    color: _getModernTemplateColor(8).withOpacity(0.3),
                    width: 1 * scaleFactor,
                  ),
                ),
                child: Text(
                  'Modern',
                  style: TextStyle(
                    color: _getModernTemplateColor(8),
                    fontSize: 13 * scaleFactor,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12 * scaleFactor,
                  vertical: 6 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20 * scaleFactor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.primaryPurple,
                      size: 16 * scaleFactor,
                    ),
                    SizedBox(width: 6 * scaleFactor),
                    Text(
                      'Selected',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                        fontSize: 10 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16 * scaleFactor),
          Text(
            'Modern Professional',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20 * scaleFactor,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          SizedBox(height: 12 * scaleFactor),
          Text(
            'Professional resume layout with modern design, perfect for tech industry and creative roles',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15 * scaleFactor,
              fontFamily: 'Poppins',
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Customize Button for Modern Design
  Widget _buildModernCustomizeButton(int templateId, double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12 * scaleFactor),
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(8 * scaleFactor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Customize functionality
            _onModernTemplateSelected(templateId);
          },
          borderRadius: BorderRadius.circular(8 * scaleFactor),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 12 * scaleFactor),
            child: Center(
              child: Text(
                'Customize This Template',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Get Template Color for Modern Design
  Color _getModernTemplateColor(int templateId) {
    switch (templateId) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      case 5:
        return Colors.red;
      case 6:
        return Colors.teal;
      case 7:
        return Colors.indigo;
      case 8:
        return Color(0xffA2383F); // Red theme for template 8
      default:
        return Colors.grey;
    }
  }

  // Template Selection Handler for Modern Design
  void _onModernTemplateSelected(int index) {
    // Handle template selection logic here
    // You need to implement this method based on your app's state management
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildAcademicDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    final s = MediaQuery.of(context).size;

    // Use dynamic data from parameters
    final String nameLine1 = personalInfo.fullName.isNotEmpty
        ? personalInfo.fullName
        : '';
    final String phone = personalInfo.phone.isNotEmpty
        ? personalInfo.phone
        : "";
    final String email = personalInfo.email.isNotEmpty
        ? personalInfo.email
        : "";
    final String linkedIn = personalInfo.linkedIn.isNotEmpty
        ? personalInfo.linkedIn
        : "";

    final String title = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : '';

    final String summary = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : "";

    // Use skills from parameter
    final List<String> skillsData = skills.isNotEmpty ? skills : [''];

    // Use education from parameter
    final List<Map<String, dynamic>> educationData = education.isNotEmpty
        ? education
              .map(
                (edu) => {
                  'degree': edu.degree,
                  'institution': edu.school,
                  'period': edu.graduationDate,
                  'details': edu.description,
                },
              )
              .toList()
        : [
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
            {'degree': '', 'institution': '', 'period': '', 'details': ''},
          ];

    // Use experiences from parameter
    final List<Map<String, dynamic>> experienceData = experiences.isNotEmpty
        ? experiences
              .map(
                (exp) => {
                  'title': exp.jobTitle,
                  'company': exp.company,
                  'period':
                      '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                  'description': exp.description,
                },
              )
              .toList()
        : [
            {'title': '', 'company': '', 'period': '', 'description': ''},
            {'title': '', 'company': '', 'period': '', 'description': ''},
          ];

    // Use projects from parameter
    final List<Map<String, dynamic>> projectsData = projects.isNotEmpty
        ? projects
              .map(
                (proj) => {
                  'title': proj.name,
                  'type': '',
                  'description': proj.description,
                },
              )
              .toList()
        : [
            {'title': '', 'type': '', 'description': ''},
            {'title': '', 'type': '', 'description': ''},
          ];

    final List<String> languages1 = [''];

    return SingleChildScrollView(
      padding: EdgeInsets.all(0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: s.width * 0.99,
                    constraints: BoxConstraints(maxWidth: 900),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Main Content (Left Side)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(10 * scaleFactor),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header with Image
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 80 * scaleFactor,
                                      height: 80 * scaleFactor,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.black,
                                          width: scaleFactor,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          40 * scaleFactor,
                                        ),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/images/rs.png",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 15 * scaleFactor),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            nameLine1,
                                            style: TextStyle(
                                              fontSize: 20 * scaleFactor,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "Poppins",
                                            ),
                                          ),
                                          SizedBox(height: 6 * scaleFactor),
                                          Text(
                                            title,
                                            style: TextStyle(
                                              fontSize: 10 * scaleFactor,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                          SizedBox(height: 8 * scaleFactor),
                                          Text(
                                            phone,
                                            style: TextStyle(
                                              fontSize: 10 * scaleFactor,
                                            ),
                                          ),
                                          Text(
                                            email,
                                            style: TextStyle(
                                              fontSize: 10 * scaleFactor,
                                            ),
                                          ),
                                          Text(
                                            linkedIn,
                                            style: TextStyle(
                                              fontSize: 10 * scaleFactor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 15 * scaleFactor),

                                // Professional Summary
                                Text(
                                  summary,
                                  style: TextStyle(
                                    fontSize: 11 * scaleFactor,
                                    height: 1.4,
                                  ),
                                ),
                                SizedBox(height: 15 * scaleFactor),
                                Container(
                                  height: 1.5 * scaleFactor,
                                  color: Color(0xff0D2742),
                                ),
                                SizedBox(height: 12 * scaleFactor),

                                // Skills
                                Text(
                                  'SKILLS',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16 * scaleFactor,
                                    color: Color(0xff0D2742),
                                  ),
                                ),
                                SizedBox(height: 8 * scaleFactor),
                                Wrap(
                                  spacing: 6 * scaleFactor,
                                  runSpacing: 4 * scaleFactor,
                                  children: skillsData
                                      .map(
                                        (skill) => Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10 * scaleFactor,
                                            vertical: 5 * scaleFactor,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Color(
                                              0xff0D2742,
                                            ).withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(
                                              12 * scaleFactor,
                                            ),
                                            border: Border.all(
                                              color: Color(
                                                0xff0D2742,
                                              ).withOpacity(0.3),
                                            ),
                                          ),
                                          child: Text(
                                            skill,
                                            style: TextStyle(
                                              fontSize: 9 * scaleFactor,
                                              color: Color(0xff0D2742),
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                                SizedBox(height: 15 * scaleFactor),
                                Container(
                                  height: 1.5 * scaleFactor,
                                  color: Color(0xff0D2742),
                                ),
                                SizedBox(height: 12 * scaleFactor),

                                // Education
                                if (educationData.isNotEmpty) ...[
                                  Text(
                                    "EDUCATION",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16 * scaleFactor,
                                      color: Color(0xff0D2742),
                                    ),
                                  ),
                                  SizedBox(height: 8 * scaleFactor),
                                  ...educationData.map(
                                    (edu) => _buildProfessionalEduEntryUI(
                                      school: edu['degree']!,
                                      location: edu['institution']!,
                                      date: edu['period']!,
                                      detail: edu['details']!,
                                      scaleFactor: scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 15 * scaleFactor),
                                  Container(
                                    height: 1.5 * scaleFactor,
                                    color: Color(0xff0D2742),
                                  ),
                                  SizedBox(height: 12 * scaleFactor),
                                ],

                                // Experience
                                if (experienceData.isNotEmpty) ...[
                                  Text(
                                    "EXPERIENCE",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16 * scaleFactor,
                                      color: Color(0xff0D2742),
                                    ),
                                  ),
                                  SizedBox(height: 8 * scaleFactor),
                                  ...experienceData.map(
                                    (exp) => _buildProfessionalJobEntryUI(
                                      title: exp['title']!,
                                      location: exp['company']!,
                                      date: exp['period']!,
                                      description: exp['description']!,
                                      scaleFactor: scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 15 * scaleFactor),
                                  Container(
                                    height: 1.5 * scaleFactor,
                                    color: Color(0xff0D2742),
                                  ),
                                  SizedBox(height: 12 * scaleFactor),
                                ],

                                // Projects
                                if (projectsData.isNotEmpty) ...[
                                  Text(
                                    "PROJECTS",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16 * scaleFactor,
                                      color: Color(0xff0D2742),
                                    ),
                                  ),
                                  SizedBox(height: 8 * scaleFactor),
                                  ...projectsData.map(
                                    (p) => _buildProfessionalProjectEntryUI(
                                      title: p['title']!,
                                      type: p['type']!,
                                      description: p['description']!,
                                      scaleFactor: scaleFactor,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),

                        // Sidebar (Right Side)
                        SizedBox(
                          width: 124 * scaleFactor,
                          height: 1530 * scaleFactor,
                          child: Padding(
                            padding: EdgeInsets.all(10 * scaleFactor),
                            child: Container(
                              padding: EdgeInsets.all(15 * scaleFactor),
                              color: Color(0xff0D2742),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Contact Info
                                  Text(
                                    "CONTACT INFO",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 8 * scaleFactor),
                                  Text(
                                    email,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 3 * scaleFactor),
                                  Text(
                                    phone,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 3 * scaleFactor),
                                  Text(
                                    linkedIn,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 15 * scaleFactor),
                                  Divider(
                                    color: Colors.white,
                                    thickness: 1 * scaleFactor,
                                  ),

                                  // Education (Brief)
                                  if (educationData.isNotEmpty) ...[
                                    Text(
                                      "EDUCATION",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10 * scaleFactor,
                                      ),
                                    ),
                                    SizedBox(height: 6 * scaleFactor),
                                    ...educationData.map(
                                      (edu) => Padding(
                                        padding: EdgeInsets.only(
                                          bottom: 6 * scaleFactor,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              edu['degree']!,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 9 * scaleFactor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              '${edu['institution']!} • ${edu['period']!}',
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(
                                                  0.8,
                                                ),
                                                fontSize: 8 * scaleFactor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 15 * scaleFactor),
                                    Divider(
                                      color: Colors.white,
                                      thickness: 1 * scaleFactor,
                                    ),
                                  ],

                                  // Certifications
                                  if (certifications.isNotEmpty) ...[
                                    Text(
                                      "CERTIFICATION",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10 * scaleFactor,
                                      ),
                                    ),
                                    SizedBox(height: 6 * scaleFactor),
                                    ...certifications
                                        .take(2)
                                        .map(
                                          (cert) => Text(
                                            cert.name,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 9 * scaleFactor,
                                            ),
                                          ),
                                        ),
                                    SizedBox(height: 15 * scaleFactor),
                                    Divider(
                                      color: Colors.white,
                                      thickness: 1 * scaleFactor,
                                    ),
                                  ],

                                  // Awards (Placeholder)
                                  Text(
                                    "",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 6 * scaleFactor),
                                  Text(
                                    "",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9 * scaleFactor,
                                    ),
                                  ),
                                  Text(
                                    "",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 15 * scaleFactor),
                                  Divider(
                                    color: Colors.white,
                                    thickness: 1 * scaleFactor,
                                  ),

                                  // Languages
                                  Text(
                                    "LANGUAGES",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10 * scaleFactor,
                                    ),
                                  ),
                                  SizedBox(height: 6 * scaleFactor),
                                  ...languages1.map(
                                    (language) => Text(
                                      "• $language",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9 * scaleFactor,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 15 * scaleFactor),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20 * scaleFactor),

                  // Template Info Card
                  _buildProfessionalTemplateInfoCard(scaleFactor),

                  SizedBox(height: 15 * scaleFactor),

                  // Customize Button
                  _buildProfessionalCustomizeButton(9, scaleFactor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods for Professional Design
  Widget _buildProfessionalEduEntryUI({
    required String school,
    required String location,
    required String date,
    required String detail,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  school,
                  style: TextStyle(
                    fontSize: 10 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 10 * scaleFactor,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 3 * scaleFactor),
          Text(
            location,
            style: TextStyle(
              fontSize: 11 * scaleFactor,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 3 * scaleFactor),
          Text(detail, style: TextStyle(fontSize: 11 * scaleFactor)),
          SizedBox(height: 8 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildProfessionalJobEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 10 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 10 * scaleFactor,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 3 * scaleFactor),
          Text(
            location,
            style: TextStyle(
              fontSize: 11 * scaleFactor,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6 * scaleFactor),
          Text(
            description,
            style: TextStyle(fontSize: 11 * scaleFactor, height: 1.3),
          ),
          SizedBox(height: 8 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildProfessionalProjectEntryUI({
    required String title,
    required String type,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 10 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                type,
                style: TextStyle(
                  fontSize: 10 * scaleFactor,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          SizedBox(height: 4 * scaleFactor),
          Text(
            description,
            style: TextStyle(fontSize: 11 * scaleFactor, height: 1.3),
          ),
          SizedBox(height: 8 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // Template Info Card for Professional Design
  Widget _buildProfessionalTemplateInfoCard(double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(10 * scaleFactor),
        border: Border.all(color: AppColors.mediumGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 14 * scaleFactor,
                  vertical: 6 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: _getProfessionalTemplateColor(9).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(18 * scaleFactor),
                  border: Border.all(
                    color: _getProfessionalTemplateColor(9).withOpacity(0.3),
                    width: 1 * scaleFactor,
                  ),
                ),
                child: Text(
                  'Professional',
                  style: TextStyle(
                    color: _getProfessionalTemplateColor(9),
                    fontSize: 10 * scaleFactor,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10 * scaleFactor,
                  vertical: 5 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(18 * scaleFactor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.primaryPurple,
                      size: 14 * scaleFactor,
                    ),
                    SizedBox(width: 5 * scaleFactor),
                    Text(
                      'Selected',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                        fontSize: 11 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12 * scaleFactor),
          Text(
            'Professional Blue Theme',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18 * scaleFactor,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          SizedBox(height: 8 * scaleFactor),
          Text(
            'Professional resume layout with blue sidebar, perfect for corporate and tech industry roles',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13 * scaleFactor,
              fontFamily: 'Poppins',
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // Customize Button for Professional Design
  Widget _buildProfessionalCustomizeButton(int templateId, double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10 * scaleFactor),
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(6 * scaleFactor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Customize functionality
            _onProfessionalTemplateSelected(templateId);
          },
          borderRadius: BorderRadius.circular(6 * scaleFactor),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10 * scaleFactor),
            child: Center(
              child: Text(
                'Customize This Template',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Get Template Color for Professional Design
  Color _getProfessionalTemplateColor(int templateId) {
    switch (templateId) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      case 5:
        return Colors.red;
      case 6:
        return Colors.teal;
      case 7:
        return Colors.indigo;
      case 8:
        return Colors.brown;
      case 9:
        return Color(0xff0D2742); // Blue theme for template 9
      default:
        return Colors.grey;
    }
  }

  // Template Selection Handler for Professional Design
  void _onProfessionalTemplateSelected(int index) {
    // Handle template selection logic here
    // You need to implement this method based on your app's state management
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildPortfolioDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) {
    var size = MediaQuery.of(context).size;

    // Use dynamic data from parameters
    final String nameLine1 = personalInfo.fullName.isNotEmpty
        ? personalInfo.fullName
        : '';
    final String phone = personalInfo.phone.isNotEmpty
        ? personalInfo.phone
        : "";
    final String email = personalInfo.email.isNotEmpty
        ? personalInfo.email
        : "";
    final String linkedIn = personalInfo.linkedIn.isNotEmpty
        ? personalInfo.linkedIn
        : "";

    final String title = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : '';

    final String summary = personalInfo.professionalSummary.isNotEmpty
        ? personalInfo.professionalSummary
        : "";

    // // Use education from parameter
    // final List<Map<String, dynamic>> educationData = education.isNotEmpty
    //     ? education
    //           .map(
    //             (edu) => {
    //               'degree': edu.degree,
    //               'institution': edu.school,
    //               'period': edu.graduationDate,
    //               'details': edu.description,
    //             },
    //           )
    //           .toList()
    //     : [
    //         {'degree': '', 'institution': '', 'period': '', 'details': ''},
    //         {'degree': '', 'institution': '', 'period': '', 'details': ''},
    //       ];

    // // Use experiences from parameter
    // final List<Map<String, dynamic>> experienceData = experiences.isNotEmpty
    //     ? experiences
    //           .map(
    //             (exp) => {
    //               'title': exp.jobTitle,
    //               'company': exp.company,
    //               'period':
    //                   '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
    //               'description': exp.description,
    //             },
    //           )
    //           .toList()
    //     : [
    //         {'title': '', 'company': '', 'period': '', 'description': ''},
    //         {'title': '', 'company': '', 'period': '', 'description': ''},
    //       ];

    // // Organize skills into categories
    // final List<Map<String, dynamic>> coreSkillsData = [
    //   {
    //     'category': '',
    //     'items': skills.isNotEmpty
    //         ? skills
    //               .where(
    //                 (skill) =>
    //                     skill.toLowerCase().contains('') ||
    //                     skill.toLowerCase().contains(''),
    //               )
    //               .take(2)
    //               .toList()
    //         : [''],
    //   },
    //   {
    //     'category': '',
    //     'items': skills.isNotEmpty
    //         ? skills
    //               .where((skill) => skill.toLowerCase().contains(''))
    //               .take(5)
    //               .toList()
    //         : [''],
    //   },
    //   {
    //     'category': '',
    //     'items': skills.isNotEmpty
    //         ? skills
    //               .where(
    //                 (skill) =>
    //                     skill.toLowerCase().contains('') ||
    //                     skill.toLowerCase().contains('') ||
    //                     skill.toLowerCase().contains(''),
    //               )
    //               .take(5)
    //               .toList()
    //         : [''],
    //   },
    // ];

    // // Use projects from parameter
    // final List<Map<String, dynamic>> projectsData = projects.isNotEmpty
    //     ? projects
    //           .map(
    //             (proj) => {
    //               'title': proj.name,
    //               'type': '',
    //               'description': proj.description,
    //             },
    //           )
    //           .toList()
    //     : [
    //         {'title': '', 'type': '', 'description': ''},
    //         {'title': '', 'type': '', 'description': ''},
    //       ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: size.width * 0.95,
                    constraints: BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Center(
                          child: Column(
                            children: [
                              Container(
                                // height: 60 * scaleFactor,
                                width: double.infinity,
                                color: Color(0xffEFEBF6),
                                padding: EdgeInsets.symmetric(
                                  vertical: 6 * scaleFactor,
                                  horizontal: 12 * scaleFactor,
                                ),
                                child: Center(
                                  child: Text(
                                    nameLine1,
                                    style: TextStyle(
                                      fontSize: size.width < 390
                                          ? 20 * scaleFactor
                                          : 24 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins",
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 6 * scaleFactor),
                              Text(
                                "$phone • $email • $linkedIn",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 11 * scaleFactor),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20 * scaleFactor),

                        // Professional Summary
                        Text(
                          summary,
                          style: TextStyle(
                            fontSize: 10 * scaleFactor,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 25 * scaleFactor),

                        // Experience
                        // if (experienceData.isNotEmpty) ...[
                        //   _buildCleanSectionHeader("EXPERIENCE", scaleFactor),
                        //   SizedBox(height: 10 * scaleFactor),
                        //   ...experienceData.map(
                        //     (exp) => _buildCleanJobEntryUI(
                        //       title: exp['title']!,
                        //       location: exp['company']!,
                        //       date: exp['period']!,
                        //       description: exp['description']!,
                        //       scaleFactor: scaleFactor,
                        //     ),
                        //   ),
                        //   SizedBox(height: 15 * scaleFactor),
                        // ],

                        // // Core Skills
                        // if (coreSkillsData.isNotEmpty) ...[
                        //   _buildCleanSectionHeader("CORE SKILLS", scaleFactor),
                        //   SizedBox(height: 10 * scaleFactor),
                        //   ...coreSkillsData.map(
                        //     (skill) => _buildCleanSkillsEntryUI(
                        //       category: skill['category']!,
                        //       items: skill['items']!,
                        //       scaleFactor: scaleFactor,
                        //     ),
                        //   ),
                        //   SizedBox(height: 15 * scaleFactor),
                        // ],

                        // Education

                        // if (educationData.isNotEmpty) ...[
                        //   _buildCleanSectionHeader("EDUCATION", scaleFactor),
                        //   SizedBox(height: 10 * scaleFactor),
                        //   ...educationData.map(
                        //     (edu) => _buildCleanEduEntryUI(
                        //       school: edu['degree']!,
                        //       location: edu['institution']!,
                        //       date: edu['period']!,
                        //       detail: edu['details']!,
                        //       scaleFactor: scaleFactor,
                        //     ),
                        //   ),
                        //   SizedBox(height: 15 * scaleFactor),
                        // ],

                        // Projects
                        //     if (projectsData.isNotEmpty) ...[
                        //       _buildCleanSectionHeader("PROJECTS", scaleFactor),
                        //       SizedBox(height: 10 * scaleFactor),
                        //       ...projectsData.map(
                        //         (p) => _buildCleanProjectEntryUI(
                        //           title: p['title']!,
                        //           type: p['type']!,
                        //           description: p['description']!,
                        //           scaleFactor: scaleFactor,
                        //         ),
                        //       ),
                        //     ],
                        //  \
                      ],
                    ),
                  ),

                  SizedBox(height: 10 * scaleFactor),

                  // Template Info Card
                  _buildCleanTemplateInfoCard(scaleFactor),

                  SizedBox(height: 20 * scaleFactor),

                  // Customize Button
                  _buildCleanCustomizeButton(5, scaleFactor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods for Clean Professional Design
  Widget _buildCleanSectionHeader(String title, double scaleFactor) {
    return Container(
      color: Color(0xffEFEBF6),
      padding: EdgeInsets.all(6 * scaleFactor),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12 * scaleFactor,
          fontWeight: FontWeight.bold,
          fontFamily: "Poppins",
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildCleanEduEntryUI({
    required String school,
    required String location,
    required String date,
    required String detail,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // School/Heading in container with color
          Container(
            height: 40 * scaleFactor,
            width: double.infinity,
            color: Color(0xffEFEBF6),
            padding: EdgeInsets.symmetric(
              vertical: 8 * scaleFactor,
              horizontal: 12 * scaleFactor,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                school,
                style: TextStyle(
                  fontSize: 18 * scaleFactor,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Poppins",
                  color: Colors.black,
                ),
              ),
            ),
          ),
          SizedBox(height: 8 * scaleFactor),

          // Location and date row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                location,
                style: TextStyle(
                  fontSize: 12 * scaleFactor,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 12 * scaleFactor,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 8 * scaleFactor),

          // Details
          Text(
            detail,
            style: TextStyle(fontSize: 12 * scaleFactor, height: 1.4),
          ),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildCleanJobEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 10 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 10 * scaleFactor,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 3 * scaleFactor),
          Text(
            location,
            style: TextStyle(
              fontSize: 11 * scaleFactor,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6 * scaleFactor),
          Text(
            description,
            style: TextStyle(fontSize: 11 * scaleFactor, height: 1.3),
          ),
          SizedBox(height: 8 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),

      // Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     Row(
      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //       children: [
      //         Expanded(
      //           child: Text(
      //             title,
      //             style: TextStyle(
      //               fontSize: 14 * scaleFactor,
      //               fontWeight: FontWeight.w600,
      //             ),
      //           ),
      //         ),
      //         Text(
      //           date,
      //           style: TextStyle(
      //             fontSize: 10 * scaleFactor,
      //             color: Colors.grey,
      //           ),
      //         ),
      //       ],
      //     ),
      //     SizedBox(height: 4 * scaleFactor),
      //     Text(
      //       location,
      //       style: TextStyle(
      //         fontSize: 10 * scaleFactor,
      //         color: Colors.grey.shade700,
      //         fontWeight: FontWeight.w500,
      //       ),
      //     ),
      //     SizedBox(height: 8 * scaleFactor),
      //     Text(
      //       description,
      //       style: TextStyle(fontSize: 10 * scaleFactor, height: 1.4),
      //     ),
      //     SizedBox(height: 12 * scaleFactor),
      //     Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
      //   ],
      // ),
    );
  }

  Widget _buildCleanSkillsEntryUI({
    required String category,
    required List<String> items,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: TextStyle(
              fontSize: 14 * scaleFactor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6 * scaleFactor),
          Wrap(
            spacing: 8 * scaleFactor,
            runSpacing: 4 * scaleFactor,
            children: items
                .map(
                  (item) => Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12 * scaleFactor,
                      vertical: 6 * scaleFactor,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xffEFEBF6),
                      borderRadius: BorderRadius.circular(16 * scaleFactor),
                      border: Border.all(
                        color: Color(0xffEFEBF6).withOpacity(0.5),
                      ),
                    ),
                    child: Text(
                      item,
                      style: TextStyle(
                        fontSize: 11 * scaleFactor,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildCleanProjectEntryUI({
    required String title,
    required String type,
    required String description,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                type,
                style: TextStyle(
                  fontSize: 11 * scaleFactor,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          SizedBox(height: 6 * scaleFactor),
          Text(
            description,
            style: TextStyle(fontSize: 10 * scaleFactor, height: 1.4),
          ),
          SizedBox(height: 12 * scaleFactor),
          Divider(height: 1 * scaleFactor, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // Template Info Card for Clean Professional Design
  Widget _buildCleanTemplateInfoCard(double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20 * scaleFactor),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(12 * scaleFactor),
        border: Border.all(color: AppColors.mediumGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 16 * scaleFactor,
                  vertical: 8 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: _getCleanTemplateColor(5).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20 * scaleFactor),
                  border: Border.all(
                    color: _getCleanTemplateColor(5).withOpacity(0.3),
                    width: 1 * scaleFactor,
                  ),
                ),
                child: Text(
                  'Clean',
                  style: TextStyle(
                    color: _getCleanTemplateColor(5),
                    fontSize: 13 * scaleFactor,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12 * scaleFactor,
                  vertical: 6 * scaleFactor,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20 * scaleFactor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.primaryPurple,
                      size: 16 * scaleFactor,
                    ),
                    SizedBox(width: 6 * scaleFactor),
                    Text(
                      'Selected',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                        fontSize: 10 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16 * scaleFactor),
          Text(
            'Clean Professional',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20 * scaleFactor,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          SizedBox(height: 12 * scaleFactor),
          Text(
            'Clean and professional resume layout with purple accent theme, perfect for modern job applications',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15 * scaleFactor,
              fontFamily: 'Poppins',
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Customize Button for Clean Professional Design
  Widget _buildCleanCustomizeButton(int templateId, double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12 * scaleFactor),
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(8 * scaleFactor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Customize functionality
            _onCleanTemplateSelected(templateId);
          },
          borderRadius: BorderRadius.circular(8 * scaleFactor),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 12 * scaleFactor),
            child: Center(
              child: Text(
                'Customize This Template',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Get Template Color for Clean Professional Design
  Color _getCleanTemplateColor(int templateId) {
    switch (templateId) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      case 5:
        return Color(0xffEFEBF6); // Light purple theme for template 5
      default:
        return Colors.grey;
    }
  }

  // Template Selection Handler for Clean Professional Design
  void _onCleanTemplateSelected(int index) {
    // Handle template selection logic here
    // You need to implement this method based on your app's state management
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildInnovativeDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  //////////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildColorfulDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  ///////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildClassicDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  ////////////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildTraditionalDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  ///////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildFunctionalDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  /////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildHybridDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  ////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildVisualDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );

  ////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildCompactDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    double scaleFactor,
    bool isMobile,
  ) => _buildBasicDesign(
    personalInfo,
    experiences,
    education,
    skills,
    projects,
    certifications,
    scaleFactor,
    isMobile,
  );
}

// ========== CREATIVE DESIGN ==========

Widget _buildCreativeDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  final int skillsColumns = isMobile ? 1 : 3;

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          // HEADER SECTION
          Container(
            height: 150,
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(10),
            child: isMobile
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (personalInfo.fullName.isNotEmpty)
                        Text(
                          personalInfo.fullName.toUpperCase(),
                          style: TextStyle(
                            color: const Color(0xff384c41),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      const SizedBox(height: 4),
                      if (personalInfo.professionalSummary.isNotEmpty)
                        Text(
                          personalInfo.professionalSummary,
                          style: TextStyle(
                            color: const Color(0xff384c41),
                            fontSize: 10,
                            fontWeight: FontWeight.normal,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      const SizedBox(height: 8),
                      _buildCreativeContactInfo(personalInfo, isMobile),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (personalInfo.fullName.isNotEmpty)
                              Text(
                                personalInfo.fullName.toUpperCase(),
                                style: TextStyle(
                                  color: const Color(0xff384c41),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            const SizedBox(height: 4),
                            if (personalInfo.professionalSummary.isNotEmpty)
                              Text(
                                personalInfo.professionalSummary,
                                style: TextStyle(
                                  color: const Color(0xff384c41),
                                  fontSize: 12,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            const SizedBox(height: 8),

                            _buildCreativeContactInfo(personalInfo, false),
                          ],
                        ),
                      ),
                      _buildProfileImage(personalInfo),
                    ],
                  ),
          ),

          // CONTENT SECTION
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // OBJECTIVE SECTION
                if (personalInfo.professionalSummary.isNotEmpty) ...[
                  _buildCreativeSectionTitle('OBJECTIVE'),
                  const SizedBox(height: 8),
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(fontSize: 10, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                ],

                // WORK EXPERIENCE SECTION
                if (experiences.isNotEmpty) ...[
                  _buildCreativeSectionTitle('WORK EXPERIENCE'),
                  const SizedBox(height: 8),
                  ...experiences.map(
                    (exp) => _buildCreativeExperienceItem(exp),
                  ),
                  const SizedBox(height: 16),
                ],

                // EDUCATION SECTION
                if (education.isNotEmpty) ...[
                  _buildCreativeSectionTitle('EDUCATION'),
                  const SizedBox(height: 8),
                  ...education.map((edu) => _buildCreativeEducationItem(edu)),
                  const SizedBox(height: 16),
                ],

                // SKILLS SECTION
                if (skills.isNotEmpty) ...[
                  _buildCreativeSectionTitle('SKILLS'),
                  const SizedBox(height: 8),
                  _buildCreativeSkillsSection(skills, skillsColumns),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildCreativeContactInfo(PersonalInfo personalInfo, bool isMobile) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return isMobile
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: contactItems
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: const Color(0xff384c41),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            color: Color(0xff384c41),
                            fontSize: 9,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        )
      : Row(
          children: [
            for (int i = 0; i < contactItems.length; i++) ...[
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xff384c41),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    contactItems[i],
                    style: const TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              if (i < contactItems.length - 1) const SizedBox(width: 16),
            ],
          ],
        );
}

Widget _buildCreativeSectionTitle(String title) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          color: Color(0xff384c41),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 4),
      const Divider(color: Color(0xff384c41), thickness: 1, height: 1),
    ],
  );
}

Widget _buildCreativeExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                exp.jobTitle,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 10, height: 1.3),
          ),
        ],
      ],
    ),
  );
}

Widget _buildCreativeEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.degree,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        // Show field of study (if provided)
        if (edu.fieldOfStudy.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            edu.fieldOfStudy,
            style: const TextStyle(fontSize: 11, color: Colors.black87),
          ),
        ],

        // Show institute and location on same line, e.g. "University of Punjab — Lahore"
        if (edu.school.isNotEmpty || edu.location.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            '${edu.school}${edu.location.isNotEmpty ? ' — ${edu.location}' : ''}',
            style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
          ),
        ],

        // Show GPA before description if present
        if (edu.gpa.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            'GPA: ${edu.gpa}',
            style: const TextStyle(fontSize: 10, color: Colors.black87),
          ),
        ],

        if (edu.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(edu.description, style: const TextStyle(fontSize: 10)),
        ],
      ],
    ),
  );
}

Widget _buildCreativeSkillsSection(List<String> skills, int columns) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (int col = 0; col < columns; col++)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = col; i < skills.length; i += columns)
                if (i < skills.length)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 4,
                          margin: const EdgeInsets.only(right: 6),
                          decoration: const BoxDecoration(
                            color: Color(0xff384c41),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            skills[i],
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
    ],
  );
}

Widget _buildProfileImage(PersonalInfo personalInfo, {double size = 80}) {
  Widget child;

  // ⭐ FIRST PRIORITY → MEMORY IMAGE (WEB + MOBILE)
  if (personalInfo.profileImageBytes != null) {
    child = Image.memory(
      personalInfo.profileImageBytes!,
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
  }
  // ⭐ SECOND → FILE IMAGE (ONLY MOBILE)
  else if (personalInfo.profileImage != null &&
      personalInfo.profileImage!.isNotEmpty &&
      !kIsWeb) {
    child = Image.file(
      File(personalInfo.profileImage!),
      width: size,
      height: size,
      fit: BoxFit.cover,
    );
  }
  // ⭐ FALLBACK
  else {
    child = const Icon(Icons.person, size: 40, color: Colors.grey);
  }

  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: const Color(0xff384c41), width: 2),
      color: Colors.grey.shade300,
    ),
    child: ClipOval(child: child),
  );
}

// ========== BASIC DESIGN ==========
Widget _buildBasicDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Column(
      children: [
        // HEADER SECTION
        Container(
          height: 150,
          width: double.infinity,
          color: const Color(0xffB9CDC2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                personalInfo.fullName.isNotEmpty
                    ? personalInfo.fullName.toUpperCase()
                    : 'YOUR NAME',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: isMobile ? 20 : 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              if (personalInfo.professionalSummary.isNotEmpty)
                Text(
                  personalInfo.professionalSummary,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile ? 10 : 12,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              const SizedBox(height: 8),
              _buildBasicContactInfo(personalInfo, isMobile),
            ],
          ),
        ),

        // CONTENT SECTION
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    _buildBasicSectionTitle('OBJECTIVE'),
                    const SizedBox(height: 8),
                    Text(
                      personalInfo.professionalSummary,
                      style: const TextStyle(fontSize: 10),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (experiences.isNotEmpty) ...[
                    _buildBasicSectionTitle('WORK EXPERIENCE'),
                    const SizedBox(height: 8),
                    ...experiences.map(
                      (exp) => _buildBasicExperienceItem(exp, isMobile),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (education.isNotEmpty) ...[
                    _buildBasicSectionTitle('EDUCATION'),
                    const SizedBox(height: 8),
                    ...education.map(
                      (edu) => _buildBasicEducationItem(edu, isMobile),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (skills.isNotEmpty) ...[
                    _buildBasicSectionTitle('SKILLS'),
                    const SizedBox(height: 8),
                    _buildBasicSkillsSection(skills, isMobile ? 2 : 3),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildBasicContactInfo(PersonalInfo personalInfo, bool isMobile) {
  final contactInfo = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 8,
    runSpacing: 4,
    alignment: WrapAlignment.center,
    children: contactInfo
        .map(
          (info) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                info,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: isMobile ? 8 : 10,
                ),
              ),
            ],
          ),
        )
        .toList(),
  );
}

Widget _buildBasicSectionTitle(String title) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          color: Color(0xff384c41),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 4),
      const Divider(color: Color(0xff384c41), thickness: 1, height: 1),
    ],
  );
}

Widget _buildBasicExperienceItem(Experience exp, bool isMobile) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exp.jobTitle,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                exp.jobTitle,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(exp.description, style: const TextStyle(fontSize: 10)),
        ],
      ],
    ),
  );
}

Widget _buildBasicEducationItem(Education edu, bool isMobile) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                edu.degree,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                edu.degree,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        // Show institute and location on same line
        if (edu.school.isNotEmpty || edu.location.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            '${edu.school}${edu.location.isNotEmpty ? ' — ${edu.location}' : ''}',
            style: const TextStyle(fontSize: 11),
          ),
        ],

        // GPA should appear before description
        if (edu.gpa.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            'GPA: ${edu.gpa}',
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],

        if (edu.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(edu.description, style: const TextStyle(fontSize: 10)),
        ],
      ],
    ),
  );
}

Widget _buildBasicSkillsSection(List<String> skills, int columns) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (int col = 0; col < columns; col++)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = col; i < skills.length; i += columns)
                if (i < skills.length)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: Color(0xff384c41),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            skills[i],
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
    ],
  );
}

// ========== MODERN DESIGN ==========
Widget _buildModernDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Column(
      children: [
        // HEADER SECTION
        Container(
          height: 120,
          width: double.infinity,
          color: const Color(0xff34495E),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (personalInfo.fullName.isNotEmpty)
                Text(
                  personalInfo.fullName.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              const SizedBox(height: 4),
              if (personalInfo.professionalSummary.isNotEmpty)
                Text(
                  personalInfo.professionalSummary,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              const SizedBox(height: 8),
              _buildModernContactInfo(personalInfo, isMobile),
            ],
          ),
        ),

        // CONTENT SECTION
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: isMobile
                ? SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _buildModernContent(
                        personalInfo,
                        experiences,
                        education,
                        skills,
                      ),
                    ),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column - Experience
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (personalInfo
                                .professionalSummary
                                .isNotEmpty) ...[
                              _buildModernSectionTitle('PROFILE'),
                              const SizedBox(height: 8),
                              Text(
                                personalInfo.professionalSummary,
                                style: const TextStyle(fontSize: 11),
                              ),
                              const SizedBox(height: 16),
                            ],
                            if (experiences.isNotEmpty) ...[
                              _buildModernSectionTitle('EXPERIENCE'),
                              const SizedBox(height: 8),
                              ...experiences.map(
                                (exp) => _buildModernExperienceItem(exp),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Right Column - Skills & Education
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (skills.isNotEmpty) ...[
                              _buildModernSectionTitle('SKILLS'),
                              const SizedBox(height: 8),
                              _buildModernSkillsSection(skills),
                              const SizedBox(height: 16),
                            ],
                            if (education.isNotEmpty) ...[
                              _buildModernSectionTitle('EDUCATION'),
                              const SizedBox(height: 8),
                              ...education.map(
                                (edu) => _buildModernEducationItem(edu),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    ),
  );
}

List<Widget> _buildModernContent(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
) {
  return [
    if (personalInfo.professionalSummary.isNotEmpty) ...[
      _buildModernSectionTitle('PROFILE'),
      const SizedBox(height: 8),
      Text(
        personalInfo.professionalSummary,
        style: const TextStyle(fontSize: 11),
      ),
      const SizedBox(height: 16),
    ],
    if (experiences.isNotEmpty) ...[
      _buildModernSectionTitle('EXPERIENCE'),
      const SizedBox(height: 8),
      ...experiences.map((exp) => _buildModernExperienceItem(exp)),
      const SizedBox(height: 16),
    ],
    if (skills.isNotEmpty) ...[
      _buildModernSectionTitle('SKILLS'),
      const SizedBox(height: 8),
      _buildModernSkillsSection(skills),
      const SizedBox(height: 16),
    ],
    if (education.isNotEmpty) ...[
      _buildModernSectionTitle('EDUCATION'),
      const SizedBox(height: 8),
      ...education.map((edu) => _buildModernEducationItem(edu)),
    ],
  ];
}

Widget _buildModernContactInfo(PersonalInfo personalInfo, bool isMobile) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty)
      _buildModernContactItem(Icons.phone, personalInfo.phone),
    if (personalInfo.email.isNotEmpty)
      _buildModernContactItem(Icons.email, personalInfo.email),
    if (personalInfo.linkedIn.isNotEmpty)
      _buildModernContactItem(Icons.link, personalInfo.linkedIn),
  ];

  return isMobile
      ? Wrap(spacing: 8, runSpacing: 4, children: contactItems)
      : Row(
          children: [
            for (int i = 0; i < contactItems.length; i++) ...[
              contactItems[i],
              if (i < contactItems.length - 1) const SizedBox(width: 12),
            ],
          ],
        );
}

Widget _buildModernContactItem(IconData icon, String text) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 12, color: Colors.white70),
      const SizedBox(width: 4),
      Text(text, style: const TextStyle(color: Colors.white70, fontSize: 10)),
    ],
  );
}

Widget _buildModernSectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      color: Color(0xff2C3E50),
      fontSize: 14,
      fontWeight: FontWeight.bold,
    ),
  );
}

Widget _buildModernExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(exp.description, style: const TextStyle(fontSize: 11)),
        ],
      ],
    ),
  );
}

Widget _buildModernEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          edu.degree,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        Text(edu.school, style: const TextStyle(fontSize: 12)),
        if (edu.graduationDate.isNotEmpty)
          Text(
            edu.graduationDate,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
      ],
    ),
  );
}

Widget _buildModernSkillsSection(List<String> skills) {
  return Wrap(
    spacing: 6,
    runSpacing: 6,
    children: skills
        .map(
          (skill) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xffE74C3C).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xffE74C3C).withOpacity(0.2),
              ),
            ),
            child: Text(skill, style: const TextStyle(fontSize: 11)),
          ),
        )
        .toList(),
  );
}

// ========== EXECUTIVE DESIGN ==========
Widget _buildExecutiveDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // HEADER SECTION
        Container(
          height: 150,
          width: double.infinity,
          color: const Color(0xff384c41),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isMobile)
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 30,
                    color: Color(0xff384c41),
                  ),
                ),
              const SizedBox(height: 8),
              if (personalInfo.fullName.isNotEmpty)
                Text(
                  personalInfo.fullName.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 4),
              if (personalInfo.professionalSummary.isNotEmpty)
                Text(
                  personalInfo.professionalSummary,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              const SizedBox(height: 8),
              _buildExecutiveContactInfo(personalInfo, isMobile),
            ],
          ),
        ),

        // CONTENT SECTION
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    _buildExecutiveSectionTitle('OBJECTIVE'),
                    const SizedBox(height: 8),
                    Text(
                      personalInfo.professionalSummary,
                      style: const TextStyle(fontSize: 11),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (experiences.isNotEmpty) ...[
                    _buildExecutiveSectionTitle('WORK EXPERIENCE'),
                    const SizedBox(height: 8),
                    ...experiences.map(
                      (exp) => _buildExecutiveExperienceItem(exp, isMobile),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (education.isNotEmpty) ...[
                    _buildExecutiveSectionTitle('EDUCATION'),
                    const SizedBox(height: 8),
                    ...education.map(
                      (edu) => _buildExecutiveEducationItem(edu, isMobile),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (skills.isNotEmpty) ...[
                    _buildExecutiveSectionTitle('SKILLS'),
                    const SizedBox(height: 8),
                    _buildExecutiveSkillsSection(skills, isMobile ? 2 : 3),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildExecutiveContactInfo(PersonalInfo personalInfo, bool isMobile) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: isMobile ? 4 : 8,
    runSpacing: 4,
    alignment: WrapAlignment.center,
    children: contactItems
        .map(
          (item) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                item,
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ],
          ),
        )
        .toList(),
  );
}

Widget _buildExecutiveSectionTitle(String title) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          color: Color(0xff384c41),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 4),
      const Divider(color: Color(0xff384c41), thickness: 1, height: 1),
    ],
  );
}

Widget _buildExecutiveExperienceItem(Experience exp, bool isMobile) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${exp.jobTitle}, ${exp.company}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${exp.jobTitle}, ${exp.company}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(exp.description, style: const TextStyle(fontSize: 10)),
        ],
      ],
    ),
  );
}

Widget _buildExecutiveEducationItem(Education edu, bool isMobile) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${edu.degree}, ${edu.school}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${edu.degree}, ${edu.school}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
      ],
    ),
  );
}

Widget _buildExecutiveSkillsSection(List<String> skills, int columns) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (int col = 0; col < columns; col++)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = col; i < skills.length; i += columns)
                if (i < skills.length)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 4,
                          height: 4,
                          margin: const EdgeInsets.only(top: 4, right: 6),
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            skills[i],
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
    ],
  );
}

// ========== PROFESSIONAL DESIGN ==========
Widget _buildProfessionalDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sidebar
        Container(
          width: isMobile ? 100 : 140,
          color: const Color(0xff2C3E50),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Image
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xff2C3E50),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Contact Info
              _buildProfessionalContactInfo(personalInfo),
              const SizedBox(height: 20),

              // Skills
              if (skills.isNotEmpty) ...[
                Text(
                  'SKILLS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ...skills
                    .take(6)
                    .map(
                      (skill) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '• $skill',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
              ],
            ],
          ),
        ),

        // Main Content
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  personalInfo.fullName.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff2C3E50),
                  ),
                ),
                const SizedBox(height: 4),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                const SizedBox(height: 20),

                // Experience
                if (experiences.isNotEmpty) ...[
                  _buildProfessionalSectionTitle('PROFESSIONAL EXPERIENCE'),
                  const SizedBox(height: 12),
                  ...experiences.map(
                    (exp) => _buildProfessionalExperienceItem(exp),
                  ),
                  const SizedBox(height: 20),
                ],

                // Education
                if (education.isNotEmpty) ...[
                  _buildProfessionalSectionTitle('EDUCATION'),
                  const SizedBox(height: 12),
                  ...education.map(
                    (edu) => _buildProfessionalEducationItem(edu),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// ========== MINIMALIST DESIGN ==========
Widget _buildMinimalistDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  List<Project> projects, // ✔️ Add this
  List<Certification> certifications, // ✔️ Add this
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header (centered)
          Center(
            child: Column(
              children: [
                Text(
                  personalInfo.fullName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w300,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildMinimalistContactInfo(personalInfo),
          const SizedBox(height: 24),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 24),

          // Experience
          if (experiences.isNotEmpty) ...[
            _buildMinimalistSectionTitle('Experience'),
            const SizedBox(height: 16),
            ...experiences.map((exp) => _buildMinimalistExperienceItem(exp)),
            const SizedBox(height: 24),
          ],

          // Education
          if (education.isNotEmpty) ...[
            _buildMinimalistSectionTitle('Education'),
            const SizedBox(height: 16),
            ...education.map((edu) => _buildMinimalistEducationItem(edu)),
            const SizedBox(height: 24),
          ],

          // Skills
          if (skills.isNotEmpty) ...[
            _buildMinimalistSectionTitle('Skills'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: skills
                  .map(
                    (skill) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(skill, style: const TextStyle(fontSize: 12)),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    ),
  );
}

// ========== INNOVATIVE DESIGN ==========
Widget _buildInnovativeDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
    ),
    child: Column(
      children: [
        // Modern header with accent color
        Container(
          height: 100,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.orange.shade400, Colors.red.shade400],
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                personalInfo.fullName.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              if (personalInfo.professionalSummary.isNotEmpty)
                Text(
                  personalInfo.professionalSummary,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),

        // Content
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Contact in modern layout
                  _buildInnovativeContactInfo(personalInfo),
                  const SizedBox(height: 20),

                  // Experience with modern cards
                  if (experiences.isNotEmpty) ...[
                    _buildInnovativeSectionTitle('Career Path'),
                    const SizedBox(height: 12),
                    ...experiences.map(
                      (exp) => _buildInnovativeExperienceItem(exp),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Skills with progress indicators
                  if (skills.isNotEmpty) ...[
                    _buildInnovativeSectionTitle('Skills Matrix'),
                    const SizedBox(height: 12),
                    _buildInnovativeSkillsSection(skills),
                    const SizedBox(height: 20),
                  ],

                  // Education
                  if (education.isNotEmpty) ...[
                    _buildInnovativeSectionTitle('Education'),
                    const SizedBox(height: 12),
                    ...education.map(
                      (edu) => _buildInnovativeEducationItem(edu),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// ========== COLORFUL DESIGN ==========
Widget _buildColorfulDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  final List<Color> colors = [
    Colors.blue.shade400,
    Colors.green.shade400,
    Colors.orange.shade400,
    Colors.purple.shade400,
    Colors.red.shade400,
  ];

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Column(
      children: [
        // Colorful header
        Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [colors[0], colors[1]],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  personalInfo.fullName.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        ),

        // Content with colorful accents
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Colorful contact info
                  _buildColorfulContactInfo(personalInfo, colors),
                  const SizedBox(height: 20),

                  // Experience with color coding
                  if (experiences.isNotEmpty) ...[
                    _buildColorfulSectionTitle('Experience', colors[2]),
                    const SizedBox(height: 12),
                    ...experiences.map(
                      (exp) => _buildColorfulExperienceItem(exp, colors),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Skills with colorful tags
                  if (skills.isNotEmpty) ...[
                    _buildColorfulSectionTitle('Skills', colors[3]),
                    const SizedBox(height: 12),
                    _buildColorfulSkillsSection(skills, colors),
                    const SizedBox(height: 20),
                  ],

                  // Education
                  if (education.isNotEmpty) ...[
                    _buildColorfulSectionTitle('Education', colors[4]),
                    const SizedBox(height: 12),
                    ...education.map(
                      (edu) => _buildColorfulEducationItem(edu, colors),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// ========== CLASSIC DESIGN ==========
Widget _buildClassicDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Classic header with elegant typography
          Center(
            child: Column(
              children: [
                Text(
                  personalInfo.fullName,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.normal,
                    fontFamily: 'Georgia',
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Container(height: 2, width: 100, color: Colors.grey.shade400),
                const SizedBox(height: 8),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(height: 16),
                _buildClassicContactInfo(personalInfo),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 24),

          // Professional experience
          if (experiences.isNotEmpty) ...[
            _buildClassicSectionTitle('Professional Experience'),
            const SizedBox(height: 16),
            ...experiences.map((exp) => _buildClassicExperienceItem(exp)),
            const SizedBox(height: 24),
          ],

          // Education
          if (education.isNotEmpty) ...[
            _buildClassicSectionTitle('Education'),
            const SizedBox(height: 16),
            ...education.map((edu) => _buildClassicEducationItem(edu)),
            const SizedBox(height: 24),
          ],

          // Skills
          if (skills.isNotEmpty) ...[
            _buildClassicSectionTitle('Areas of Expertise'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: skills
                  .map(
                    (skill) =>
                        Text('• $skill', style: const TextStyle(fontSize: 12)),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    ),
  );
}

// ========== TRADITIONAL DESIGN ==========
Widget _buildTraditionalDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Traditional header
          Text(
            personalInfo.fullName.toUpperCase(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          _buildTraditionalContactInfo(personalInfo),
          const SizedBox(height: 16),
          const Divider(),

          // Objective
          if (personalInfo.professionalSummary.isNotEmpty) ...[
            _buildTraditionalSectionTitle('OBJECTIVE'),
            const SizedBox(height: 8),
            Text(
              personalInfo.professionalSummary,
              style: const TextStyle(fontSize: 11, height: 1.4),
            ),
            const SizedBox(height: 16),
          ],

          // Experience in traditional format
          if (experiences.isNotEmpty) ...[
            _buildTraditionalSectionTitle('EXPERIENCE'),
            const SizedBox(height: 8),
            ...experiences.map((exp) => _buildTraditionalExperienceItem(exp)),
            const SizedBox(height: 16),
          ],

          // Education
          if (education.isNotEmpty) ...[
            _buildTraditionalSectionTitle('EDUCATION'),
            const SizedBox(height: 8),
            ...education.map((edu) => _buildTraditionalEducationItem(edu)),
            const SizedBox(height: 16),
          ],

          // Skills
          if (skills.isNotEmpty) ...[
            _buildTraditionalSectionTitle('SKILLS'),
            const SizedBox(height: 8),
            _buildTraditionalSkillsSection(skills),
          ],
        ],
      ),
    ),
  );
}

// ========== FUNCTIONAL DESIGN ==========
Widget _buildFunctionalDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with skills focus
          Center(
            child: Column(
              children: [
                Text(
                  personalInfo.fullName,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff2C3E50),
                  ),
                ),
                const SizedBox(height: 8),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 20),

          // Skills prominently displayed
          if (skills.isNotEmpty) ...[
            _buildFunctionalSectionTitle('CORE COMPETENCIES'),
            const SizedBox(height: 12),
            _buildFunctionalSkillsSection(skills),
            const SizedBox(height: 20),
          ],

          // Professional achievements (functional format)
          if (experiences.isNotEmpty) ...[
            _buildFunctionalSectionTitle('PROFESSIONAL ACHIEVEMENTS'),
            const SizedBox(height: 12),
            ...experiences.map((exp) => _buildFunctionalExperienceItem(exp)),
            const SizedBox(height: 20),
          ],

          // Education
          if (education.isNotEmpty) ...[
            _buildFunctionalSectionTitle('EDUCATION & TRAINING'),
            const SizedBox(height: 12),
            ...education.map((edu) => _buildFunctionalEducationItem(edu)),
          ],
        ],
      ),
    ),
  );
}

// ========== HYBRID DESIGN ==========
Widget _buildHybridDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hybrid header combining both styles
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      personalInfo.fullName.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff2C3E50),
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (personalInfo.professionalSummary.isNotEmpty)
                      Text(
                        personalInfo.professionalSummary,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
              ),
              _buildHybridContactInfo(personalInfo),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 20),

          // Skills section (functional part)
          if (skills.isNotEmpty) ...[
            _buildHybridSectionTitle('KEY SKILLS'),
            const SizedBox(height: 12),
            _buildHybridSkillsSection(skills),
            const SizedBox(height: 20),
          ],

          // Experience (chronological part)
          if (experiences.isNotEmpty) ...[
            _buildHybridSectionTitle('PROFESSIONAL EXPERIENCE'),
            const SizedBox(height: 12),
            ...experiences.map((exp) => _buildHybridExperienceItem(exp)),
            const SizedBox(height: 20),
          ],

          // Education
          if (education.isNotEmpty) ...[
            _buildHybridSectionTitle('EDUCATION'),
            const SizedBox(height: 12),
            ...education.map((edu) => _buildHybridEducationItem(edu)),
          ],
        ],
      ),
    ),
  );
}

// ========== VISUAL DESIGN ==========
Widget _buildVisualDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Column(
      children: [
        // Visual header with icons
        Container(
          height: 140,
          width: double.infinity,
          color: const Color(0xff8E44AD),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Text(
                  personalInfo.fullName.isNotEmpty
                      ? personalInfo.fullName[0].toUpperCase()
                      : 'Y',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff8E44AD),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                personalInfo.fullName.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              if (personalInfo.professionalSummary.isNotEmpty)
                Text(
                  personalInfo.professionalSummary,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),

        // Visual content with icons and progress bars
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Contact with icons
                  _buildVisualContactInfo(personalInfo),
                  const SizedBox(height: 20),

                  // Skills with visual indicators
                  if (skills.isNotEmpty) ...[
                    _buildVisualSectionTitle('Skills'),
                    const SizedBox(height: 12),
                    _buildVisualSkillsSection(skills),
                    const SizedBox(height: 20),
                  ],

                  // Experience with icons
                  if (experiences.isNotEmpty) ...[
                    _buildVisualSectionTitle('Experience'),
                    const SizedBox(height: 12),
                    ...experiences.map(
                      (exp) => _buildVisualExperienceItem(exp),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Education with icons
                  if (education.isNotEmpty) ...[
                    _buildVisualSectionTitle('Education'),
                    const SizedBox(height: 12),
                    ...education.map((edu) => _buildVisualEducationItem(edu)),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// ========== COMPACT DESIGN ==========
Widget _buildCompactDesign(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Compact header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      personalInfo.fullName.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (personalInfo.professionalSummary.isNotEmpty)
                      Text(
                        personalInfo.professionalSummary,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
              ),
              _buildCompactContactInfo(personalInfo),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),

          // Compact content - all in one column
          const SizedBox(height: 12),

          if (personalInfo.professionalSummary.isNotEmpty) ...[
            _buildCompactSectionTitle('Summary'),
            const SizedBox(height: 6),
            Text(
              personalInfo.professionalSummary,
              style: const TextStyle(fontSize: 9, height: 1.3),
            ),
            const SizedBox(height: 10),
          ],

          if (experiences.isNotEmpty) ...[
            _buildCompactSectionTitle('Experience'),
            const SizedBox(height: 6),
            ...experiences.map((exp) => _buildCompactExperienceItem(exp)),
            const SizedBox(height: 10),
          ],

          if (education.isNotEmpty) ...[
            _buildCompactSectionTitle('Education'),
            const SizedBox(height: 6),
            ...education.map((edu) => _buildCompactEducationItem(edu)),
            const SizedBox(height: 10),
          ],

          if (skills.isNotEmpty) ...[
            _buildCompactSectionTitle('Skills'),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 3,
              children: skills
                  .map(
                    (skill) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(skill, style: const TextStyle(fontSize: 8)),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    ),
  );
}

// ========== CARD 10 DESIGN (CLEAN PROFESSIONAL) ==========
Widget _buildCard10Design(
  BuildContext context,
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  var size = MediaQuery.of(context).size;

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          // CONTENT SECTION
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        height: 60,
                        width: double.infinity,
                        color: Color(0xffEFEBF6),
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        child: Center(
                          child: Text(
                            personalInfo.fullName,
                            style: TextStyle(
                              fontSize: isMobile ? 20 : 24,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins",
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "${personalInfo.phone} • ${personalInfo.email} • ${personalInfo.linkedIn}",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Professional Summary
                if (personalInfo.professionalSummary.isNotEmpty) ...[
                  Text(
                    personalInfo.professionalSummary,
                    style: TextStyle(fontSize: 10, height: 1.5),
                  ),
                  SizedBox(height: 25),
                ],

                // Experience
                if (experiences.isNotEmpty) ...[
                  _buildCard10SectionTitle("EXPERIENCE"),
                  SizedBox(height: 10),
                  ...experiences.map(
                    (exp) => _buildCard10ExperienceItem(exp, isMobile),
                  ),
                  SizedBox(height: 15),
                ],

                // Core Skills
                if (skills.isNotEmpty) ...[
                  _buildCard10SectionTitle("CORE SKILLS"),
                  SizedBox(height: 10),
                  _buildCard10SkillsSection(skills, isMobile),
                  SizedBox(height: 15),
                ],

                // Education
                if (education.isNotEmpty) ...[
                  _buildCard10SectionTitle("EDUCATION"),
                  SizedBox(height: 10),
                  ...education.map(
                    (edu) => _buildCard10EducationItem(edu, isMobile),
                  ),
                  SizedBox(height: 15),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

// ========== CARD 10 HELPER METHODS ==========
Widget _buildCard10SectionTitle(String title) {
  return Container(
    width: double.infinity,
    color: Color(0xffEFEBF6),
    padding: const EdgeInsets.all(6),
    child: Text(
      title,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        fontFamily: "Poppins",
        color: Colors.black,
      ),
    ),
  );
}

Widget _buildCard10ExperienceItem(Experience exp, bool isMobile) {
  // Handle cases where description might be null or empty
  String description = exp.description; // Use model default
  if (description.isEmpty) {
    description =
        'Responsible for ${exp.jobTitle} at ${exp.company}'; // Fallback description
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                exp.jobTitle,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          exp.company,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8),
        Text(
          description, // Use the safe description variable
          style: TextStyle(fontSize: 10, height: 1.4),
        ),
        SizedBox(height: 12),
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}

Widget _buildCard10EducationItem(Education edu, bool isMobile) {
  // Handle cases where description might be null or empty
  String description = edu.description; // Use model default
  if (description.isEmpty) {
    description =
        'Completed ${edu.degree} from ${edu.school}'; // Fallback description
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // School/Heading in container with color
        Container(
          height: 40,
          width: double.infinity,
          color: Color(0xffEFEBF6),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              edu.degree,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: "Poppins",
                color: Colors.black,
              ),
            ),
          ),
        ),
        SizedBox(height: 8),

        // Location and date row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.school,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              edu.graduationDate,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),

        // Details
        if (description.isNotEmpty) ...[
          Text(
            description, // Use the safe description variable
            style: TextStyle(fontSize: 12, height: 1.4),
          ),
          SizedBox(height: 12),
        ],
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}

Widget _buildCard10SkillsSection(List<String> skills, bool isMobile) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Technical Skills',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: skills
              .map(
                (item) => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xffEFEBF6),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Color(0xffEFEBF6).withOpacity(0.5),
                    ),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(fontSize: 11, color: Colors.black87),
                  ),
                ),
              )
              .toList(),
        ),
        SizedBox(height: 12),
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}

// ========== HELPER METHODS FOR NEW DESIGNS ==========

// Simple Design Helpers
Widget _buildSimpleContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 16,
    children: contactItems
        .map(
          (item) => Text(
            item,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        )
        .toList(),
  );
}

Widget _buildSimpleSectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  );
}

Widget _buildSimpleEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.degree,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Flexible(
              child: Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
        Expanded(child: Text(edu.school, style: const TextStyle(fontSize: 14))),
      ],
    ),
  );
}

// Professional Design Helpers
Widget _buildProfessionalContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty)
      _buildProfessionalContactItem(Icons.phone, personalInfo.phone),
    if (personalInfo.email.isNotEmpty)
      _buildProfessionalContactItem(Icons.email, personalInfo.email),
    if (personalInfo.linkedIn.isNotEmpty)
      _buildProfessionalContactItem(Icons.link, personalInfo.linkedIn),
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: contactItems,
  );
}

Widget _buildProfessionalContactItem(IconData icon, String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(icon, size: 14, color: Colors.white),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          ),
        ),
      ],
    ),
  );
}

Widget _buildProfessionalSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xff2C3E50),
      ),
    ),
  );
}

Widget _buildProfessionalExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          exp.jobTitle,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(
          '${exp.company} | ${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 11, height: 1.4),
          ),
        ],
      ],
    ),
  );
}

Widget _buildProfessionalEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          edu.degree,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(edu.school, style: const TextStyle(fontSize: 12)),
        if (edu.graduationDate.isNotEmpty)
          Text(
            edu.graduationDate,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
      ],
    ),
  );
}

// Minimalist Design Helpers
Widget _buildMinimalistContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 16,
    children: contactItems
        .map(
          (item) => Text(
            item,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        )
        .toList(),
  );
}

Widget _buildMinimalistSectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w300,
      color: Colors.black,
      letterSpacing: 1.5,
    ),
  );
}

Widget _buildMinimalistExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ],
      ],
    ),
  );
}

Widget _buildMinimalistEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 14)),
      ],
    ),
  );
}

// Technical Design Helpers
Widget _buildTechnicalContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: contactItems
        .map(
          (item) => Text(
            item,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        )
        .toList(),
  );
}

Widget _buildTechnicalSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.only(bottom: 4),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
    ),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xff2C3E50),
      ),
    ),
  );
}

Widget _buildTechnicalExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade200),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 11, height: 1.4),
          ),
        ],
      ],
    ),
  );
}

Widget _buildTechnicalEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.grey.shade50,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          edu.degree,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        Text(edu.school, style: const TextStyle(fontSize: 12)),
        if (edu.graduationDate.isNotEmpty)
          Text(
            edu.graduationDate,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
      ],
    ),
  );
}

// Academic Design Helpers
Widget _buildAcademicContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 16,
    children: contactItems
        .map(
          (item) => Text(
            item,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        )
        .toList(),
  );
}

Widget _buildAcademicSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xff7D3C98),
      ),
    ),
  );
}

Widget _buildAcademicExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            exp.jobTitle,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
        Flexible(
          child: Text(
            '${exp.company} | ${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Expanded(
            child: Text(
              exp.description,
              style: const TextStyle(fontSize: 11, height: 1.4),
            ),
          ),
        ],
      ],
    ),
  );

  //  Container(
  //   margin: const EdgeInsets.only(bottom: 12),
  //   child: Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             exp.jobTitle,
  //             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  //           ),
  //           Text(
  //             '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
  //             style: const TextStyle(fontSize: 12, color: Colors.grey),
  //           ),
  //         ],
  //       ),
  //       Text(
  //         exp.company,
  //         style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
  //       ),
  //       if (exp.description.isNotEmpty) ...[
  //         const SizedBox(height: 8),
  //         Text(
  //           exp.description,
  //           style: const TextStyle(fontSize: 12, height: 1.5),
  //         ),
  //       ],
  //     ],
  //   ),
  // );
}

Widget _buildAcademicEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                edu.degree,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Flexible(
              child: Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
        Expanded(child: Text(edu.school, style: const TextStyle(fontSize: 14))),
      ],
    ),
  );

  //  Container(
  //   margin: const EdgeInsets.only(bottom: 16),
  //   padding: const EdgeInsets.all(12),
  //   decoration: BoxDecoration(
  //     border: Border.all(color: Colors.grey.shade300),
  //     borderRadius: BorderRadius.circular(4),
  //   ),
  //   child: Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         edu.degree,
  //         style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  //       ),
  //       Text(edu.school, style: const TextStyle(fontSize: 14)),
  //       if (edu.graduationDate.isNotEmpty)
  //         Text(
  //           edu.graduationDate,
  //           style: const TextStyle(fontSize: 12, color: Colors.grey),
  //         ),
  //     ],
  //   ),
  // );
}

// Portfolio Design Helpers
Widget _buildPortfolioContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 16,
    children: contactItems
        .map(
          (item) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              item,
              style: const TextStyle(fontSize: 12, color: Colors.blue),
            ),
          ),
        )
        .toList(),
  );
}

Widget _buildPortfolioSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    ),
  );
}

Widget _buildPortfolioExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 14, color: Colors.blue),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 12, height: 1.5),
          ),
        ],
      ],
    ),
  );
}

Widget _buildPortfolioEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          edu.degree,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(edu.school, style: const TextStyle(fontSize: 14)),
        if (edu.graduationDate.isNotEmpty)
          Text(
            edu.graduationDate,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
      ],
    ),
  );
}

// Innovative Design Helpers
Widget _buildInnovativeContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 12,
    runSpacing: 8,
    children: contactItems
        .map(
          (item) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Text(
              item,
              style: TextStyle(fontSize: 11, color: Colors.orange.shade800),
            ),
          ),
        )
        .toList(),
  );
}

Widget _buildInnovativeSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.orange.shade700,
      ),
    ),
  );
}

Widget _buildInnovativeExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.grey.shade50,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                exp.jobTitle,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: TextStyle(fontSize: 10, color: Colors.orange.shade800),
              ),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 11, height: 1.4),
          ),
        ],
      ],
    ),
  );
}

Widget _buildInnovativeSkillsSection(List<String> skills) {
  return Wrap(
    spacing: 8,
    runSpacing: 8,
    children: skills
        .map(
          (skill) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade400, Colors.red.shade400],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              skill,
              style: const TextStyle(fontSize: 11, color: Colors.white),
            ),
          ),
        )
        .toList(),
  );
}

Widget _buildInnovativeEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 12)),
      ],
    ),
  );
}

// Colorful Design Helpers
Widget _buildColorfulContactInfo(
  PersonalInfo personalInfo,
  List<Color> colors,
) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 12,
    runSpacing: 8,
    children: contactItems.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: colors[index % colors.length].withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: colors[index % colors.length].withOpacity(0.3),
          ),
        ),
        child: Text(
          item,
          style: TextStyle(
            fontSize: 11,
            color: colors[index % colors.length],
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }).toList(),
  );
}

Widget _buildColorfulSectionTitle(String title, Color color) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
    ),
  );
}

Widget _buildColorfulExperienceItem(Experience exp, List<Color> colors) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: colors[0].withOpacity(0.05),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: colors[0].withOpacity(0.2)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: colors[1],
              ),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: TextStyle(
            fontSize: 12,
            color: colors[2],
            fontWeight: FontWeight.w500,
          ),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 11, height: 1.4),
          ),
        ],
      ],
    ),
  );
}

Widget _buildColorfulSkillsSection(List<String> skills, List<Color> colors) {
  return Wrap(
    spacing: 8,
    runSpacing: 6,
    children: skills.asMap().entries.map((entry) {
      final index = entry.key;
      final skill = entry.value;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: colors[index % colors.length].withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          skill,
          style: TextStyle(
            fontSize: 11,
            color: colors[index % colors.length],
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }).toList(),
  );
}

Widget _buildColorfulEducationItem(Education edu, List<Color> colors) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: colors[3],
              ),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 12)),
      ],
    ),
  );
}

// Classic Design Helpers
Widget _buildClassicContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 24,
    children: contactItems
        .map(
          (item) => Text(
            item,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        )
        .toList(),
  );
}

Widget _buildClassicSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        fontFamily: 'Georgia',
        color: Colors.black,
      ),
    ),
  );
}

Widget _buildClassicExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
              ),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 12, height: 1.5),
          ),
        ],
      ],
    ),
  );
}

Widget _buildClassicEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
              ),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 14)),
      ],
    ),
  );
}

// Traditional Design Helpers
Widget _buildTraditionalContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Wrap(
    spacing: 12,
    children: contactItems
        .map((item) => Text(item, style: const TextStyle(fontSize: 10)))
        .toList(),
  );
}

Widget _buildTraditionalSectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  );
}

Widget _buildTraditionalExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 9, color: Colors.grey),
            ),
          ],
        ),
        Text(exp.company, style: const TextStyle(fontSize: 10)),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 9, height: 1.3),
          ),
        ],
      ],
    ),
  );
}

Widget _buildTraditionalEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 6),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 9, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 10)),
      ],
    ),
  );
}

Widget _buildTraditionalSkillsSection(List<String> skills) {
  return Wrap(
    spacing: 8,
    runSpacing: 4,
    children: skills
        .map((skill) => Text('• $skill', style: const TextStyle(fontSize: 9)))
        .toList(),
  );
}

// Functional Design Helpers
Widget _buildFunctionalSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.only(bottom: 4),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.grey.shade300, width: 2)),
    ),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xff2C3E50),
      ),
    ),
  );
}

Widget _buildFunctionalSkillsSection(List<String> skills) {
  final half = (skills.length / 2).ceil();
  final firstColumn = skills.sublist(0, half);
  final secondColumn = skills.sublist(half);

  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: firstColumn
              .map(
                (skill) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: const BoxDecoration(
                          color: Color(0xff3498DB),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          skill,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
      const SizedBox(width: 20),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: secondColumn
              .map(
                (skill) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: const BoxDecoration(
                          color: Color(0xff3498DB),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          skill,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    ],
  );
}

Widget _buildFunctionalExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          exp.jobTitle,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(
          '${exp.company} | ${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 11, height: 1.4),
          ),
        ],
      ],
    ),
  );
}

Widget _buildFunctionalEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          edu.degree,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        Text(edu.school, style: const TextStyle(fontSize: 12)),
        if (edu.graduationDate.isNotEmpty)
          Text(
            edu.graduationDate,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
      ],
    ),
  );
}

// Hybrid Design Helpers
Widget _buildHybridContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: contactItems
        .map(
          (item) => Text(
            item,
            style: const TextStyle(fontSize: 9, color: Colors.grey),
          ),
        )
        .toList(),
  );
}

Widget _buildHybridSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Color(0xff2C3E50),
      ),
    ),
  );
}

Widget _buildHybridSkillsSection(List<String> skills) {
  return Wrap(
    spacing: 6,
    runSpacing: 4,
    children: skills
        .map(
          (skill) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xff3498DB).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(skill, style: const TextStyle(fontSize: 10)),
          ),
        )
        .toList(),
  );
}

Widget _buildHybridExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        Text(
          exp.company,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 10, height: 1.4),
          ),
        ],
      ],
    ),
  );
}

Widget _buildHybridEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 11)),
      ],
    ),
  );
}

// Visual Design Helpers
Widget _buildVisualContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty)
      _buildVisualContactItem(Icons.phone, personalInfo.phone),
    if (personalInfo.email.isNotEmpty)
      _buildVisualContactItem(Icons.email, personalInfo.email),
    if (personalInfo.linkedIn.isNotEmpty)
      _buildVisualContactItem(Icons.link, personalInfo.linkedIn),
  ];

  return Wrap(spacing: 16, children: contactItems);
}

Widget _buildVisualContactItem(IconData icon, String text) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: const Color(0xff8E44AD)),
      const SizedBox(width: 4),
      Text(text, style: const TextStyle(fontSize: 11)),
    ],
  );
}

Widget _buildVisualSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Container(
          width: 4,
          height: 16,
          color: const Color(0xff8E44AD),
          margin: const EdgeInsets.only(right: 8),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xff8E44AD),
          ),
        ),
      ],
    ),
  );
}

Widget _buildVisualSkillsSection(List<String> skills) {
  return Column(
    children: skills
        .map(
          (skill) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(skill, style: const TextStyle(fontSize: 12)),
                ),
                Expanded(
                  flex: 3,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          width:
                              (skills.indexOf(skill) + 1) / skills.length * 100,
                          decoration: BoxDecoration(
                            color: const Color(0xff8E44AD),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        .toList(),
  );
}

Widget _buildVisualExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(top: 6, right: 12),
          decoration: const BoxDecoration(
            color: Color(0xff8E44AD),
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    exp.jobTitle,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
              Text(
                exp.company,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              if (exp.description.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  exp.description,
                  style: const TextStyle(fontSize: 11, height: 1.4),
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildVisualEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(top: 6, right: 12),
          decoration: const BoxDecoration(
            color: Color(0xff8E44AD),
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                edu.degree,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(edu.school, style: const TextStyle(fontSize: 12)),
              if (edu.graduationDate.isNotEmpty)
                Text(
                  edu.graduationDate,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

// Compact Design Helpers
Widget _buildCompactContactInfo(PersonalInfo personalInfo) {
  final contactItems = [
    if (personalInfo.phone.isNotEmpty) personalInfo.phone,
    if (personalInfo.email.isNotEmpty) personalInfo.email,
    if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: contactItems
        .map((item) => Text(item, style: const TextStyle(fontSize: 8)))
        .toList(),
  );
}

Widget _buildCompactSectionTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 4),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    ),
  );
}

Widget _buildCompactExperienceItem(Experience exp) {
  return Container(
    margin: const EdgeInsets.only(bottom: 6),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              exp.jobTitle,
              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: const TextStyle(fontSize: 7, color: Colors.grey),
            ),
          ],
        ),
        Text(exp.company, style: const TextStyle(fontSize: 8)),
        if (exp.description.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            exp.description,
            style: const TextStyle(fontSize: 7, height: 1.2),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    ),
  );
}

Widget _buildCompactEducationItem(Education edu) {
  return Container(
    margin: const EdgeInsets.only(bottom: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.degree,
              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
            ),
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 7, color: Colors.grey),
            ),
          ],
        ),
        Text(edu.school, style: const TextStyle(fontSize: 8)),
      ],
    ),
  );
}

// ========== PERSONAL INFO TAB ==========

class PersonalInfoTab extends StatefulWidget {
  final PersonalInfo personalInfo;
  final Function(PersonalInfo) onPersonalInfoUpdated;
  final bool isSmallMobile;
  final ScrollController? parentScrollController;

  const PersonalInfoTab({
    super.key,
    required this.personalInfo,
    required this.onPersonalInfoUpdated,
    required this.isSmallMobile,
    this.parentScrollController,
  });

  @override
  State<PersonalInfoTab> createState() => _PersonalInfoTabState();
}

class _PersonalInfoTabState extends State<PersonalInfoTab> {
  late final ScrollController _innerScrollController;
  late TextEditingController _fullNameController;
  late TextEditingController _jobTitleController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _locationController;
  late TextEditingController _websiteController;
  late TextEditingController _linkedInController;
  late TextEditingController _summaryController;

  late List<FocusNode> _focusNodes;
  PersonalInfo? _lastKnownInfo;
  Timer? _debounceTimer;
  String? _phoneCompleteNumber;

  Uint8List? _profileImageBytes;
  late bool _isBulletFormat;
  String? _selectedImagePath;

  bool _isImageUpdate = false;
  bool _imageLoaded = false; // NEW: flag to prevent double loading

  @override
  void initState() {
    super.initState();
    print('🔵 initState called');
    _initializeControllers();
    _innerScrollController = ScrollController();
    _lastKnownInfo = widget.personalInfo;

    // Load image only once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_imageLoaded) {
        _loadSavedProfileImage();
      }
    });
  }

  void _initializeControllers() {
    print('🔵 Initializing controllers with: ${widget.personalInfo.fullName}');
    _fullNameController = TextEditingController(
      text: widget.personalInfo.fullName,
    );
    _jobTitleController = TextEditingController(text: widget.personalInfo.info);
    _emailController = TextEditingController(text: widget.personalInfo.email);
    _phoneController = TextEditingController(text: widget.personalInfo.phone);
    _locationController = TextEditingController(
      text: widget.personalInfo.location,
    );
    _websiteController = TextEditingController(
      text: widget.personalInfo.website,
    );
    _linkedInController = TextEditingController(
      text: widget.personalInfo.linkedIn,
    );
    _summaryController = TextEditingController(
      text: widget.personalInfo.professionalSummary,
    );
    _isBulletFormat = widget.personalInfo.isBulletFormat;

    _focusNodes = List.generate(8, (_) => FocusNode());

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _fullNameController.addListener(_onTextChanged);
    _jobTitleController.addListener(_onTextChanged);
    _emailController.addListener(_onTextChanged);
    _phoneController.addListener(_onTextChanged);
    _locationController.addListener(_onTextChanged);
    _websiteController.addListener(_onTextChanged);
    _linkedInController.addListener(_onTextChanged);
    _summaryController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (_isImageUpdate) {
      print('🟡 Skipping text change listener (image update)');
      _isImageUpdate = false;
      return;
    }
    print('🟢 Text changed, scheduling debounced update');
    _debouncedUpdate();
  }

  void _debouncedUpdate() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      print('🟢 Debounced update executing');
      _updatePersonalInfo();
    });
  }

  void _updateInfoImmediate() {
    _debounceTimer?.cancel();
    _updatePersonalInfo();
  }

  void _updatePersonalInfo() {
    print('🟢 _updatePersonalInfo called');

    final newInfo = PersonalInfo(
      fullName: _fullNameController.text,
      info: _jobTitleController.text,
      email: _emailController.text,
      phone: _phoneCompleteNumber != null && _phoneCompleteNumber!.isNotEmpty
          ? _phoneCompleteNumber!
          : _phoneController.text,
      location: _locationController.text,
      website: _websiteController.text,
      linkedIn: _linkedInController.text,
      professionalSummary: _summaryController.text,
      profileImage: _selectedImagePath,
      profileImageBytes: _profileImageBytes,
      isBulletFormat: _isBulletFormat,
    );

    if (newInfo != _lastKnownInfo) {
      print('✅ Info changed, updating parent');
      _lastKnownInfo = newInfo;

      widget.onPersonalInfoUpdated(newInfo);

      try {
        final controller = Provider.of<ResumeController>(
          context,
          listen: false,
        );
        controller.previewUpdatePersonalInfo(newInfo);
      } catch (e) {
        print('❌ Controller update failed: $e');
      }
    }
  }

  void _forceUpdateWithImage() {
    print('🔴 FORCE UPDATE WITH IMAGE CALLED');

    final updatedInfo = PersonalInfo(
      fullName: _fullNameController.text,
      info: _jobTitleController.text,
      email: _emailController.text,
      phone: _phoneCompleteNumber?.isNotEmpty == true
          ? _phoneCompleteNumber!
          : _phoneController.text,
      location: _locationController.text,
      website: _websiteController.text,
      linkedIn: _linkedInController.text,
      professionalSummary: _summaryController.text,
      profileImage: _selectedImagePath,
      profileImageBytes: _profileImageBytes,
      isBulletFormat: _isBulletFormat,
    );

    _lastKnownInfo = updatedInfo;

    // Update parent
    widget.onPersonalInfoUpdated(updatedInfo);

    // Update controller
    try {
      final controller = Provider.of<ResumeController>(context, listen: false);
      controller.previewUpdatePersonalInfo(updatedInfo);
    } catch (e) {
      print('❌ Controller update failed: $e');
    }

    // Force local rebuild
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(PersonalInfoTab oldWidget) {
    super.didUpdateWidget(oldWidget);

    final hasFocus = _focusNodes.any((node) => node.hasFocus);

    if (!hasFocus && widget.personalInfo != _lastKnownInfo) {
      void updateIfChanged(TextEditingController controller, String? newText) {
        if (controller.text != (newText ?? '')) {
          controller.text = newText ?? '';
        }
      }

      updateIfChanged(_fullNameController, widget.personalInfo.fullName);
      updateIfChanged(_jobTitleController, widget.personalInfo.info);
      updateIfChanged(_emailController, widget.personalInfo.email);
      updateIfChanged(_phoneController, widget.personalInfo.phone);
      updateIfChanged(_locationController, widget.personalInfo.location);
      updateIfChanged(_websiteController, widget.personalInfo.website);
      updateIfChanged(_linkedInController, widget.personalInfo.linkedIn);
      updateIfChanged(
        _summaryController,
        widget.personalInfo.professionalSummary,
      );
      _isBulletFormat = widget.personalInfo.isBulletFormat;

      _lastKnownInfo = widget.personalInfo;
    }
  }

  Future<void> _pickImageFromGallery() async {
    print('📸 Picking image from gallery');
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        final resizedBytes = await _resizeImage(bytes, maxWidth: 400);
        final savedPath = await _saveImageFile(resizedBytes);

        if (!mounted) return;

        setState(() {
          _profileImageBytes = resizedBytes;
          _selectedImagePath = savedPath ?? image.path;
        });

        _isImageUpdate = true;
        _forceUpdateWithImage();
      }
    } catch (e) {
      print('❌ Error picking image: $e');
      _showErrorSnackbar('Failed to pick image: $e');
    }
  }

  Future<void> _takePhotoWithCamera() async {
    print('📸 Taking photo with camera');
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        final resizedBytes = await _resizeImage(bytes, maxWidth: 400);
        final savedPath = await _saveImageFile(resizedBytes);

        if (!mounted) return;

        setState(() {
          _profileImageBytes = resizedBytes;
          _selectedImagePath = savedPath ?? image.path;
        });

        _isImageUpdate = true;
        _forceUpdateWithImage();
      }
    } catch (e) {
      print('❌ Error taking photo: $e');
      _showErrorSnackbar('Failed to capture image: $e');
    }
  }

  Future<Uint8List> _resizeImage(Uint8List bytes, {int maxWidth = 400}) async {
    try {
      final img.Image? originalImage = img.decodeImage(bytes);
      if (originalImage == null) return bytes;

      final int originalWidth = originalImage.width;
      final int originalHeight = originalImage.height;

      if (originalWidth <= maxWidth) return bytes;

      final double ratio = maxWidth / originalWidth;
      final int newHeight = (originalHeight * ratio).round();

      final img.Image resizedImage = img.copyResize(
        originalImage,
        width: maxWidth,
        height: newHeight,
      );

      final List<int> jpegData = img.encodeJpg(resizedImage, quality: 85);
      return Uint8List.fromList(jpegData);
    } catch (e) {
      print('Error resizing image: $e');
      return bytes;
    }
  }

  void _removeProfileImage() {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final maxWidth = math.min(
          MediaQuery.of(ctx).size.width * 0.92,
          AppDialogTheme.maxWidth,
        );
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Stack(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Profile Image',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text('Choose an action for your profile image'),
                      const SizedBox(height: 16),

                      // Full-width buttons for better mobile layout
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6900),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            _showImageSourceDialog();
                          },
                          child: const Text('Change Image'),
                        ),
                      ),
                      const SizedBox(height: 8),

                      if (_profileImageBytes != null) ...[
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFB8C00),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () async {
                              Navigator.of(ctx).pop();
                              final cropped = await _openImageCropper(
                                _profileImageBytes!,
                              );
                              if (cropped != null) {
                                if (!mounted) return;
                                final savedPath = await _saveImageFile(cropped);
                                if (!mounted) return;
                                setState(() {
                                  _profileImageBytes = cropped;
                                  _selectedImagePath = savedPath;
                                });
                                _isImageUpdate = true;
                                _forceUpdateWithImage();
                              }
                            },
                            child: const Text('Crop Image'),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            try {
                              final prefs =
                                  await SharedPreferences.getInstance();
                              await prefs.remove('profile_image_base64');
                              await prefs.remove('profile_image_path');
                            } catch (_) {}
                            if (mounted) {
                              setState(() {
                                _profileImageBytes = null;
                                _selectedImagePath = null;
                              });
                              _isImageUpdate = true;
                              _forceUpdateWithImage();
                            }
                            Navigator.of(ctx).pop();
                          },
                          child: const Text('Remove Image'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                right: 0,
                child: GestureDetector(
                  onTap: () => Navigator.of(ctx).pop(),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4),
                      ],
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 20,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _showImageSourceDialog() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                _buildImageSourceOption(
                  icon: Icons.photo_library,
                  title: 'Gallery',
                  onTap: () {
                    Navigator.of(context).pop();
                    _pickImageFromGallery();
                  },
                ),
                const SizedBox(height: 16),
                _buildImageSourceOption(
                  icon: Icons.camera_alt,
                  title: 'Camera',
                  onTap: () {
                    Navigator.of(context).pop();
                    _takePhotoWithCamera();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<Uint8List?> _openImageCropper(Uint8List imageBytes) async {
    try {
      final result = await Navigator.of(context).push<Uint8List?>(
        MaterialPageRoute(
          builder: (_) => CropperScreen(imageBytes: imageBytes),
        ),
      );
      return result;
    } catch (e) {
      _showErrorSnackbar('Failed to open cropper: $e');
      return null;
    }
  }

  Widget _buildImageSourceOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xffff6900), size: 24),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> _saveImageFile(Uint8List bytes) async {
    try {
      await _persistImageToPrefs(bytes);

      if (kIsWeb) return null;

      final dir = await getApplicationDocumentsDirectory();
      final filename =
          'profile_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final file = File('${dir.path}${Platform.pathSeparator}$filename');
      await file.writeAsBytes(bytes, flush: true);

      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('profile_image_path', file.path);
      } catch (_) {}

      return file.path;
    } catch (e) {
      debugPrint('Failed to save profile image file: $e');
      return null;
    }
  }

  Future<void> _loadSavedProfileImage() async {
    if (_imageLoaded) {
      print('🟠 Image already loaded, skipping');
      return;
    }

    print('🟠 Loading saved profile image');
    try {
      // Try model path first
      if (widget.personalInfo.profileImageBytes != null) {
        print('🟠 Loading from profileImageBytes');
        if (mounted) {
          setState(() {
            _profileImageBytes = widget.personalInfo.profileImageBytes;
            _selectedImagePath = widget.personalInfo.profileImage;
          });
          _imageLoaded = true;
          _forceUpdateWithImage();
        }
        return;
      }

      final path = widget.personalInfo.profileImage;
      if (path != null && path.isNotEmpty && !kIsWeb) {
        final f = File(path);
        if (await f.exists()) {
          final bytes = await f.readAsBytes();
          if (mounted) {
            setState(() {
              _profileImageBytes = bytes;
              _selectedImagePath = path;
            });
            _imageLoaded = true;
            _forceUpdateWithImage();
          }
          return;
        }
      }

      // Try SharedPreferences
      try {
        final prefs = await SharedPreferences.getInstance();
        final b64 = prefs.getString('profile_image_base64');
        if (b64 != null && b64.isNotEmpty) {
          final bytes = base64Decode(b64);
          if (mounted) {
            setState(() {
              _profileImageBytes = bytes;
              _selectedImagePath = null;
            });
            _imageLoaded = true;
            _forceUpdateWithImage();
          }
          return;
        }
      } catch (e) {
        debugPrint('Prefs fallback failed: $e');
      }
    } catch (e) {
      debugPrint('Failed to load saved profile image: $e');
    }
  }

  Future<void> _persistImageToPrefs(Uint8List bytes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final b64 = base64Encode(bytes);
      await prefs.setString('profile_image_base64', b64);
    } catch (e) {
      debugPrint('Failed to persist image to prefs: $e');
    }
  }

  Widget _buildFormatOption({
    required bool isSelected,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xffff6900).withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? const Color(0xffff6900) : Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 14,
              color: isSelected ? const Color(0xffff6900) : Colors.grey,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? const Color(0xffff6900) : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    try {
      _innerScrollController.dispose();
    } catch (_) {}
    _fullNameController.dispose();
    _jobTitleController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _websiteController.dispose();
    _linkedInController.dispose();
    _summaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ScrollPhysics mobilePhysics = kIsWeb
        ? const BouncingScrollPhysics()
        : (Platform.isAndroid
              ? const ClampingScrollPhysics()
              : const BouncingScrollPhysics());

    return SingleChildScrollView(
      controller: _innerScrollController,
      physics: mobilePhysics,
      child: Padding(
        padding: widget.isSmallMobile
            ? const EdgeInsets.all(8.0)
            : const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfilePictureSection(),
            const SizedBox(height: 24),

            _buildTextField(
              controller: _fullNameController,
              focusNode: _focusNodes[0],
              label: "Full Name",
              hint: "John Doe",
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              controller: _jobTitleController,
              focusNode: _focusNodes[1],
              label: "Job Title",
              hint: "Software Engineer",
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              controller: _emailController,
              focusNode: _focusNodes[2],
              label: "Email",
              hint: "john@example.com",
              keyboardType: TextInputType.emailAddress,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),

            _buildPhoneField(),
            const SizedBox(height: 12),

            _buildTextField(
              controller: _locationController,
              focusNode: _focusNodes[4],
              label: "Location",
              hint: "New York, NY",
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              controller: _websiteController,
              focusNode: _focusNodes[5],
              label: "Website",
              hint: "https://johndoe.com",
              keyboardType: TextInputType.url,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              controller: _linkedInController,
              focusNode: _focusNodes[6],
              label: "LinkedIn",
              hint: "linkedin.com/in/johndoe",
              keyboardType: TextInputType.url,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              controller: _summaryController,
              focusNode: _focusNodes[7],
              label: "Professional Summary",
              hint: "Briefly describe your professional background...",
              maxLines: 4,
              isSmallMobile: widget.isSmallMobile,
              trailingLabel: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildFormatOption(
                    isSelected: !_isBulletFormat,
                    icon: Icons.segment,
                    label: "Paragraph",
                    onTap: () {
                      setState(() => _isBulletFormat = false);
                      _updateInfoImmediate();
                      _debouncedUpdate();
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildFormatOption(
                    isSelected: _isBulletFormat,
                    icon: Icons.format_list_bulleted,
                    label: "Bullets",
                    onTap: () {
                      setState(() => _isBulletFormat = true);
                      _updateInfoImmediate();
                      _debouncedUpdate();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePictureSection() {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  if (_selectedImagePath != null ||
                      _profileImageBytes != null) {
                    _removeProfileImage();
                  } else {
                    _showImageSourceDialog();
                  }
                },
                child: Container(
                  width: widget.isSmallMobile ? 120 : 150,
                  height: widget.isSmallMobile ? 120 : 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xffff6900),
                      width: 3,
                    ),
                  ),
                  child: ClipOval(child: _getProfileImageWidget()),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    color: const Color(0xffff6900),
                    onPressed: () {
                      if (_selectedImagePath != null ||
                          _profileImageBytes != null) {
                        _removeProfileImage();
                      } else {
                        _showImageSourceDialog();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Recommended: Square image, min. 400x400 pixels',
            style: TextStyle(
              fontSize: widget.isSmallMobile ? 11 : 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _getProfileImageWidget() {
    if (_profileImageBytes != null) {
      return Image.memory(
        _profileImageBytes!,
        fit: BoxFit.cover,
        width: widget.isSmallMobile ? 120 : 150,
        height: widget.isSmallMobile ? 120 : 150,
      );
    } else if (widget.personalInfo.profileImage != null) {
      try {
        return Image.file(
          File(widget.personalInfo.profileImage!),
          fit: BoxFit.cover,
          width: widget.isSmallMobile ? 120 : 150,
          height: widget.isSmallMobile ? 120 : 150,
          errorBuilder: (context, error, stackTrace) {
            return _buildPlaceholderIcon();
          },
        );
      } catch (e) {
        return _buildPlaceholderIcon();
      }
    } else {
      return _buildPlaceholderIcon();
    }
  }

  Widget _buildPlaceholderIcon() {
    return Container(
      color: Colors.grey[200],
      child: Icon(
        Icons.person,
        size: widget.isSmallMobile ? 60 : 80,
        color: Colors.grey[400],
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Phone",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: widget.isSmallMobile ? 13 : 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '*',
              style: TextStyle(
                color: Colors.red,
                fontSize: widget.isSmallMobile ? 14 : 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: Theme.of(
                context,
              ).colorScheme.copyWith(primary: const Color(0xffFF6500)),
            ),
            child: IntlPhoneField(
              controller: _phoneController,
              focusNode: _focusNodes[3],
              keyboardType: TextInputType.phone,
              initialCountryCode: 'US',
              onChanged: (phone) {
                _phoneCompleteNumber = phone.completeNumber;
                _isImageUpdate = true;
                _forceUpdateWithImage();
              },
              decoration: InputDecoration(
                hintText: "+1 (555) 123-4567",
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xfff9fafb),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xffFF6500),
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: widget.isSmallMobile ? 12 : 16,
                  vertical: widget.isSmallMobile ? 6 : 10,
                ),
              ),
            ),
          ),
        ),
        _fieldError(_phoneController, "Phone", widget.isSmallMobile),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required bool isSmallMobile,
    Widget? trailingLabel,
  }) {
    final lower = label.toLowerCase();
    final isEmail = lower.contains('email');
    final isName = lower.contains('name');
    final isNumber =
        lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('number') ||
        lower.contains('contact');
    final isDate = lower.contains('date');
    final isWebsite = lower.contains('website');
    final isLinkedIn = lower.contains('linkedin');
    final isLocation = lower.contains('location');
    final isJobTitle = lower.contains('job') || lower.contains('title');
    final isSummary =
        lower.contains('summary') || lower.contains('professional');

    List<TextInputFormatter> inputFormatters = [];
    TextInputType effectiveKeyboard = keyboardType;
    bool readOnly = false;

    if (maxLines > 1) {
      effectiveKeyboard = TextInputType.multiline;
    }

    if (isNumber) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\+\-\(\)]')),
      ];
      effectiveKeyboard = TextInputType.phone;
    } else if (isName) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z\s\.\-']")),
      ];
    } else if (isJobTitle) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\-&.,/()]")),
      ];
    } else if (isLocation) {
      // Allow Unicode letters and digits, plus spaces, commas, hyphens and dots
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[\p{L}0-9\s,\-\.]", unicode: true),
        ),
      ];
    } else if (isEmail) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._%+\-@]')),
      ];
      effectiveKeyboard = TextInputType.emailAddress;
    } else if (isWebsite) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[a-zA-Z0-9\-._~:/?#\[\]@!$&'()*+,;=%]"),
        ),
      ];
      effectiveKeyboard = TextInputType.url;
    } else if (isLinkedIn) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[a-zA-Z0-9\-._~:/?#\[\]@!$&'()*+,;=%]"),
        ),
      ];
      effectiveKeyboard = TextInputType.url;
    } else if (isSummary) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r'''[a-zA-Z0-9\s,.!?;:'"\-()&•\*\n]'''),
        ),
      ];
    } else if (isDate) {
      readOnly = true;
    }

    final bool showAsterisk = !(isWebsite || isLinkedIn);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: isSmallMobile ? 13 : 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 6),
            if (showAsterisk)
              Text(
                '*',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: isSmallMobile ? 14 : 16,
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            maxLength: _maxLengthFor(label, maxLines),
            keyboardType: effectiveKeyboard,
            inputFormatters: [
              ...inputFormatters,
              LengthLimitingTextInputFormatter(_maxLengthFor(label, maxLines)),
            ],
            readOnly: readOnly,
            onChanged: (_) {},
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
        _fieldError(controller, label, isSmallMobile, maxLines: maxLines),
      ],
    );
  }
} // ========== EXPERIENCE TAB ==========

class ExperienceTab extends StatefulWidget {
  final List<Experience> experiences;
  final Function(Experience) onExperienceAdded;
  final Function(int, Experience) onExperienceUpdated;
  final Function(int) onExperienceRemoved;
  final Function(int, int)? onExperienceReordered;
  final bool isSmallMobile;

  const ExperienceTab({
    super.key,
    required this.experiences,
    required this.onExperienceAdded,
    required this.onExperienceUpdated,
    required this.onExperienceRemoved,
    this.onExperienceReordered,
    required this.isSmallMobile,
  });

  @override
  State<ExperienceTab> createState() => _ExperienceTabState();
}

class _ExperienceTabState extends State<ExperienceTab> {
  final List<int> _entryIds = [];
  int _nextEntryId = 0;
  final Set<int> _expandedEntries = {}; // Track which entries are expanded

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.experiences.length; i++) {
      _entryIds.add(_nextEntryId++);
    }
  }

  @override
  void didUpdateWidget(covariant ExperienceTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.experiences.length > _entryIds.length) {
      for (var i = _entryIds.length; i < widget.experiences.length; i++) {
        _entryIds.add(_nextEntryId++);
      }
    } else if (widget.experiences.length < _entryIds.length) {
      _entryIds.removeRange(widget.experiences.length, _entryIds.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Work Experience",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Prevent adding a new blank experience if the last entry has empty required fields
                  if (widget.experiences.isNotEmpty) {
                    final last = widget.experiences.last;
                    if ((last.jobTitle ?? '').trim().isEmpty ||
                        (last.company ?? '').trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please fill required fields (Job Title, Company) before adding a new experience.',
                          ),
                        ),
                      );
                      return;
                    }
                  }
                  // Collapse any expanded entries before adding a new one so toggles close automatically
                  if (_expandedEntries.isNotEmpty) {
                    setState(() {
                      _expandedEntries.clear();
                    });
                  }
                  widget.onExperienceAdded(Experience());
                },
                icon: Icon(
                  Icons.add,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffFF6500),
                ),
                tooltip: 'Add Experience',
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.experiences.isEmpty
              ? _buildEmptyState()
              : Padding(
                  padding: EdgeInsets.only(
                    bottom: 0,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  child: DragAndDropLists(
                    itemDragOnLongPress: false,
                    itemDragHandle: _expandedEntries.isEmpty
                        ? DragHandle(
                            verticalAlignment: DragHandleVerticalAlignment.top,
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 6,
                                right: 6,
                                top: widget.isSmallMobile ? 20 : 28,
                              ),
                              child: Transform.translate(
                                offset: const Offset(0, 0),
                                child: Icon(
                                  Icons.drag_indicator,
                                  color: Colors.grey.shade400,
                                  size: widget.isSmallMobile ? 20 : 24,
                                ),
                              ),
                            ),
                          )
                        : DragHandle(
                            child: const SizedBox.shrink(),
                          ), // Hide when any entry is expanded
                    itemDecorationWhileDragging: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    lastItemTargetHeight: 0,
                    addLastItemTargetHeightToTop: false,
                    lastListTargetSize: 0,

                    children: [
                      DragAndDropList(
                        children: List.generate(widget.experiences.length, (
                          index,
                        ) {
                          final entryId = _entryIds[index];
                          return DragAndDropItem(
                            child: ExperienceEntry(
                              key: ValueKey('experience_id_$entryId'),
                              experience: widget.experiences[index],
                              expanded: _expandedEntries.contains(entryId),
                              onUpdated: (experience) =>
                                  widget.onExperienceUpdated(index, experience),
                              onRemoved: () =>
                                  widget.onExperienceRemoved(index),
                              isSmallMobile: widget.isSmallMobile,
                              onExpandChanged: (isExpanded) {
                                setState(() {
                                  if (isExpanded) {
                                    _expandedEntries.add(entryId);
                                  } else {
                                    _expandedEntries.remove(entryId);
                                  }
                                });
                              },
                            ),
                          );
                        }),
                      ),
                    ],
                    onItemReorder:
                        (
                          int oldItemIndex,
                          int oldListIndex,
                          int newItemIndex,
                          int newListIndex,
                        ) {
                          final id = _entryIds.removeAt(oldItemIndex);
                          final insertIndex = newItemIndex > oldItemIndex
                              ? newItemIndex - 1
                              : newItemIndex;
                          _entryIds.insert(insertIndex, id);
                          setState(() {});
                          widget.onExperienceReordered?.call(
                            oldItemIndex,
                            newItemIndex,
                          );
                        },
                    onListReorder: (int oldListIndex, int newListIndex) {},
                    listPadding: EdgeInsets.zero,
                    itemDivider: const Divider(
                      height: 8,
                      color: Colors.transparent,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.work_outline,
              size: widget.isSmallMobile ? 40 : 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              "No experience added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Experience' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExperienceEntry extends StatefulWidget {
  final Experience experience;
  final Function(Experience) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;
  final Function(bool)? onExpandChanged;
  final bool expanded;

  const ExperienceEntry({
    super.key,
    required this.experience,
    required this.onUpdated,
    required this.onRemoved,
    required this.isSmallMobile,
    this.onExpandChanged,
    this.expanded = false,
  });

  @override
  State<ExperienceEntry> createState() => _ExperienceEntryState();
}

class _ExperienceEntryState extends State<ExperienceEntry> {
  late TextEditingController _jobTitleController;
  late TextEditingController _companyController;
  late TextEditingController _locationController;
  late TextEditingController _startDateController;
  late TextEditingController _endDateController;
  late TextEditingController _descriptionController;

  late List<FocusNode> _focusNodes;
  Experience? _lastKnownExperience;
  Timer? _debounceTimer;
  bool _expanded = false;
  late bool _isBulletFormat;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _lastKnownExperience = widget.experience;
    _expanded = widget.expanded;
  }

  void _initializeControllers() {
    _jobTitleController = TextEditingController(
      text: widget.experience.jobTitle,
    );
    _companyController = TextEditingController(text: widget.experience.company);
    _locationController = TextEditingController(
      text: widget.experience.location,
    );
    _startDateController = TextEditingController(
      text: widget.experience.startDate,
    );
    _endDateController = TextEditingController(text: widget.experience.endDate);
    _descriptionController = TextEditingController(
      text: widget.experience.description,
    );
    _isBulletFormat = widget.experience.isBulletFormat;

    _focusNodes = List.generate(6, (_) => FocusNode());

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _jobTitleController.addListener(() {
      _updateExperienceImmediate();
      _debouncedUpdate();
    });
    _companyController.addListener(() {
      _updateExperienceImmediate();
      _debouncedUpdate();
    });
    _locationController.addListener(() {
      _updateExperienceImmediate();
      _debouncedUpdate();
    });
    _startDateController.addListener(() {
      _updateExperienceImmediate();
      _debouncedUpdate();
    });
    _endDateController.addListener(() {
      _updateExperienceImmediate();
      _debouncedUpdate();
    });
    _descriptionController.addListener(() {
      _updateExperienceImmediate();
      _debouncedUpdate();
    });
  }

  void _updateExperienceImmediate() {
    final previewExp = Experience(
      jobTitle: _jobTitleController.text,
      company: _companyController.text,
      location: _locationController.text,
      startDate: _startDateController.text,
      endDate: _endDateController.text,
      description: _descriptionController.text,
      isBulletFormat: _isBulletFormat,
    );
    // Only send immediate preview updates when the user has entered at least
    // one non-empty field; otherwise avoid showing an empty entry in preview.
    final hasAny =
        previewExp.jobTitle.trim().isNotEmpty ||
        previewExp.company.trim().isNotEmpty ||
        previewExp.location.trim().isNotEmpty ||
        previewExp.startDate.trim().isNotEmpty ||
        previewExp.endDate.trim().isNotEmpty ||
        previewExp.description.trim().isNotEmpty;
    if (hasAny) {
      widget.onUpdated(previewExp);
    }
  }

  void _debouncedUpdate() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 300),
      _updateExperience,
    );
  }

  void _updateExperience() {
    final newExperience = Experience(
      jobTitle: _jobTitleController.text,
      company: _companyController.text,
      location: _locationController.text,
      startDate: _startDateController.text,
      endDate: _endDateController.text,
      description: _descriptionController.text,
      isBulletFormat: _isBulletFormat,
    );

    if (newExperience != _lastKnownExperience) {
      _lastKnownExperience = newExperience;
      widget.onUpdated(newExperience);
      if (mounted) setState(() {});
    }
  }

  @override
  void didUpdateWidget(ExperienceEntry oldWidget) {
    super.didUpdateWidget(oldWidget);

    final hasFocus = _focusNodes.any((node) => node.hasFocus);

    // Sync expansion state from parent
    if (widget.expanded != _expanded) {
      setState(() {
        _expanded = widget.expanded;
      });
    }

    if (!hasFocus && widget.experience != _lastKnownExperience) {
      _updateControllersFromParent();
    }
  }

  void _updateControllersFromParent() {
    void updateIfChanged(TextEditingController controller, String newText) {
      if (controller.text != newText) {
        controller.text = newText;
      }
    }

    updateIfChanged(_jobTitleController, widget.experience.jobTitle);
    updateIfChanged(_companyController, widget.experience.company);
    updateIfChanged(_locationController, widget.experience.location);
    updateIfChanged(_startDateController, widget.experience.startDate);
    updateIfChanged(_endDateController, widget.experience.endDate);
    updateIfChanged(_descriptionController, widget.experience.description);
    _isBulletFormat = widget.experience.isBulletFormat;

    _lastKnownExperience = widget.experience;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    _jobTitleController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 0),
      child: Container(
        width: double.infinity,
        // constraints: BoxConstraints(
        //   minHeight: _expanded ? (widget.isSmallMobile ? 140 : 320) : 64,
        // ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(20.0),
          child: GestureDetector(
            onLongPress: () {
              // Collapse before drag starts
              if (_expanded) {
                setState(() => _expanded = false);
                // unfocus any focused field
                for (var node in _focusNodes) {
                  if (node.hasFocus) node.unfocus();
                }
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _jobTitleController.text.trim().isNotEmpty
                            ? _jobTitleController.text.trim()
                            : (widget.experience.jobTitle.trim().isNotEmpty
                                  ? widget.experience.jobTitle.trim()
                                  : "Experience Entry"),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: widget.isSmallMobile ? 14 : 17,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => _expanded = !_expanded);
                        widget.onExpandChanged?.call(_expanded);
                        if (!_expanded) {
                          for (var node in _focusNodes) {
                            if (node.hasFocus) node.unfocus();
                          }
                        }
                      },
                      icon: Icon(
                        _expanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: widget.isSmallMobile ? 20 : 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final confirmed = await showDeleteConfirmationDialog(
                          context,
                        );
                        if (confirmed == true) {
                          widget.onRemoved();
                        }
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        size: widget.isSmallMobile ? 20 : 24,
                        color: const Color(0xffff6900),
                      ),
                      tooltip: "Delete Entry",
                    ),
                  ],
                ),
                if (_expanded) ...[
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _jobTitleController,
                    focusNode: _focusNodes[0],
                    label: "Job Title",
                    hint: "Software Engineer",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _companyController,
                    focusNode: _focusNodes[1],
                    label: "Company",
                    hint: "Tech Corp",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _locationController,
                    focusNode: _focusNodes[2],
                    label: "Location",
                    hint: "San Francisco, CA",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _startDateController,
                    focusNode: _focusNodes[3],
                    label: "Start Date",
                    hint: "Jan 2022",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _endDateController,
                    focusNode: _focusNodes[4],
                    label: "End Date",
                    hint: "Present",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  _dateRangeError(
                    _startDateController,
                    _endDateController,
                    widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _descriptionController,
                    focusNode: _focusNodes[5],
                    label: "Description",
                    hint: "Describe your responsibilities and achievements...",
                    maxLines: 4,
                    isSmallMobile: widget.isSmallMobile,
                    trailingLabel: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildFormatOption(
                          isSelected: !_isBulletFormat,
                          icon: Icons.segment,
                          label: "Paragraph",
                          onTap: () {
                            setState(() => _isBulletFormat = false);
                            _updateExperienceImmediate();
                            _debouncedUpdate();
                          },
                        ),
                        const SizedBox(width: 8),
                        _buildFormatOption(
                          isSelected: _isBulletFormat,
                          icon: Icons.format_list_bulleted,
                          label: "Bullets",
                          onTap: () {
                            setState(() => _isBulletFormat = true);
                            _updateExperienceImmediate();
                            _debouncedUpdate();
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hint,
    int maxLines = 1,
    required bool isSmallMobile,
    Widget? trailingLabel,
  }) {
    final lower = label.toLowerCase();
    final isEmail = lower.contains('email');
    final isName = lower.contains('name');
    final isNumber =
        lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('number') ||
        lower.contains('contact');
    final isDate = lower.contains('date');
    final isJobTitle = lower.contains('job') || lower.contains('title');
    final isLocation = lower.contains('location');
    final isCompany = lower.contains('company');
    final isDescription = lower.contains('description');

    List<TextInputFormatter> inputFormatters = [];
    TextInputType effectiveKeyboard = TextInputType.text;
    bool readOnly = false;
    final int maxLength = _maxLengthFor(label, maxLines);

    if (maxLines > 1) {
      effectiveKeyboard = TextInputType.multiline;
    }

    if (isNumber) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\+\-\(\)]')),
      ];
      effectiveKeyboard = TextInputType.phone;
    } else if (isName || isCompany) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-'&,]")),
      ];
    } else if (isJobTitle) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\-&.,/()]")),
      ];
    } else if (isLocation) {
      // Allow Unicode letters and digits, plus spaces, commas, hyphens and dots
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[\p{L}0-9\s,\-\.]", unicode: true),
        ),
      ];
    } else if (isEmail) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._%+\-@]')),
      ];
      effectiveKeyboard = TextInputType.emailAddress;
    } else if (isDescription) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r'''[a-zA-Z0-9\s,.!?;:'"\-()&•\*\n]'''),
        ),
      ];
    } else if (isDate) {
      readOnly = true;
    } else {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-,']")),
      ];
    }

    final bool showAsterisk =
        !(lower.contains('website') ||
            lower.contains('description') ||
            lower.contains('gpa') ||
            lower.contains('technolog') ||
            lower.contains('start date') ||
            lower.contains('end date') ||
            lower.contains('project link'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: isSmallMobile ? 13 : 15,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 6),
                if (showAsterisk)
                  Text(
                    '*',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: isSmallMobile ? 14 : 16,
                    ),
                  ),
              ],
            ),
            if (trailingLabel != null) trailingLabel,
          ],
        ),
        SizedBox(height: isSmallMobile ? 4 : 8),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            maxLength: maxLength,
            keyboardType: effectiveKeyboard,
            inputFormatters: [
              ...inputFormatters,
              LengthLimitingTextInputFormatter(maxLength),
            ],
            readOnly: readOnly,
            onTap: isDate
                ? () async {
                    final currentYear = DateTime.now().year;
                    final initialYear =
                        int.tryParse(controller.text) ?? currentYear;
                    final isEndDate = lower.contains('end date');
                    final String? pickedValue = await showDialog<String>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.white,
                          title: Text(
                            isEndDate ? 'Select End Date' : 'Select Start Date',
                            style: const TextStyle(
                              color: Color(0xffFF6500),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: const Icon(
                                  Icons.calendar_month,
                                  color: Color(0xffFF6500),
                                ),
                                title: const Text('Select Year'),
                                onTap: () async {
                                  final year = await showDialog<int>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      content: SizedBox(
                                        width: 300,
                                        height: 300,
                                        child: Theme(
                                          data: Theme.of(context).copyWith(
                                            colorScheme:
                                                const ColorScheme.light(
                                                  primary: Color(0xffFF6500),
                                                ),
                                          ),
                                          child: YearPicker(
                                            firstDate: DateTime(1900),
                                            lastDate: DateTime(2100),
                                            selectedDate: DateTime(initialYear),
                                            onChanged: (date) => Navigator.pop(
                                              context,
                                              date.year,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                  if (year != null)
                                    Navigator.pop(context, '$year');
                                },
                              ),
                              if (isEndDate)
                                ListTile(
                                  leading: const Icon(
                                    Icons.present_to_all,
                                    color: Color(0xffFF6500),
                                  ),
                                  title: const Text('Present'),
                                  onTap: () =>
                                      Navigator.pop(context, 'Present'),
                                ),
                            ],
                          ),
                        );
                      },
                    );
                    if (pickedValue != null) {
                      controller.text = pickedValue;
                      setState(() {});
                    }
                  }
                : null,
            onChanged: (val) {},
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
              // validation handled by shared _fieldError below
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
        _fieldError(controller, label, isSmallMobile, maxLines: maxLines),
      ],
    );
  }
}

// ========== EDUCATION TAB ==========

class EducationTab extends StatefulWidget {
  final List<Education> education;
  final Function(Education) onEducationAdded;
  final Function(int, Education) onEducationUpdated;
  final Function(int) onEducationRemoved;
  final Function(int, int)? onEducationReordered;
  final bool isSmallMobile;

  const EducationTab({
    super.key,
    required this.education,
    required this.onEducationAdded,
    required this.onEducationUpdated,
    required this.onEducationRemoved,
    this.onEducationReordered,
    required this.isSmallMobile,
  });

  @override
  State<EducationTab> createState() => _EducationTabState();
}

class _EducationTabState extends State<EducationTab> {
  final List<int> _entryIds = [];
  int _nextEntryId = 0;
  final Set<int> _expandedEntries = {}; // Track which entries are expanded

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.education.length; i++) {
      _entryIds.add(_nextEntryId++);
    }
  }

  @override
  void didUpdateWidget(covariant EducationTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.education.length > _entryIds.length) {
      for (var i = _entryIds.length; i < widget.education.length; i++) {
        _entryIds.add(_nextEntryId++);
      }
    } else if (widget.education.length < _entryIds.length) {
      _entryIds.removeRange(widget.education.length, _entryIds.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Education",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Prevent adding a new blank education if the last entry has empty required fields
                  if (widget.education.isNotEmpty) {
                    final last = widget.education.last;
                    if ((last.degree ?? '').trim().isEmpty ||
                        (last.school ?? '').trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please fill required fields (Degree, Institute) before adding a new education.',
                          ),
                        ),
                      );
                      return;
                    }
                  }
                  // Collapse any expanded entries before adding a new one so toggles close automatically
                  if (_expandedEntries.isNotEmpty) {
                    setState(() {
                      _expandedEntries.clear();
                    });
                  }
                  widget.onEducationAdded(Education());
                },
                icon: Icon(
                  Icons.add,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffFF6500),
                ),
                tooltip: 'Add Education',
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.education.isEmpty
              ? _buildEmptyState()
              : Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  child: DragAndDropLists(
                    itemDragOnLongPress: false,
                    itemDragHandle: _expandedEntries.isEmpty
                        ? DragHandle(
                            verticalAlignment: DragHandleVerticalAlignment.top,
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 6,
                                right: 6,
                                top: widget.isSmallMobile ? 20 : 28,
                              ),
                              child: Transform.translate(
                                offset: const Offset(0, 0),
                                child: Icon(
                                  Icons.drag_indicator,
                                  color: Colors.grey.shade400,
                                  size: widget.isSmallMobile ? 20 : 24,
                                ),
                              ),
                            ),
                          )
                        : DragHandle(
                            child: const SizedBox.shrink(),
                          ), // Hide when any entry is expanded
                    itemDecorationWhileDragging: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    lastItemTargetHeight: 0,
                    addLastItemTargetHeightToTop: false,
                    lastListTargetSize: 0,
                    children: [
                      DragAndDropList(
                        children: List.generate(widget.education.length, (
                          index,
                        ) {
                          final entryId = _entryIds[index];
                          return DragAndDropItem(
                            child: EducationEntry(
                              key: ValueKey('education_id_$entryId'),
                              education: widget.education[index],
                              onUpdated: (education) =>
                                  widget.onEducationUpdated(index, education),
                              onRemoved: () => widget.onEducationRemoved(index),
                              isSmallMobile: widget.isSmallMobile,
                              expanded: _expandedEntries.contains(entryId),
                              onExpandChanged: (isExpanded) {
                                setState(() {
                                  if (isExpanded) {
                                    _expandedEntries.add(entryId);
                                  } else {
                                    _expandedEntries.remove(entryId);
                                  }
                                });
                              },
                            ),
                          );
                        }),
                      ),
                    ],
                    onItemReorder:
                        (
                          int oldItemIndex,
                          int oldListIndex,
                          int newItemIndex,
                          int newListIndex,
                        ) {
                          final id = _entryIds.removeAt(oldItemIndex);
                          final insertIndex = newItemIndex > oldItemIndex
                              ? newItemIndex - 1
                              : newItemIndex;
                          _entryIds.insert(insertIndex, id);
                          setState(() {});
                          widget.onEducationReordered?.call(
                            oldItemIndex,
                            newItemIndex,
                          );
                        },
                    onListReorder: (int oldListIndex, int newListIndex) {},
                    listPadding: EdgeInsets.zero,
                    itemDivider: const Divider(
                      height: 8,
                      color: Colors.transparent,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.school_outlined,
              size: widget.isSmallMobile ? 40 : 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              "No education added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Education' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EducationEntry extends StatefulWidget {
  final Education education;
  final Function(Education) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;
  final Function(bool)? onExpandChanged;
  final bool expanded;

  const EducationEntry({
    super.key,
    required this.education,
    required this.onUpdated,
    required this.onRemoved,
    required this.isSmallMobile,
    this.onExpandChanged,
    this.expanded = false,
  });

  @override
  State<EducationEntry> createState() => _EducationEntryState();
}

class _EducationEntryState extends State<EducationEntry> {
  late TextEditingController _degreeController;
  late TextEditingController _schoolController;
  late TextEditingController _locationController;
  late TextEditingController _graduationDateController;
  late TextEditingController _gpaController;
  late TextEditingController _descriptionController;
  late TextEditingController _fieldOfStudyController;

  late List<FocusNode> _focusNodes;
  Education? _lastKnownEducation;
  Timer? _debounceTimer;
  bool _expanded = false;
  late bool _isBulletFormat;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _lastKnownEducation = widget.education;
    _expanded = widget.expanded;
  }

  void _initializeControllers() {
    _degreeController = TextEditingController(text: widget.education.degree);
    _schoolController = TextEditingController(text: widget.education.school);
    _locationController = TextEditingController(
      text: widget.education.location,
    );
    _graduationDateController = TextEditingController(
      text: widget.education.graduationDate,
    );
    _gpaController = TextEditingController(text: widget.education.gpa);
    _descriptionController = TextEditingController(
      text: widget.education.description,
    );
    _isBulletFormat = widget.education.isBulletFormat;
    _fieldOfStudyController = TextEditingController(
      text: widget.education.fieldOfStudy,
    );

    _focusNodes = List.generate(7, (_) => FocusNode());

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _degreeController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
    _schoolController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
    _locationController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
    _graduationDateController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
    _gpaController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
    _descriptionController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
    _fieldOfStudyController.addListener(() {
      _updateEducationImmediate();
      _debouncedUpdate();
    });
  }

  void _updateEducationImmediate() {
    final previewEducation = Education(
      degree: _degreeController.text,
      school: _schoolController.text,
      location: _locationController.text,
      graduationDate: _graduationDateController.text,
      gpa: _gpaController.text,
      description: _descriptionController.text,
      fieldOfStudy: _fieldOfStudyController.text,
      isBulletFormat: _isBulletFormat,
    );

    final hasAny =
        previewEducation.degree.trim().isNotEmpty ||
        previewEducation.school.trim().isNotEmpty ||
        previewEducation.location.trim().isNotEmpty ||
        previewEducation.graduationDate.trim().isNotEmpty ||
        previewEducation.gpa.trim().isNotEmpty ||
        previewEducation.description.trim().isNotEmpty ||
        previewEducation.fieldOfStudy.trim().isNotEmpty;

    if (hasAny) {
      widget.onUpdated(previewEducation);
    }
  }

  void _debouncedUpdate() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), _updateEducation);
  }

  void _updateEducation() {
    final newEducation = Education(
      degree: _degreeController.text,
      school: _schoolController.text,
      location: _locationController.text,
      graduationDate: _graduationDateController.text,
      gpa: _gpaController.text,
      description: _descriptionController.text,
      fieldOfStudy: _fieldOfStudyController.text,
      isBulletFormat: _isBulletFormat,
    );

    if (newEducation != _lastKnownEducation) {
      _lastKnownEducation = newEducation;
      widget.onUpdated(newEducation);
      if (mounted) setState(() {});
    }
  }

  @override
  void didUpdateWidget(EducationEntry oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Sync expansion state from parent
    if (widget.expanded != _expanded) {
      setState(() {
        _expanded = widget.expanded;
      });
    }

    final hasFocus = _focusNodes.any((node) => node.hasFocus);

    if (!hasFocus && widget.education != _lastKnownEducation) {
      _updateControllersFromParent();
    }
  }

  void _updateControllersFromParent() {
    void updateIfChanged(TextEditingController controller, String newText) {
      if (controller.text != newText) {
        controller.text = newText;
      }
    }

    updateIfChanged(_degreeController, widget.education.degree);
    updateIfChanged(_schoolController, widget.education.school);
    updateIfChanged(_locationController, widget.education.location);
    updateIfChanged(_graduationDateController, widget.education.graduationDate);
    updateIfChanged(_gpaController, widget.education.gpa);
    updateIfChanged(_descriptionController, widget.education.description);
    _isBulletFormat = widget.education.isBulletFormat;
    updateIfChanged(_fieldOfStudyController, widget.education.fieldOfStudy);

    _lastKnownEducation = widget.education;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    _degreeController.dispose();
    _schoolController.dispose();
    _locationController.dispose();
    _graduationDateController.dispose();
    _gpaController.dispose();
    _descriptionController.dispose();
    _fieldOfStudyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: _expanded ? (widget.isSmallMobile ? 140 : 320) : 64,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(20.0),
          child: GestureDetector(
            onLongPress: () {
              // Collapse before drag starts
              if (_expanded) {
                setState(() => _expanded = false);
                for (var node in _focusNodes) {
                  if (node.hasFocus) node.unfocus();
                }
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _degreeController.text.trim().isNotEmpty
                            ? _degreeController.text.trim()
                            : (widget.education.degree.trim().isNotEmpty
                                  ? widget.education.degree.trim()
                                  : "Education Entry"),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: widget.isSmallMobile ? 14 : 17,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => _expanded = !_expanded);
                        widget.onExpandChanged?.call(_expanded);
                        if (!_expanded) {
                          for (var node in _focusNodes) {
                            if (node.hasFocus) node.unfocus();
                          }
                        }
                      },
                      icon: Icon(
                        _expanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: widget.isSmallMobile ? 20 : 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final confirmed = await showDeleteConfirmationDialog(
                          context,
                        );
                        if (confirmed == true) {
                          widget.onRemoved();
                        }
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        size: widget.isSmallMobile ? 20 : 24,
                        color: const Color(0xffff6900),
                      ),
                      tooltip: "Delete Entry",
                    ),
                  ],
                ),
                if (_expanded) ...[
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _degreeController,
                    focusNode: _focusNodes[0],
                    label: "Degree",
                    hint: "Bachelor of Science in Computer Science",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _schoolController,
                    focusNode: _focusNodes[1],
                    label: "Institute",
                    hint: "University of Technology",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _fieldOfStudyController,
                    focusNode: _focusNodes[2],
                    label: "Field of Study",
                    hint: "Computer Science",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _locationController,
                    focusNode: _focusNodes[3],
                    label: "Location",
                    hint: "Boston, MA",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _graduationDateController,
                    focusNode: _focusNodes[4],
                    label: "Graduation Date",
                    hint: "May 2020",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _gpaController,
                    focusNode: _focusNodes[5],
                    label: "GPA",
                    hint: "3.8/4.0",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _descriptionController,
                    focusNode: _focusNodes[6],
                    label: "Description",
                    hint: "Relevant coursework, honors, or activities...",
                    maxLines: 4,
                    isSmallMobile: widget.isSmallMobile,
                    trailingLabel: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildFormatOption(
                          isSelected: !_isBulletFormat,
                          icon: Icons.segment,
                          label: "Paragraph",
                          onTap: () {
                            setState(() => _isBulletFormat = false);
                            _updateEducationImmediate();
                            _debouncedUpdate();
                          },
                        ),
                        const SizedBox(width: 8),
                        _buildFormatOption(
                          isSelected: _isBulletFormat,
                          icon: Icons.format_list_bulleted,
                          label: "Bullets",
                          onTap: () {
                            setState(() => _isBulletFormat = true);
                            _updateEducationImmediate();
                            _debouncedUpdate();
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hint,
    int maxLines = 1,
    required bool isSmallMobile,
    Widget? trailingLabel,
  }) {
    final lower = label.toLowerCase();
    final isEmail = lower.contains('email');
    final isName = lower.contains('name');
    final isNumber =
        lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('number') ||
        lower.contains('contact');
    final isDate = lower.contains('date');
    final isSchool = lower.contains('school') || lower.contains('university');
    final isDegree = lower.contains('degree');
    final isLocation = lower.contains('location');
    final isDescription = lower.contains('description');
    final isGPA = lower.contains('gpa');

    List<TextInputFormatter> inputFormatters = [];
    TextInputType effectiveKeyboard = TextInputType.text;
    bool readOnly = false;

    if (maxLines > 1) {
      effectiveKeyboard = TextInputType.multiline;
    }

    if (isNumber) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\+\-\(\)]')),
      ];
      effectiveKeyboard = TextInputType.phone;
    } else if (isName || isSchool) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-'&,]")),
      ];
    } else if (isDegree) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-,/()]")),
      ];
    } else if (isLocation) {
      // Allow Unicode letters and digits, plus spaces, commas, hyphens and dots
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[\p{L}0-9\s,\-\.]", unicode: true),
        ),
      ];
    } else if (isGPA) {
      inputFormatters = [GpaInputFormatter()];
      effectiveKeyboard = TextInputType.numberWithOptions(decimal: true);
    } else if (isEmail) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._%+\-@]')),
      ];
      effectiveKeyboard = TextInputType.emailAddress;
    } else if (isDescription) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r'''[a-zA-Z0-9\s,.!?;:'"\-()&•\*\n]'''),
        ),
      ];
    } else if (isDate) {
      readOnly = true;
    } else {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-,']")),
      ];
    }

    final bool showAsterisk =
        !(lower.contains('gpa') ||
            lower.contains('description') ||
            lower.contains('location') ||
            lower.contains('field of study'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: isSmallMobile ? 13 : 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 6),
            if (showAsterisk)
              Text(
                '*',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: isSmallMobile ? 14 : 16,
                ),
              ),
          ],
        ),
        SizedBox(height: isSmallMobile ? 4 : 8),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            maxLength: _maxLengthFor(label, maxLines),

            // maxLength: maxLength,
            keyboardType: effectiveKeyboard,
            inputFormatters: [
              ...inputFormatters,
              LengthLimitingTextInputFormatter(_maxLengthFor(label, maxLines)),
            ],
            readOnly: readOnly,
            onTap: isDate
                ? () async {
                    final currentYear = DateTime.now().year;
                    final initialYear =
                        int.tryParse(controller.text) ?? currentYear;
                    final String? pickedValue = await showDialog<String>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.white,
                          title: const Text(
                            'Select Date Option',
                            style: TextStyle(
                              color: Color(0xffFF6500),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: const Icon(
                                  Icons.calendar_month,
                                  color: Color(0xffFF6500),
                                ),
                                title: const Text('Select Year'),
                                onTap: () async {
                                  final year = await showDialog<int>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      content: SizedBox(
                                        width: 300,
                                        height: 300,
                                        child: Theme(
                                          data: Theme.of(context).copyWith(
                                            colorScheme:
                                                const ColorScheme.light(
                                                  primary: Color(0xffFF6500),
                                                ),
                                          ),
                                          child: YearPicker(
                                            firstDate: DateTime(1900),
                                            lastDate: DateTime(2100),
                                            selectedDate: DateTime(initialYear),
                                            onChanged: (date) => Navigator.pop(
                                              context,
                                              date.year,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                  if (year != null)
                                    Navigator.pop(context, '$year');
                                },
                              ),
                              ListTile(
                                leading: const Icon(
                                  Icons.date_range,
                                  color: Color(0xffFF6500),
                                ),
                                title: const Text('Select Duration (Range)'),
                                onTap: () async {
                                  int? startYear = await showDialog<int>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Select Start Year'),
                                      content: SizedBox(
                                        width: 300,
                                        height: 300,
                                        child: YearPicker(
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime(2100),
                                          selectedDate: DateTime(currentYear),
                                          onChanged: (date) =>
                                              Navigator.pop(context, date.year),
                                        ),
                                      ),
                                    ),
                                  );
                                  if (startYear != null) {
                                    int? endYear = await showDialog<int>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Select End Year'),
                                        content: SizedBox(
                                          width: 300,
                                          height: 300,
                                          child: YearPicker(
                                            firstDate: DateTime(1900),
                                            lastDate: DateTime(2100),
                                            selectedDate: DateTime(startYear),
                                            onChanged: (date) => Navigator.pop(
                                              context,
                                              date.year,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                    if (endYear != null) {
                                      Navigator.pop(
                                        context,
                                        '$startYear-$endYear',
                                      );
                                    }
                                  }
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                    if (pickedValue != null) {
                      controller.text = pickedValue;
                      setState(() {});
                    }
                  }
                : null,
            onChanged: (val) {},
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
              // validation handled by shared _fieldError below
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
        _fieldError(controller, label, isSmallMobile, maxLines: maxLines),
      ],
    );
  }
}

// ========== SKILLS TAB ==========

class SkillsTab extends StatefulWidget {
  final List<String> skills;
  final Function(String) onSkillAdded;
  final Function(int, String) onSkillUpdated;
  final Function(int) onSkillRemoved;
  final Function(int, int) onSkillReordered;
  final bool isSmallMobile;

  const SkillsTab({
    super.key,
    required this.skills,
    required this.onSkillAdded,
    required this.onSkillUpdated,
    required this.onSkillRemoved,
    required this.onSkillReordered,
    required this.isSmallMobile,
  });

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  // Stable internal IDs to preserve SkillEntry identity across reorders
  final List<int> _entryIds = [];
  int _nextEntryId = 0;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.skills.length; i++) {
      _entryIds.add(_nextEntryId++);
    }
  }

  @override
  void didUpdateWidget(covariant SkillsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.skills.length > _entryIds.length) {
      for (var i = _entryIds.length; i < widget.skills.length; i++) {
        _entryIds.add(_nextEntryId++);
      }
    } else if (widget.skills.length < _entryIds.length) {
      _entryIds.removeRange(widget.skills.length, _entryIds.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Skills",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  final hasLastEmpty =
                      widget.skills.isNotEmpty &&
                      widget.skills.last.trim().isEmpty;
                  if (hasLastEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please fill the current skill before adding a new one.',
                        ),
                        backgroundColor: Color(0xffFF6500),
                      ),
                    );
                    return;
                  }
                  widget.onSkillAdded("");
                },
                icon: Icon(
                  Icons.add,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffFF6500),
                ),
                tooltip: 'Add Skill',
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.skills.isEmpty
              ? _buildEmptyState()
              : Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  child: DragAndDropLists(
                    itemDragOnLongPress: false,
                    itemDragHandle: DragHandle(
                      verticalAlignment: DragHandleVerticalAlignment.top,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 6,
                          right: 6,
                          top: widget.isSmallMobile ? 20 : 24,
                        ),
                        child: Transform.translate(
                          offset: const Offset(0, 0),
                          child: Icon(
                            Icons.drag_indicator,
                            color: Colors.grey.shade400,
                            size: widget.isSmallMobile ? 20 : 24,
                          ),
                        ),
                      ),
                    ),
                    itemDecorationWhileDragging: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    lastItemTargetHeight: 0,
                    addLastItemTargetHeightToTop: false,
                    lastListTargetSize: 0,
                    children: [
                      DragAndDropList(
                        children: List.generate(widget.skills.length, (index) {
                          return DragAndDropItem(
                            child: SkillEntry(
                              key: ValueKey('skill_id_${_entryIds[index]}'),
                              skill: widget.skills[index],
                              onUpdated: (skill) =>
                                  widget.onSkillUpdated(index, skill),
                              onRemoved: () => widget.onSkillRemoved(index),
                              isSmallMobile: widget.isSmallMobile,
                            ),
                          );
                        }),
                      ),
                    ],
                    onItemReorder:
                        (
                          int oldItemIndex,
                          int oldListIndex,
                          int newItemIndex,
                          int newListIndex,
                        ) {
                          // Reorder internal ids so widget identity follows the item
                          final id = _entryIds.removeAt(oldItemIndex);
                          final insertIndex = newItemIndex > oldItemIndex
                              ? newItemIndex - 1
                              : newItemIndex;
                          _entryIds.insert(insertIndex, id);
                          setState(() {});
                          widget.onSkillReordered(oldItemIndex, newItemIndex);
                        },
                    onListReorder: (int oldListIndex, int newListIndex) {
                      // Single-list usage: nothing to do
                    },
                    listPadding: EdgeInsets.zero,
                    itemDivider: const Divider(
                      height: 8,
                      color: Colors.transparent,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star_outline,
              size: widget.isSmallMobile ? 40 : 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              "No skills added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Skill' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SkillEntry extends StatefulWidget {
  final String skill;
  final Function(String) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;

  const SkillEntry({
    super.key,
    required this.skill,
    required this.onUpdated,
    required this.onRemoved,
    required this.isSmallMobile,
  });

  @override
  State<SkillEntry> createState() => _SkillEntryState();
}

class _SkillEntryState extends State<SkillEntry> {
  late TextEditingController _skillController;
  late FocusNode _focusNode;
  Timer? _debounceTimer;
  String? _lastKnownSkill;
  bool _isDeleted = false;

  @override
  void initState() {
    super.initState();
    _skillController = TextEditingController(text: widget.skill);
    _focusNode = FocusNode();
    _lastKnownSkill = widget.skill;

    // Add listener for when focus is lost
    _focusNode.addListener(_onFocusChanged);
    // Keep local UI (clear icon) updated when text changes
    _skillController.addListener(() => setState(() {}));

    // If this is a newly added empty skill, focus it immediately
    if (widget.skill.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusNode.requestFocus();
      });
    }
  }

  void _onFocusChanged() {
    // When focus is lost, check if the field is empty and remove it
    if (!_focusNode.hasFocus && !_isDeleted) {
      final currentText = _skillController.text.trim();
      if (currentText.isEmpty) {
        _isDeleted = true;
        widget.onRemoved();
      }
    }
  }

  void _updateSkill() {
    _debounceTimer?.cancel();
    final immediateSkill = _skillController.text.trim();
    if (immediateSkill.isNotEmpty && immediateSkill != _lastKnownSkill) {
      _lastKnownSkill = immediateSkill;
      widget.onUpdated(immediateSkill);
    }
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      final newSkill = _skillController.text.trim();

      if (newSkill.isEmpty && _focusNode.hasFocus) {
        // If field is empty but still focused, don't remove yet
        return;
      }

      if (newSkill.isEmpty && !_focusNode.hasFocus && !_isDeleted) {
        // If field is empty and lost focus, remove it
        _isDeleted = true;
        widget.onRemoved();
      } else if (newSkill != _lastKnownSkill) {
        // Update the skill
        _lastKnownSkill = newSkill;
        widget.onUpdated(newSkill);
      }
    });
  }

  @override
  void didUpdateWidget(SkillEntry oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Only update if the skill from parent is different AND we're not focused
    if (!_focusNode.hasFocus && widget.skill != _lastKnownSkill) {
      if (_skillController.text != widget.skill) {
        _skillController.text = widget.skill;
      }
      _lastKnownSkill = widget.skill;
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _focusNode.removeListener(_onFocusChanged);
    _skillController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _skillController,
                      focusNode: _focusNode,
                      onChanged: (value) => _updateSkill(),
                      maxLength: 20,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z0-9\s\.\-+#/]"),
                        ),
                        LengthLimitingTextInputFormatter(20),
                      ],
                      decoration: InputDecoration(
                        hintText: "Enter skill (e.g., Flutter, Dart, Firebase)",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: const Color(0xfff9fafb),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xffff6900),
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: widget.isSmallMobile ? 12 : 16,
                          vertical: widget.isSmallMobile ? 10 : 14,
                        ),
                      ),
                      style: TextStyle(
                        fontSize: widget.isSmallMobile ? 14 : 16,
                        color: Colors.black87,
                      ),
                    ),
                    _fieldError(
                      _skillController,
                      "Skill",
                      widget.isSmallMobile,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () async {
                  final confirmed = await showDeleteConfirmationDialog(context);
                  if (confirmed == true) {
                    _isDeleted = true;
                    widget.onRemoved();
                  }
                },
                icon: const Icon(
                  Icons.delete_outline,
                  color: Color(0xffff6900),
                ),
                tooltip: "Delete Entry",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbiesTab extends StatefulWidget {
  final List<String> hobbies;
  final Function(String) onHobbyAdded;
  final Function(int, String) onHobbyUpdated;
  final Function(int) onHobbyRemoved;
  final Function(int, int) onHobbyReordered;
  final bool isSmallMobile;

  const HobbiesTab({
    super.key,
    required this.hobbies,
    required this.onHobbyAdded,
    required this.onHobbyUpdated,
    required this.onHobbyRemoved,
    required this.onHobbyReordered,
    required this.isSmallMobile,
  });

  @override
  State<HobbiesTab> createState() => _HobbiesTabState();
}

class _HobbiesTabState extends State<HobbiesTab> {
  // Use stable internal IDs to create unique ValueKeys per hobby entry.
  // This preserves widget identity across reorders without GlobalKey.
  final List<int> _entryIds = [];
  int _nextEntryId = 0;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.hobbies.length; i++) {
      _entryIds.add(_nextEntryId++);
    }
  }

  @override
  void didUpdateWidget(covariant HobbiesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hobbies.length > _entryIds.length) {
      for (var i = _entryIds.length; i < widget.hobbies.length; i++) {
        _entryIds.add(_nextEntryId++);
      }
    } else if (widget.hobbies.length < _entryIds.length) {
      _entryIds.removeRange(widget.hobbies.length, _entryIds.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.interests, color: Color(0xffff6900)),
                  const SizedBox(width: 8),
                  Text(
                    "Hobbies",
                    style: TextStyle(
                      fontSize: widget.isSmallMobile ? 16 : 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  final hasLastEmpty =
                      widget.hobbies.isNotEmpty &&
                      widget.hobbies.last.trim().isEmpty;
                  if (hasLastEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please fill the current hobby before adding a new one.',
                        ),
                        backgroundColor: Color(0xffFF6500),
                      ),
                    );
                    return;
                  }
                  widget.onHobbyAdded("");
                },
                icon: Icon(
                  Icons.add,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffFF6500),
                ),
                tooltip: 'Add Hobby',
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.hobbies.isEmpty
              ? _buildEmptyState()
              : Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  child: DragAndDropLists(
                    itemDragOnLongPress: false,
                    itemDragHandle: DragHandle(
                      verticalAlignment: DragHandleVerticalAlignment.top,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 6,
                          right: 6,
                          top: widget.isSmallMobile ? 20 : 24,
                        ),
                        child: Transform.translate(
                          offset: const Offset(0, 0),
                          child: Icon(
                            Icons.drag_indicator,
                            color: Colors.grey.shade400,
                            size: widget.isSmallMobile ? 20 : 24,
                          ),
                        ),
                      ),
                    ),
                    itemDecorationWhileDragging: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    lastItemTargetHeight: 0,
                    addLastItemTargetHeightToTop: false,
                    lastListTargetSize: 0,
                    children: [
                      DragAndDropList(
                        children: List.generate(widget.hobbies.length, (index) {
                          return DragAndDropItem(
                            child: HobbyEntry(
                              key: ValueKey('hobby_id_${_entryIds[index]}'),
                              hobby: widget.hobbies[index],
                              onUpdated: (hobby) =>
                                  widget.onHobbyUpdated(index, hobby),
                              onRemoved: () => widget.onHobbyRemoved(index),
                              isSmallMobile: widget.isSmallMobile,
                            ),
                          );
                        }),
                      ),
                    ],
                    onItemReorder:
                        (
                          int oldItemIndex,
                          int oldListIndex,
                          int newItemIndex,
                          int newListIndex,
                        ) {
                          // Reorder internal ids so widget identity follows the item
                          final id = _entryIds.removeAt(oldItemIndex);
                          final insertIndex = newItemIndex > oldItemIndex
                              ? newItemIndex - 1
                              : newItemIndex;
                          _entryIds.insert(insertIndex, id);
                          setState(() {});
                          // Notify parent about reorder
                          widget.onHobbyReordered(oldItemIndex, newItemIndex);
                        },
                    onListReorder: (int oldListIndex, int newListIndex) {},
                    listPadding: EdgeInsets.zero,
                    itemDivider: const Divider(
                      height: 8,
                      color: Colors.transparent,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.interests,
              size: widget.isSmallMobile ? 40 : 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              "No hobbies added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Hobby' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HobbyEntry extends StatefulWidget {
  final String hobby;
  final Function(String) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;

  const HobbyEntry({
    super.key,
    required this.hobby,
    required this.onUpdated,
    required this.onRemoved,
    required this.isSmallMobile,
  });

  @override
  State<HobbyEntry> createState() => _HobbyEntryState();
}

class _HobbyEntryState extends State<HobbyEntry> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  Timer? _debounceTimer;
  String? _lastKnownValue;
  bool _isDeleted = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.hobby);
    _focusNode = FocusNode();
    _lastKnownValue = widget.hobby;
    _focusNode.addListener(_onFocusChanged);
    _controller.addListener(() => setState(() {}));

    if (widget.hobby.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusNode.requestFocus();
      });
    }
  }

  void _onFocusChanged() {
    if (!_focusNode.hasFocus && !_isDeleted) {
      final text = _controller.text.trim();
      if (text.isEmpty) {
        _isDeleted = true;
        widget.onRemoved();
      }
    }
  }

  void _updateHobby() {
    _debounceTimer?.cancel();
    final immediateValue = _controller.text.trim();
    if (immediateValue.isNotEmpty && immediateValue != _lastKnownValue) {
      _lastKnownValue = immediateValue;
      widget.onUpdated(immediateValue);
    }
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      final newValue = _controller.text.trim();

      if (newValue.isEmpty && _focusNode.hasFocus) return;

      if (newValue.isEmpty && !_focusNode.hasFocus && !_isDeleted) {
        _isDeleted = true;
        widget.onRemoved();
      } else if (newValue != _lastKnownValue) {
        _lastKnownValue = newValue;
        widget.onUpdated(newValue);
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _focusNode.removeListener(_onFocusChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(12)
              : const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: (_) => _updateHobby(),
                      maxLength: 20,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z\s\-,]"),
                        ),
                        LengthLimitingTextInputFormatter(20),
                      ],
                      decoration: InputDecoration(
                        hintText: "Enter hobby (e.g., Reading, Traveling)",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: const Color(0xfff9fafb),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xffff6900),
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: widget.isSmallMobile ? 12 : 16,
                          vertical: widget.isSmallMobile ? 10 : 14,
                        ),
                      ),
                      style: TextStyle(
                        fontSize: widget.isSmallMobile ? 14 : 16,
                        color: Colors.black87,
                      ),
                    ),
                    _fieldError(_controller, "Hobby", widget.isSmallMobile),
                  ],
                ),
              ),
              IconButton(
                onPressed: () async {
                  final confirmed = await showDeleteConfirmationDialog(context);
                  if (confirmed == true) {
                    _isDeleted = true;
                    widget.onRemoved();
                  }
                },
                icon: const Icon(
                  Icons.delete_outline,
                  color: Color(0xffff6900),
                ),
                tooltip: "Delete Entry",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ========== PROJECTS TAB ==========

class ProjectsTab extends StatefulWidget {
  final List<Project> projects;
  final Function(Project) onProjectAdded;
  final Function(int, Project) onProjectUpdated;
  final Function(int) onProjectRemoved;
  final Function(int, int)? onProjectReordered;
  final bool isSmallMobile;

  const ProjectsTab({
    super.key,
    required this.projects,
    required this.onProjectAdded,
    required this.onProjectUpdated,
    required this.onProjectRemoved,
    this.onProjectReordered,
    required this.isSmallMobile,
  });

  @override
  State<ProjectsTab> createState() => _ProjectsTabState();
}

class _ProjectsTabState extends State<ProjectsTab> {
  final List<int> _entryIds = [];
  int _nextEntryId = 0;
  final Set<int> _expandedEntries = {}; // Track which entries are expanded

  bool _hasProjectContent(Project project) {
    return project.name.trim().isNotEmpty ||
        project.description.trim().isNotEmpty ||
        project.technologies.any((item) => item.trim().isNotEmpty) ||
        (project.link?.trim().isNotEmpty ?? false) ||
        (project.startDate?.trim().isNotEmpty ?? false) ||
        (project.endDate?.trim().isNotEmpty ?? false);
  }

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.projects.length; i++) {
      _entryIds.add(_nextEntryId++);
    }
  }

  @override
  void didUpdateWidget(covariant ProjectsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.projects.length > _entryIds.length) {
      for (var i = _entryIds.length; i < widget.projects.length; i++) {
        _entryIds.add(_nextEntryId++);
      }
      if (_entryIds.isNotEmpty) {
        _expandedEntries
          ..clear()
          ..add(_entryIds.last);
      }
    } else if (widget.projects.length < _entryIds.length) {
      _entryIds.removeRange(widget.projects.length, _entryIds.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Projects",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Prevent stacking multiple completely blank project cards.
                  if (widget.projects.isNotEmpty) {
                    final last = widget.projects.last;
                    if (!_hasProjectContent(last)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please fill the current project before adding a new one.',
                          ),
                        ),
                      );
                      return;
                    }
                  }
                  // Collapse any expanded entries before adding a new one so toggles close automatically
                  if (_expandedEntries.isNotEmpty) {
                    setState(() {
                      _expandedEntries.clear();
                    });
                  }
                  widget.onProjectAdded(Project());
                },
                icon: Icon(
                  Icons.add,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffFF6500),
                ),
                tooltip: 'Add Project',
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.projects.isEmpty
              ? _buildEmptyState()
              : Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  child: DragAndDropLists(
                    itemDragOnLongPress: false,
                    itemDragHandle: _expandedEntries.isEmpty
                        ? DragHandle(
                            verticalAlignment: DragHandleVerticalAlignment.top,
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 6,
                                right: 6,
                                top: widget.isSmallMobile ? 20 : 28,
                              ),
                              child: Transform.translate(
                                offset: const Offset(0, 0),
                                child: Icon(
                                  Icons.drag_indicator,
                                  color: Colors.grey.shade400,
                                  size: widget.isSmallMobile ? 20 : 24,
                                ),
                              ),
                            ),
                          )
                        : DragHandle(
                            child: const SizedBox.shrink(),
                          ), // Hide when any entry is expanded
                    itemDecorationWhileDragging: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    lastItemTargetHeight: 0,
                    addLastItemTargetHeightToTop: false,
                    lastListTargetSize: 0,
                    children: [
                      DragAndDropList(
                        children: List.generate(widget.projects.length, (
                          index,
                        ) {
                          final entryId = _entryIds[index];
                          return DragAndDropItem(
                            child: ProjectEntry(
                              key: ValueKey('project_id_$entryId'),
                              project: widget.projects[index],
                              expanded: _expandedEntries.contains(entryId),
                              onUpdated: (project) =>
                                  widget.onProjectUpdated(index, project),
                              onRemoved: () => widget.onProjectRemoved(index),
                              isSmallMobile: widget.isSmallMobile,
                              onExpandChanged: (isExpanded) {
                                setState(() {
                                  if (isExpanded) {
                                    _expandedEntries.add(entryId);
                                  } else {
                                    _expandedEntries.remove(entryId);
                                  }
                                });
                              },
                            ),
                          );
                        }),
                      ),
                    ],
                    onItemReorder:
                        (
                          int oldItemIndex,
                          int oldListIndex,
                          int newItemIndex,
                          int newListIndex,
                        ) {
                          final id = _entryIds.removeAt(oldItemIndex);
                          final insertIndex = newItemIndex > oldItemIndex
                              ? newItemIndex - 1
                              : newItemIndex;
                          _entryIds.insert(insertIndex, id);
                          setState(() {});
                          widget.onProjectReordered?.call(
                            oldItemIndex,
                            newItemIndex,
                          );
                        },
                    onListReorder: (int oldListIndex, int newListIndex) {},
                    listPadding: EdgeInsets.zero,
                    itemDivider: const Divider(
                      height: 8,
                      color: Colors.transparent,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.code_outlined,
              size: widget.isSmallMobile ? 40 : 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              "No projects added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Project' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectEntry extends StatefulWidget {
  final Project project;
  final Function(Project) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;
  final Function(bool)? onExpandChanged;
  final bool expanded;

  const ProjectEntry({
    super.key,
    required this.project,
    required this.onUpdated,
    required this.onRemoved,
    required this.isSmallMobile,
    this.onExpandChanged,
    this.expanded = false,
  });

  @override
  State<ProjectEntry> createState() => _ProjectEntryState();
}

class _ProjectEntryState extends State<ProjectEntry> {
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _technologiesController;
  late TextEditingController _linkController;
  late TextEditingController _startDateController;
  late TextEditingController _endDateController;

  late List<FocusNode> _focusNodes;
  Project? _lastKnownProject;
  Timer? _debounceTimer;
  bool _expanded = false;
  late bool _isBulletFormat;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _lastKnownProject = widget.project;
    _expanded = widget.expanded;
    _requestFocusIfNeeded();
  }

  bool _isEmptyProject(Project project) {
    return project.name.trim().isEmpty &&
        project.description.trim().isEmpty &&
        project.technologies.every((item) => item.trim().isEmpty) &&
        !(project.link?.trim().isNotEmpty ?? false) &&
        !(project.startDate?.trim().isNotEmpty ?? false) &&
        !(project.endDate?.trim().isNotEmpty ?? false);
  }

  String _projectHeaderTitle() {
    final options = [
      _nameController.text.trim(),
      _technologiesController.text.trim(),
      _descriptionController.text.trim(),
      _linkController.text.trim(),
      widget.project.name.trim(),
      widget.project.technologies.join(", ").trim(),
      widget.project.description.trim(),
      widget.project.link?.trim() ?? '',
    ];

    for (final value in options) {
      if (value.isNotEmpty) {
        return value;
      }
    }

    return "Project Entry";
  }

  void _requestFocusIfNeeded() {
    if (_expanded && _isEmptyProject(widget.project)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_focusNodes[0].hasFocus) {
          _focusNodes[0].requestFocus();
        }
      });
    }
  }

  void _initializeControllers() {
    _nameController = TextEditingController(text: widget.project.name);
    _descriptionController = TextEditingController(
      text: widget.project.description,
    );
    _isBulletFormat = widget.project.isBulletFormat;
    _technologiesController = TextEditingController(
      text: widget.project.technologies.join(", "),
    );
    _linkController = TextEditingController(text: widget.project.link ?? '');
    _startDateController = TextEditingController(
      text: widget.project.startDate ?? '',
    );
    _endDateController = TextEditingController(
      text: widget.project.endDate ?? '',
    );

    _focusNodes = List.generate(6, (_) => FocusNode());

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _nameController.addListener(() {
      _updateProjectImmediate();
      _debouncedUpdate();
    });
    _descriptionController.addListener(() {
      _updateProjectImmediate();
      _debouncedUpdate();
    });
    _technologiesController.addListener(() {
      _updateProjectImmediate();
      _debouncedUpdate();
    });
    _linkController.addListener(() {
      _updateProjectImmediate();
      _debouncedUpdate();
    });
    _startDateController.addListener(() {
      _updateProjectImmediate();
      _debouncedUpdate();
    });
    _endDateController.addListener(() {
      _updateProjectImmediate();
      _debouncedUpdate();
    });
  }

  void _updateProjectImmediate() {
    final previewProject = Project(
      name: _nameController.text,
      description: _descriptionController.text,
      technologies: _technologiesController.text.isEmpty
          ? []
          : _technologiesController.text
                .split(",")
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
      link: _linkController.text.isEmpty ? null : _linkController.text,
      startDate: _startDateController.text.isEmpty
          ? null
          : _startDateController.text,
      endDate: _endDateController.text.isEmpty ? null : _endDateController.text,
      isBulletFormat: _isBulletFormat,
    );

    if (!_isEmptyProject(previewProject)) {
      widget.onUpdated(previewProject);
    }
  }

  void _debouncedUpdate() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), _updateProject);
  }

  void _updateProject() {
    final newProject = Project(
      name: _nameController.text,
      description: _descriptionController.text,
      technologies: _technologiesController.text.isEmpty
          ? []
          : _technologiesController.text
                .split(",")
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList(),
      link: _linkController.text.isEmpty ? null : _linkController.text,
      startDate: _startDateController.text.isEmpty
          ? null
          : _startDateController.text,
      endDate: _endDateController.text.isEmpty ? null : _endDateController.text,
      isBulletFormat: _isBulletFormat,
    );

    if (newProject != _lastKnownProject) {
      _lastKnownProject = newProject;
      widget.onUpdated(newProject);
      if (mounted) setState(() {});
    }
  }

  @override
  void didUpdateWidget(ProjectEntry oldWidget) {
    super.didUpdateWidget(oldWidget);

    final hasFocus = _focusNodes.any((node) => node.hasFocus);

    // Sync expansion state from parent
    if (widget.expanded != _expanded) {
      setState(() {
        _expanded = widget.expanded;
      });
      if (widget.expanded && !oldWidget.expanded) {
        _requestFocusIfNeeded();
      }
    }

    if (!hasFocus && widget.project != _lastKnownProject) {
      _updateControllersFromParent();
    }
  }

  void _updateControllersFromParent() {
    void updateIfChanged(TextEditingController controller, String newText) {
      if (controller.text != newText) {
        controller.text = newText;
      }
    }

    updateIfChanged(_nameController, widget.project.name);
    updateIfChanged(_descriptionController, widget.project.description);
    updateIfChanged(
      _technologiesController,
      widget.project.technologies.join(", "),
    );
    updateIfChanged(_linkController, widget.project.link ?? '');
    updateIfChanged(_startDateController, widget.project.startDate ?? '');
    updateIfChanged(_endDateController, widget.project.endDate ?? '');
    _isBulletFormat = widget.project.isBulletFormat;

    _lastKnownProject = widget.project;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    _nameController.dispose();
    _descriptionController.dispose();
    _technologiesController.dispose();
    _linkController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: _expanded ? (widget.isSmallMobile ? 140 : 320) : 64,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(20.0),
          child: GestureDetector(
            onLongPress: () {
              if (_expanded) {
                setState(() => _expanded = false);
                for (var node in _focusNodes) {
                  if (node.hasFocus) node.unfocus();
                }
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _projectHeaderTitle(),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: widget.isSmallMobile ? 14 : 17,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => _expanded = !_expanded);
                        widget.onExpandChanged?.call(_expanded);
                        if (!_expanded) {
                          for (var node in _focusNodes) {
                            if (node.hasFocus) node.unfocus();
                          }
                        }
                      },
                      icon: Icon(
                        _expanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: widget.isSmallMobile ? 20 : 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final confirmed = await showDeleteConfirmationDialog(
                          context,
                        );
                        if (confirmed == true) {
                          widget.onRemoved();
                        }
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        size: widget.isSmallMobile ? 20 : 24,
                        color: const Color(0xffff6900),
                      ),
                      tooltip: "Delete Entry",
                    ),
                  ],
                ),
                if (_expanded) ...[
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _nameController,
                    focusNode: _focusNodes[0],
                    label: "Project Name",
                    hint: "E-Commerce Mobile App",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _descriptionController,
                    focusNode: _focusNodes[1],
                    label: "Description",
                    hint: "Describe the project and your role...",
                    maxLines: 3,
                    isSmallMobile: widget.isSmallMobile,
                    trailingLabel: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildFormatOption(
                          isSelected: !_isBulletFormat,
                          icon: Icons.segment,
                          label: "Paragraph",
                          onTap: () {
                            setState(() => _isBulletFormat = false);
                            _updateProjectImmediate();
                            _debouncedUpdate();
                          },
                        ),
                        const SizedBox(width: 8),
                        _buildFormatOption(
                          isSelected: _isBulletFormat,
                          icon: Icons.format_list_bulleted,
                          label: "Bullets",
                          onTap: () {
                            setState(() => _isBulletFormat = true);
                            _updateProjectImmediate();
                            _debouncedUpdate();
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _technologiesController,
                    focusNode: _focusNodes[2],
                    label: "Technologies Used",
                    hint: "Flutter, Firebase, Node.js, MongoDB",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _linkController,
                    focusNode: _focusNodes[3],
                    label: "Project Link",
                    hint: "https://github.com/username/project",
                    keyboardType: TextInputType.url,
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _startDateController,
                    focusNode: _focusNodes[4],
                    label: "Start Date",
                    hint: "Jan 2023",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _endDateController,
                    focusNode: _focusNodes[5],
                    label: "End Date",
                    hint: "Jun 2023",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  _dateRangeError(
                    _startDateController,
                    _endDateController,
                    widget.isSmallMobile,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required bool isSmallMobile,
    Widget? trailingLabel,
  }) {
    final lower = label.toLowerCase();
    final isEmail = lower.contains('email');
    final isName = lower.contains('name');
    final isNumber =
        lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('number') ||
        lower.contains('contact');
    final isDate = lower.contains('date');
    final isDescription = lower.contains('description');
    final isTechnologies = lower.contains('technolog');

    final bool isUrlField =
        lower.contains('url') ||
        lower.contains('link') ||
        keyboardType == TextInputType.url;
    List<TextInputFormatter> inputFormatters = [];
    TextInputType effectiveKeyboard = keyboardType;
    bool readOnly = false;

    if (maxLines > 1) {
      effectiveKeyboard = TextInputType.multiline;
    }

    if (isNumber) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\+\-\(\)]')),
      ];
      effectiveKeyboard = TextInputType.phone;
    } else if (isName) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-'&,]")),
      ];
    } else if (isTechnologies) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s,\.\-+#/]")),
      ];
    } else if (isDescription) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r'''[a-zA-Z0-9\s,.!?;:'"\-()&•\*\n]'''),
        ),
      ];
    } else if (isEmail) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._%+\-@]')),
      ];
      effectiveKeyboard = TextInputType.emailAddress;
    } else if (isDate) {
      readOnly = true;
    } else if (isUrlField) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[a-zA-Z0-9\-._~:/?#\[\]@!$&'()*+,;=%]"),
        ),
      ];
      effectiveKeyboard = TextInputType.url;
    } else {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-,']")),
      ];
    }

    final bool showAsterisk =
        !(lower.contains('technolog') ||
            lower.contains('project link') ||
            lower.contains('start date') ||
            lower.contains('end date') ||
            lower.contains('optional'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: isSmallMobile ? 13 : 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 6),
            if (showAsterisk)
              Text(
                '*',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: isSmallMobile ? 14 : 16,
                ),
              ),
          ],
        ),
        SizedBox(height: isSmallMobile ? 4 : 8),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            // maxLength: maxLength,
            maxLength: _maxLengthFor(label, maxLines),

            keyboardType: effectiveKeyboard,
            inputFormatters: [
              ...inputFormatters,
              LengthLimitingTextInputFormatter(_maxLengthFor(label, maxLines)),
            ],
            readOnly: readOnly,
            onTap: isDate
                ? () async {
                    final currentYear = DateTime.now().year;
                    final initialYear =
                        int.tryParse(controller.text) ?? currentYear;
                    final pickedYear = await showDialog<int>(
                      context: context,
                      builder: (context) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: Color(0xffFF6500),
                              onPrimary: Colors.white,
                              surface: Colors.white,
                              onSurface: Colors.black,
                            ),
                            dialogTheme: DialogThemeData(
                              backgroundColor: Colors.white,
                            ),
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: 360,
                                maxHeight: 480,
                              ),
                              child: Material(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: SizedBox(
                                  width: 320,
                                  height: 420,
                                  child: YearPicker(
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(DateTime.now().year),
                                    selectedDate: DateTime(initialYear),
                                    onChanged: (date) {
                                      context.pop(date.year);
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                    if (pickedYear != null) {
                      controller.text = '$pickedYear';
                      setState(() {});
                    }
                  }
                : null,
            onChanged: (val) {},
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
              // validation handled by shared _fieldError below
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
        _fieldError(controller, label, isSmallMobile, maxLines: maxLines),
      ],
    );
  }
}

// ========== CERTIFICATIONS TAB ==========

class CertificationsTab extends StatefulWidget {
  final List<Certification> certifications;
  final Function(Certification) onCertificationAdded;
  final Function(int, Certification) onCertificationUpdated;
  final Function(int) onCertificationRemoved;
  final Function(int, int)? onCertificationReordered;
  final bool isSmallMobile;

  const CertificationsTab({
    super.key,
    required this.certifications,
    required this.onCertificationAdded,
    required this.onCertificationUpdated,
    required this.onCertificationRemoved,
    required this.isSmallMobile,
    this.onCertificationReordered,
  });

  @override
  State<CertificationsTab> createState() => _CertificationsTabState();
}

class _CertificationsTabState extends State<CertificationsTab> {
  final List<int> _entryIds = [];
  int _nextEntryId = 0;
  final Set<int> _expandedEntries = {}; // Track which entries are expanded

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < widget.certifications.length; i++) {
      _entryIds.add(_nextEntryId++);
    }
  }

  @override
  void didUpdateWidget(covariant CertificationsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.certifications.length > _entryIds.length) {
      for (var i = _entryIds.length; i < widget.certifications.length; i++) {
        _entryIds.add(_nextEntryId++);
      }
    } else if (widget.certifications.length < _entryIds.length) {
      _entryIds.removeRange(widget.certifications.length, _entryIds.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Certifications",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Prevent adding a new blank certification if the last entry has empty required fields
                  if (widget.certifications.isNotEmpty) {
                    final last = widget.certifications.last;
                    if ((last.name ?? '').trim().isEmpty ||
                        (last.organization ?? '').trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please fill required fields (Name, Organization) before adding a new certification.',
                          ),
                        ),
                      );
                      return;
                    }
                  }
                  // Collapse any expanded entries before adding a new one so toggles close automatically
                  if (_expandedEntries.isNotEmpty) {
                    setState(() {
                      _expandedEntries.clear();
                    });
                  }
                  widget.onCertificationAdded(Certification());
                },
                icon: Icon(
                  Icons.add,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffFF6500),
                ),
                tooltip: 'Add Certification',
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.certifications.isEmpty
              ? _buildEmptyState()
              : Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  child: DragAndDropLists(
                    itemDragOnLongPress: false,
                    itemDragHandle: _expandedEntries.isEmpty
                        ? DragHandle(
                            verticalAlignment: DragHandleVerticalAlignment.top,
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: 6,
                                right: 6,
                                top: widget.isSmallMobile ? 20 : 28,
                              ),
                              child: Transform.translate(
                                offset: const Offset(0, 0),
                                child: Icon(
                                  Icons.drag_indicator,
                                  color: Colors.grey.shade400,
                                  size: widget.isSmallMobile ? 20 : 24,
                                ),
                              ),
                            ),
                          )
                        : DragHandle(
                            child: const SizedBox.shrink(),
                          ), // Hide when any entry is expanded
                    itemDecorationWhileDragging: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    lastItemTargetHeight: 0,
                    addLastItemTargetHeightToTop: false,
                    lastListTargetSize: 0,
                    children: [
                      DragAndDropList(
                        children: List.generate(widget.certifications.length, (
                          index,
                        ) {
                          final entryId = _entryIds[index];
                          return DragAndDropItem(
                            child: CertificationEntry(
                              key: ValueKey('certification_id_$entryId'),
                              certification: widget.certifications[index],
                              expanded: _expandedEntries.contains(entryId),
                              onUpdated: (certification) => widget
                                  .onCertificationUpdated(index, certification),
                              onRemoved: () =>
                                  widget.onCertificationRemoved(index),
                              isSmallMobile: widget.isSmallMobile,
                              onExpandChanged: (isExpanded) {
                                setState(() {
                                  if (isExpanded) {
                                    _expandedEntries.add(entryId);
                                  } else {
                                    _expandedEntries.remove(entryId);
                                  }
                                });
                              },
                            ),
                          );
                        }),
                      ),
                    ],
                    onItemReorder:
                        (
                          int oldItemIndex,
                          int oldListIndex,
                          int newItemIndex,
                          int newListIndex,
                        ) {
                          final id = _entryIds.removeAt(oldItemIndex);
                          final insertIndex = newItemIndex > oldItemIndex
                              ? newItemIndex - 1
                              : newItemIndex;
                          _entryIds.insert(insertIndex, id);
                          setState(() {});
                          widget.onCertificationReordered?.call(
                            oldItemIndex,
                            newItemIndex,
                          );
                        },
                    onListReorder: (int oldListIndex, int newListIndex) {},
                    listPadding: EdgeInsets.zero,
                    itemDivider: const Divider(
                      height: 8,
                      color: Colors.transparent,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.verified_outlined,
              size: widget.isSmallMobile ? 40 : 60,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              "No certifications added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Certification' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CertificationEntry extends StatefulWidget {
  final Certification certification;
  final Function(Certification) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;
  final Function(bool)? onExpandChanged;
  final bool expanded;

  const CertificationEntry({
    super.key,
    required this.certification,
    required this.onUpdated,
    required this.onRemoved,
    required this.isSmallMobile,
    this.onExpandChanged,
    this.expanded = false,
  });

  @override
  State<CertificationEntry> createState() => _CertificationEntryState();
}

class _CertificationEntryState extends State<CertificationEntry> {
  late TextEditingController _nameController;
  late TextEditingController _organizationController;
  late TextEditingController _issueDateController;
  late TextEditingController _expiryDateController;
  late TextEditingController _urlController;
  late TextEditingController _credentialIdController;

  late List<FocusNode> _focusNodes;
  Certification? _lastKnownCertification;
  Timer? _debounceTimer;
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _lastKnownCertification = widget.certification;
    _expanded = widget.expanded;
  }

  void _initializeControllers() {
    _nameController = TextEditingController(text: widget.certification.name);
    _organizationController = TextEditingController(
      text: widget.certification.organization,
    );
    _issueDateController = TextEditingController(
      text: widget.certification.issueDate,
    );
    _expiryDateController = TextEditingController(
      text: widget.certification.expiryDate ?? '',
    );
    _urlController = TextEditingController(
      text: widget.certification.link ?? '',
    );
    _credentialIdController = TextEditingController(
      text: widget.certification.credentialId ?? '',
    );

    _focusNodes = List.generate(6, (_) => FocusNode());

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _nameController.addListener(() {
      _updateCertificationImmediate();
      _debouncedUpdate();
    });
    _organizationController.addListener(() {
      _updateCertificationImmediate();
      _debouncedUpdate();
    });
    _issueDateController.addListener(() {
      _updateCertificationImmediate();
      _debouncedUpdate();
    });
    _expiryDateController.addListener(() {
      _updateCertificationImmediate();
      _debouncedUpdate();
    });
    _urlController.addListener(() {
      _updateCertificationImmediate();
      _debouncedUpdate();
    });
    _credentialIdController.addListener(() {
      _updateCertificationImmediate();
      _debouncedUpdate();
    });
  }

  void _updateCertificationImmediate() {
    final previewCertification = Certification(
      name: _nameController.text,
      organization: _organizationController.text,
      issueDate: _issueDateController.text,
      expiryDate: _expiryDateController.text.isEmpty
          ? null
          : _expiryDateController.text,
      link: _urlController.text.isEmpty ? null : _urlController.text,
      credentialId: _credentialIdController.text.isEmpty
          ? null
          : _credentialIdController.text,
    );

    final hasAny =
        previewCertification.name.trim().isNotEmpty ||
        previewCertification.organization.trim().isNotEmpty ||
        previewCertification.issueDate.trim().isNotEmpty ||
        (previewCertification.expiryDate?.trim().isNotEmpty ?? false) ||
        (previewCertification.link?.trim().isNotEmpty ?? false) ||
        (previewCertification.credentialId?.trim().isNotEmpty ?? false);

    if (hasAny) {
      widget.onUpdated(previewCertification);
    }
  }

  void _debouncedUpdate() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 300),
      _updateCertification,
    );
  }

  void _updateCertification() {
    final newCertification = Certification(
      name: _nameController.text,
      organization: _organizationController.text,
      issueDate: _issueDateController.text,
      expiryDate: _expiryDateController.text.isEmpty
          ? null
          : _expiryDateController.text,
      link: _urlController.text.isEmpty ? null : _urlController.text,
      credentialId: _credentialIdController.text.isEmpty
          ? null
          : _credentialIdController.text,
    );

    if (newCertification != _lastKnownCertification) {
      _lastKnownCertification = newCertification;
      widget.onUpdated(newCertification);
      if (mounted) setState(() {});
    }
  }

  @override
  void didUpdateWidget(CertificationEntry oldWidget) {
    super.didUpdateWidget(oldWidget);

    final hasFocus = _focusNodes.any((node) => node.hasFocus);

    // Sync expansion state from parent
    if (widget.expanded != _expanded) {
      setState(() {
        _expanded = widget.expanded;
      });
    }

    if (!hasFocus && widget.certification != _lastKnownCertification) {
      _updateControllersFromParent();
    }
  }

  void _updateControllersFromParent() {
    void updateIfChanged(TextEditingController controller, String newText) {
      if (controller.text != newText) {
        controller.text = newText;
      }
    }

    updateIfChanged(_nameController, widget.certification.name);
    updateIfChanged(_organizationController, widget.certification.organization);
    updateIfChanged(_issueDateController, widget.certification.issueDate);
    updateIfChanged(
      _expiryDateController,
      widget.certification.expiryDate ?? '',
    );
    updateIfChanged(_urlController, widget.certification.link ?? '');
    updateIfChanged(
      _credentialIdController,
      widget.certification.credentialId ?? '',
    );

    _lastKnownCertification = widget.certification;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    _nameController.dispose();
    _organizationController.dispose();
    _issueDateController.dispose();
    _expiryDateController.dispose();
    _urlController.dispose();
    _credentialIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: _expanded ? (widget.isSmallMobile ? 140 : 320) : 64,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(20.0),
          child: GestureDetector(
            onLongPress: () {
              if (_expanded) {
                setState(() => _expanded = false);
                for (var node in _focusNodes) {
                  if (node.hasFocus) node.unfocus();
                }
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _nameController.text.trim().isNotEmpty
                            ? _nameController.text.trim()
                            : (widget.certification.name.trim().isNotEmpty
                                  ? widget.certification.name.trim()
                                  : "Certification Entry"),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: widget.isSmallMobile ? 14 : 17,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => _expanded = !_expanded);
                        widget.onExpandChanged?.call(_expanded);
                        if (!_expanded) {
                          for (var node in _focusNodes) {
                            if (node.hasFocus) node.unfocus();
                          }
                        }
                      },
                      icon: Icon(
                        _expanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: widget.isSmallMobile ? 20 : 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final confirmed = await showDeleteConfirmationDialog(
                          context,
                        );
                        if (confirmed == true) {
                          widget.onRemoved();
                        }
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        size: widget.isSmallMobile ? 20 : 24,
                        color: const Color(0xffff6900),
                      ),
                      tooltip: "Delete Entry",
                    ),
                  ],
                ),
                if (_expanded) ...[
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _nameController,
                    focusNode: _focusNodes[0],
                    // label: "Certification Name",
                    label: "Certificate",

                    hint: "AWS Certified Developer",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _organizationController,
                    focusNode: _focusNodes[1],
                    // label: "Issuing Organization",
                    label: "Organization",

                    hint: "Amazon Web Services",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _issueDateController,
                    focusNode: _focusNodes[2],
                    label: "Start Date",
                    hint: "Mar 2023",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _expiryDateController,
                    focusNode: _focusNodes[3],
                    label: "End Date",
                    hint: "Mar 2025",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  _dateRangeError(
                    _issueDateController,
                    _expiryDateController,
                    widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _credentialIdController,
                    focusNode: _focusNodes[4],
                    label: "Credential ID",
                    hint: "ABC123XYZ",
                    isSmallMobile: widget.isSmallMobile,
                  ),
                  SizedBox(height: widget.isSmallMobile ? 8 : 16),
                  _buildTextField(
                    controller: _urlController,
                    focusNode: _focusNodes[5],
                    label: "URL",
                    hint: "https://www.credly.com/cert/abc123",
                    keyboardType: TextInputType.url,
                    isSmallMobile: widget.isSmallMobile,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required bool isSmallMobile,
  }) {
    final lower = label.toLowerCase();
    final isEmail = lower.contains('email');
    final isName = lower.contains('name');
    final isNumber =
        lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('number') ||
        lower.contains('contact');
    final isDate = lower.contains('date');
    final isOrganization =
        lower.contains('organiz') || lower.contains('issuing');
    final isCredentialId = lower.contains('credential') || lower.contains('id');
    final isLink = lower.contains('link') || lower.contains('url');

    List<TextInputFormatter> inputFormatters = [];
    TextInputType effectiveKeyboard = keyboardType;
    bool readOnly = false;

    if (isNumber) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\+\-\(\)]')),
      ];
      effectiveKeyboard = TextInputType.phone;
    } else if (isName || isOrganization) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-'&,]")),
      ];
    } else if (isCredentialId) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\-_]")),
      ];
    } else if (isLink) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(
          RegExp(r"[a-zA-Z0-9\-._~:/?#\[\]@!$&'()*+,;=%]"),
        ),
      ];
      effectiveKeyboard = TextInputType.url;
    } else if (isEmail) {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9._%+\-@]')),
      ];
      effectiveKeyboard = TextInputType.emailAddress;
    } else if (isDate) {
      readOnly = true;
    } else {
      inputFormatters = [
        FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z0-9\s\.\-,']")),
      ];
    }

    final bool showAsterisk =
        lower.contains('certification') ||
        lower.contains('issuing') ||
        lower.contains('organization');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: isSmallMobile ? 13 : 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 6),
            if (showAsterisk)
              Text(
                '*',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: isSmallMobile ? 14 : 16,
                ),
              ),
          ],
        ),
        SizedBox(height: isSmallMobile ? 4 : 8),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            // maxLength: maxLength,
            maxLength: _maxLengthFor(label, maxLines),

            keyboardType: effectiveKeyboard,
            inputFormatters: [
              ...inputFormatters,
              LengthLimitingTextInputFormatter(_maxLengthFor(label, maxLines)),
            ],
            readOnly: readOnly,
            onTap: isDate
                ? () async {
                    final currentYear = DateTime.now().year;
                    final initialYear =
                        int.tryParse(controller.text) ?? currentYear;
                    final pickedYear = await showDialog<int>(
                      context: context,
                      builder: (context) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: Color(0xffFF6500),
                              onPrimary: Colors.white,
                              surface: Colors.white,
                              onSurface: Colors.black,
                            ),
                            dialogTheme: DialogThemeData(
                              backgroundColor: Colors.white,
                            ),
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: 360,
                                maxHeight: 480,
                              ),
                              child: Material(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: SizedBox(
                                  width: 320,
                                  height: 420,
                                  child: YearPicker(
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(DateTime.now().year),
                                    selectedDate: DateTime(initialYear),
                                    onChanged: (date) {
                                      context.pop(date.year);
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                    if (pickedYear != null) {
                      controller.text = '$pickedYear';
                      setState(() {});
                    }
                  }
                : null,
            onChanged: (val) {},
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
              // validation handled by shared _fieldError below
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
        _fieldError(controller, label, isSmallMobile, maxLines: maxLines),
      ],
    );
  }
}

Widget _buildFormatOption({
  required bool isSelected,
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFFFF6500).withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isSelected ? const Color(0xFFFF6500) : Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: isSelected ? const Color(0xFFFF6500) : Colors.grey[600],
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? const Color(0xFFFF6500) : Colors.grey[600],
            ),
          ),
        ],
      ),
    ),
  );
}
