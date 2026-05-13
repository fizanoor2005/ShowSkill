import 'package:flutter/material.dart';
import 'package:showskill/core/models/resume_model.dart'
    show PersonalInfo, Experience, Education, Project, Certification;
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

// Utility used to truncate long text for Creative-like templates (preview/editor)
String _truncatePreview(String text, int maxLength) {
  if (text.isEmpty) return text;
  if (text.length <= maxLength) return text;
  return text.substring(0, maxLength);
}

Map<String, dynamic> _normalizeForCreativePreview(
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  List<Project> projects,
  List<Certification> certifications,
  List<String> hobbies,
) {
  final truncatedPersonalInfo = PersonalInfo(
    fullName: _truncatePreview(personalInfo.fullName, 30),
    info: _truncatePreview(personalInfo.info, 60),
    phone: _truncatePreview(personalInfo.phone, 15),
    email: _truncatePreview(personalInfo.email, 254),
    linkedIn: _truncatePreview(personalInfo.linkedIn, 50),
    location: _truncatePreview(personalInfo.location, 30),
    website: _truncatePreview(personalInfo.website, 50),
    professionalSummary: _truncatePreview(
      personalInfo.professionalSummary,
      500,
    ),
    profileImage: personalInfo.profileImage,
    profileImageBytes: personalInfo.profileImageBytes,
    isBulletFormat: personalInfo.isBulletFormat,
  );

  final truncatedExperiences = experiences
      .map(
        (exp) => Experience(
          jobTitle: _truncatePreview(exp.jobTitle, 50),
          company: _truncatePreview(exp.company, 50),
          startDate: exp.startDate,
          endDate: exp.endDate,
          description: exp.description
              .split('\n')
              .map((point) => _truncatePreview(point, 100))
              .toList()
              .join('\n'),
          isBulletFormat: exp.isBulletFormat,
        ),
      )
      .toList();

  final truncatedEducation = education
      .map(
        (edu) => Education(
          degree: _truncatePreview(edu.degree, 50),
          school: _truncatePreview(edu.school, 50),
          graduationDate: edu.graduationDate,
          gpa: edu.gpa,
          fieldOfStudy: edu.fieldOfStudy,
          location: edu.location,
          description: edu.description,
          isBulletFormat: edu.isBulletFormat,
        ),
      )
      .toList();

  final truncatedSkills = skills.map((s) => _truncatePreview(s, 50)).toList();
  final truncatedHobbies = hobbies.map((h) => _truncatePreview(h, 50)).toList();

  final truncatedProjects = projects
      .map(
        (p) => Project(
          name: _truncatePreview(p.name, 50),
          description: _truncatePreview(p.description, 500),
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
          name: _truncatePreview(c.name, 50),
          organization: _truncatePreview(c.organization, 50),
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

Widget buildDescriptionBlock({
  required String text,
  required bool isBulletFormat,
  required TextStyle textStyle,
  String bullet = '•',
  int? maxLineLength,
  Color? bulletColor,
}) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) return const SizedBox.shrink();

  if (!isBulletFormat) {
    return Text(trimmed, style: textStyle);
  }

  final lines = trimmed
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  // If there's only one line and it doesn't look like a point (no leading bullet/dash)
  // or the user explicitly didn't use newlines, we can treat it as a paragraph.
  // But the request says "if user paragraph likhta hai to bullet na show ho".
  // Usually, a paragraph in these fields is a single block of text without line breaks.
  if (lines.length <= 1) {
    return Text(trimmed, style: textStyle);
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: lines
        .map((line) {
          final safeLine =
              maxLineLength != null && line.length > maxLineLength
                  ? line.substring(0, maxLineLength)
                  : line;
          return Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2, right: 8),
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: bulletColor ?? textStyle.color ?? Colors.black,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Expanded(child: Text(safeLine, style: textStyle)),
              ],
            ),
          );
        })
        .toList(),
  );
}

class PreviewSection extends StatefulWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final String selectedTemplateDesign;
  final ScrollController previewScrollController;
  final double zoomScale;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onResetZoom;
  final VoidCallback onDownloadPressed;

  const PreviewSection({
    super.key,
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.projects,
    required this.certifications,
    required this.selectedTemplateDesign,
    required this.previewScrollController,
    required this.zoomScale,
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onResetZoom,
    required this.onDownloadPressed,
  });

  @override
  State<PreviewSection> createState() => _PreviewSectionState();
}

class _PreviewSectionState extends State<PreviewSection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 900,
      width: 1200,
      decoration: BoxDecoration(
        // color: Colors.amber,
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
          _buildPreviewHeader(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: _buildResumePreview(context),
            ),
          ),
          _buildPreviewFooter(),
        ],
      ),
    );
  }

  Widget _buildPreviewHeader() {
    var s = MediaQuery.of(context).size;
    bool isVerySmall = s.width <= 200;
    bool isSmall = s.width <= 280;

    return Container(
      padding: EdgeInsets.all(
        isVerySmall
            ? 4
            : isSmall
            ? 8
            : 20,
      ),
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
            size: isVerySmall
                ? 12
                : isSmall
                ? 16
                : 24,
          ),
          SizedBox(width: isVerySmall ? 4 : 8),

          /// 🔹 Text sirf tab show hoga jab space ho
          if (!isVerySmall)
            Expanded(
              child: Text(
                isSmall
                    ? 'Preview'
                    : 'Live Preview - ${widget.selectedTemplateDesign.toUpperCase()}',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: isSmall ? 12 : 16,
                  color: Colors.black,
                  fontFamily: 'sora',
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),

          // _buildPreviewActions(),
        ],
      ),
    );
  }

  // Widget _buildPreviewActions() {
  //   var s = MediaQuery.of(context).size;
  //   bool isVerySmall = s.width <= 200;
  //   bool isSmall = s.width <= 280;

  //   return Row(
  //     mainAxisSize: MainAxisSize.min,
  //     children: [
  //       IconButton(
  //         padding: EdgeInsets.zero,
  //         constraints: const BoxConstraints(),
  //         onPressed: widget.onZoomOut,
  //         icon: Icon(Icons.zoom_out, size: isVerySmall ? 12 : 18),
  //       ),

  //       if (!isVerySmall)
  //         Padding(
  //           padding: EdgeInsets.symmetric(horizontal: isSmall ? 4 : 8),
  //           child: Text(
  //             '${(widget.zoomScale * 100).round()}%',
  //             style: TextStyle(
  //               fontSize: isSmall ? 10 : 12,
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ),
  //         ),

  //       IconButton(
  //         padding: EdgeInsets.zero,
  //         constraints: const BoxConstraints(),
  //         onPressed: widget.onZoomIn,
  //         icon: Icon(Icons.zoom_in, size: isVerySmall ? 12 : 18),
  //       ),

  //       IconButton(
  //         padding: EdgeInsets.zero,
  //         constraints: const BoxConstraints(),
  //         onPressed: widget.onResetZoom,
  //         icon: Icon(Icons.refresh, size: isVerySmall ? 12 : 18),
  //       ),
  //     ],
  //   );
  // }

  Widget _buildResumePreview(BuildContext context) {
    // Debug: log hobbies passed into preview
    try {
      print(
        'PreviewSection: personalInfo.hobbies = ${widget.personalInfo.hobbies}',
      );
    } catch (e) {
      print('PreviewSection: error reading hobbies: $e');
    }
    final bool hasExperienceData = widget.experiences.any(
      (exp) =>
          exp.jobTitle.trim().isNotEmpty ||
          exp.company.trim().isNotEmpty ||
          exp.location.trim().isNotEmpty ||
          exp.startDate.trim().isNotEmpty ||
          exp.endDate.trim().isNotEmpty ||
          exp.description.trim().isNotEmpty ||
          (exp.website?.trim().isNotEmpty ?? false),
    );

    final bool hasEducationData = widget.education.any(
      (edu) =>
          edu.degree.trim().isNotEmpty ||
          edu.school.trim().isNotEmpty ||
          edu.location.trim().isNotEmpty ||
          edu.graduationDate.trim().isNotEmpty ||
          edu.fieldOfStudy.trim().isNotEmpty ||
          edu.gpa.trim().isNotEmpty ||
          edu.description.trim().isNotEmpty,
    );

    final bool hasSkillData = widget.skills.any(
      (skill) => skill.trim().isNotEmpty,
    );
    final bool hasProjectData = widget.projects.any(
      (project) =>
          project.name.trim().isNotEmpty ||
          project.description.trim().isNotEmpty ||
          project.technologies.any((tech) => tech.trim().isNotEmpty) ||
          (project.startDate?.trim().isNotEmpty ?? false) ||
          (project.endDate?.trim().isNotEmpty ?? false) ||
          (project.link?.trim().isNotEmpty ?? false),
    );
    final bool hasCertificationData = widget.certifications.any(
      (cert) =>
          cert.name.trim().isNotEmpty ||
          cert.organization.trim().isNotEmpty ||
          cert.issueDate.trim().isNotEmpty ||
          (cert.expiryDate?.trim().isNotEmpty ?? false) ||
          (cert.link?.trim().isNotEmpty ?? false) ||
          (cert.credentialId?.trim().isNotEmpty ?? false),
    );
    final bool hasHobbyData =
        widget.personalInfo.hobbies?.any((h) => h.trim().isNotEmpty) ?? false;

    final bool hasData =
        // textual personal info
        widget.personalInfo.fullName.trim().isNotEmpty ||
        widget.personalInfo.email.trim().isNotEmpty ||
        widget.personalInfo.phone.trim().isNotEmpty ||
        widget.personalInfo.professionalSummary.trim().isNotEmpty ||
        widget.personalInfo.info.trim().isNotEmpty ||
        // profile image presence should also trigger preview
        (widget.personalInfo.profileImageBytes != null) ||
        (widget.personalInfo.profileImage != null &&
            widget.personalInfo.profileImage!.trim().isNotEmpty) ||
        hasHobbyData ||
        hasExperienceData ||
        hasEducationData ||
        hasSkillData ||
        hasProjectData ||
        hasCertificationData;

    if (!hasData) {
      return _buildEmptyPreviewState();
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        // Forward inner overscroll to the outer primary scroll controller
        if (notification is OverscrollNotification) {
          final primary = PrimaryScrollController.of(context);
          if (primary.hasClients) {
            final max = primary.position.maxScrollExtent;
            final min = primary.position.minScrollExtent;
            final current = primary.offset;
            double target = (current + notification.overscroll).clamp(min, max);
            try {
              primary.jumpTo(target);
            } catch (_) {}
          }
        }
        return false;
      },
      child: SingleChildScrollView(
        controller: widget.previewScrollController,
        child: Transform.scale(
          scale: widget.zoomScale,
          alignment: Alignment.topCenter,
          child: _buildSelectedTemplate(context),
        ),
      ),
    );
  }

  Widget _buildEmptyPreviewState() {
    var s = MediaQuery.of(context).size;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.description, size: 64, color: const Color(0xffff6900)),
            const SizedBox(height: 16),
            Text(
              '${widget.selectedTemplateDesign.toUpperCase()} Template',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Fill in your information to see the ${widget.selectedTemplateDesign} design preview',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                onPressed: widget.onDownloadPressed,
                icon: const Icon(Icons.download, size: 16),
                label: const Text(
                  'Download Empty Template',
                  style: TextStyle(fontSize: 12),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffff6900),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedTemplate(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;
    final bool isSmallMobile = screenWidth < 400;

    double scaleFactor = 1.0;
    if (isSmallMobile) {
      scaleFactor = 0.7;
    } else if (isMobile) {
      scaleFactor = 0.85;
    }

    final effectiveDesign = widget.selectedTemplateDesign.toLowerCase();

    // Prepare data to pass into templates. Keep `basic` untouched;
    // normalize (truncate) inputs for all other templates to match Creative behavior.
    PersonalInfo personalForPreview = widget.personalInfo;
    List<Experience> experiencesForPreview = widget.experiences;
    List<Education> educationForPreview = widget.education;
    List<String> skillsForPreview = widget.skills;
    List<Project> projectsForPreview = widget.projects;
    List<Certification> certificationsForPreview = widget.certifications;
    List<String> hobbiesForPreview = widget.personalInfo.hobbies ?? <String>[];

    // Apply Creative-like normalization for preview for ALL templates,
    // including `basic`, so Basic gets the same truncation/validation behavior.
    final normalized = _normalizeForCreativePreview(
      widget.personalInfo,
      widget.experiences,
      widget.education,
      widget.skills,
      widget.projects,
      widget.certifications,
      widget.personalInfo.hobbies ?? <String>[],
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

    // Filter out entries that are completely empty so sections only appear
    // when user has entered at least one field in that section.
    final List<Experience> experiencesFiltered = experiencesForPreview
        .where(
          (e) =>
              e.jobTitle.trim().isNotEmpty ||
              e.company.trim().isNotEmpty ||
              e.location.trim().isNotEmpty ||
              e.startDate.trim().isNotEmpty ||
              e.endDate.trim().isNotEmpty ||
              e.description.trim().isNotEmpty ||
              (e.website?.trim().isNotEmpty ?? false),
        )
        .toList();

    final List<Education> educationFiltered = educationForPreview
        .where(
          (ed) =>
              ed.degree.trim().isNotEmpty ||
              ed.school.trim().isNotEmpty ||
              ed.location.trim().isNotEmpty ||
              ed.graduationDate.trim().isNotEmpty ||
              ed.fieldOfStudy.trim().isNotEmpty ||
              ed.gpa.trim().isNotEmpty ||
              ed.description.trim().isNotEmpty,
        )
        .toList();

    final List<String> skillsFiltered = skillsForPreview
        .where((s) => s.trim().isNotEmpty)
        .toList();

    final List<Project> projectsFiltered = projectsForPreview.where((p) {
      final hasTech = p.technologies.any((tech) => tech.trim().isNotEmpty);
      return p.name.trim().isNotEmpty ||
          p.description.trim().isNotEmpty ||
          hasTech ||
          (p.startDate?.trim().isNotEmpty ?? false) ||
          (p.endDate?.trim().isNotEmpty ?? false) ||
          (p.link?.trim().isNotEmpty ?? false);
    }).toList();

    final List<Certification> certificationsFiltered = certificationsForPreview
        .where(
          (c) =>
              c.name.trim().isNotEmpty ||
              c.organization.trim().isNotEmpty ||
              c.issueDate.trim().isNotEmpty ||
              (c.expiryDate?.trim().isNotEmpty ?? false) ||
              (c.link?.trim().isNotEmpty ?? false) ||
              (c.credentialId?.trim().isNotEmpty ?? false),
        )
        .toList();

    final List<String> hobbiesFiltered = hobbiesForPreview
        .where((h) => h.trim().isNotEmpty)
        .toList();

    final Map<String, Widget Function()> templateBuilders = {
      'creative': () => CreativeTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        certifications: certificationsFiltered,
        projects: projectsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'basic': () => BasicTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        certifications: certificationsFiltered,
        projects: projectsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'modern': () => ModernTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        certifications: certificationsFiltered,
        projects: projectsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'executive': () => ExecutiveTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        certifications: certificationsFiltered,
        projects: projectsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'simple': () => SimpleTemplate(
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        projects: projectsFiltered,
        certifications: certificationsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'professional': () => ProfessionalTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        projects: projectsFiltered,
        certifications: certificationsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'minimalist': () => MinimalistTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        projects: projectsFiltered,
        certifications: certificationsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'technical': () => TechnicalTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        projects: projectsFiltered,
        certifications: certificationsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'academic': () => AcademicTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        projects: projectsFiltered,
        certifications: certificationsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
      'portfolio': () => PortfolioTemplate(
        // context: context,
        personalInfo: personalForPreview,
        experiences: experiencesFiltered,
        education: educationFiltered,
        skills: skillsFiltered,
        projects: projectsFiltered,
        certifications: certificationsFiltered,
        hobbies: hobbiesFiltered,
        scaleFactor: scaleFactor,
        isMobile: isMobile,
      ).build(context),
    };

    final templateBuilder =
        templateBuilders[widget.selectedTemplateDesign.toLowerCase()] ??
        () => ProfessionalTemplate(
          // context: context,
          personalInfo: personalForPreview,
          experiences: experiencesFiltered,
          education: educationFiltered,
          skills: skillsFiltered,
          projects: projectsFiltered,
          certifications: certificationsFiltered,
          hobbies: hobbiesFiltered,
          scaleFactor: scaleFactor,
          isMobile: isMobile,
        ).build(context);

    return templateBuilder();
  }

  Widget _buildPreviewFooter() {
    var s = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        children: [
          if (s.width > 401)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.description,
                      color: Color(0xffff6900),
                      size: s.width < 400 ? 18 : 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Template: ${widget.selectedTemplateDesign}',
                      style: TextStyle(
                        fontSize: s.width < 400 ? 14 : 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: s.width < 600 ? s.width * 0.5 : 360,
                  child: ElevatedButton.icon(
                    onPressed: widget.onDownloadPressed,
                    icon: Icon(Icons.download, size: s.width < 400 ? 22 : 24),
                    label: Text(
                      'Download Cv',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: s.width < 400 ? 18 : 20,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffff6900),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: s.width < 400 ? 24 : 20,
                        vertical: s.width < 400 ? 14 : 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          if (s.width < 400)
            Wrap(
              spacing: 2,
              runSpacing: 2,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.description,
                      color: Color(0xffff6900),
                      size: s.width < 400 ? 18 : 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Template: ${widget.selectedTemplateDesign}',
                      style: TextStyle(
                        fontSize: s.width < 400 ? 14 : 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: s.width * 0.95,
                  child: ElevatedButton.icon(
                    onPressed: widget.onDownloadPressed,
                    icon: Icon(Icons.download, size: s.width < 400 ? 24 : 28),
                    label: Text(
                      'Download Cv',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: s.width < 400 ? 24 : 24,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffff6900),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: s.width < 400 ? 24 : 28,
                        vertical: s.width < 400 ? 14 : 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// ========== TEMPLATE BASE CLASS ==========
abstract class ResumeTemplate {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Certification> certifications;
  final List<Project> projects;
  final List<String> hobbies;
  final double scaleFactor;
  final bool isMobile;

  const ResumeTemplate({
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.projects,
    required this.certifications,
    required this.hobbies,
    required this.scaleFactor,
    required this.isMobile,
  });

  Widget build(BuildContext context);
}

// Reusable Card5-style header used across templates to ensure visual parity
Widget _card5HeaderWidget(
  PersonalInfo personalInfo,
  double scaleFactor,
  bool isMobile,
) {
  return SizedBox(
    width: double.infinity,
    child: Container(
      height: 150 * (scaleFactor > 0 ? scaleFactor : 1),
      color: const Color(0xffA52C4A),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: personalInfo.profileImageBytes != null
                    ? ClipOval(
                        child: Image.memory(
                          personalInfo.profileImageBytes!,
                          fit: BoxFit.cover,
                          width: 80,
                          height: 80,
                        ),
                      )
                    : ClipOval(child: Container(color: Colors.black)),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                personalInfo.fullName.isNotEmpty
                    ? personalInfo.fullName.toUpperCase()
                    : '',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          if (personalInfo.info.isNotEmpty)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  personalInfo.info,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          SizedBox(height: 4),
          // Contact row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (personalInfo.phone.isNotEmpty) ...[
                Container(
                  width: 3,
                  height: 3,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  personalInfo.phone,
                  style: TextStyle(color: Colors.white, fontSize: 8),
                ),
                SizedBox(width: 10),
              ],

              if (personalInfo.linkedIn.isNotEmpty) ...[
                Container(
                  width: 3,
                  height: 3,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  'LinkedIn/${personalInfo.linkedIn}',
                  style: TextStyle(color: Colors.white, fontSize: 8),
                ),
                SizedBox(width: 10),
              ],

              if (personalInfo.email.isNotEmpty) ...[
                Container(
                  width: 3,
                  height: 3,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  personalInfo.email,
                  style: TextStyle(color: Colors.white, fontSize: 8),
                ),
              ],
            ],
          ),
        ],
      ),
    ),
  );
}

// Creative-style header inner content used by multiple templates.
Widget _creativeHeaderInner(
  PersonalInfo personalInfo,
  double scaleFactor,
  bool isMobile,
) {
  return SizedBox(
    width: double.infinity,
    child: Container(
      child: isMobile
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Image
                if (personalInfo.profileImageBytes != null)
                  Container(
                    margin: EdgeInsets.only(bottom: 12 * scaleFactor),
                    width: 60 * scaleFactor,
                    height: 60 * scaleFactor,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.memory(
                        personalInfo.profileImageBytes!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                // Name
                Text(
                  personalInfo.fullName.isNotEmpty
                      ? personalInfo.fullName
                            .substring(
                              0,
                              personalInfo.fullName.length > 30
                                  ? 30
                                  : personalInfo.fullName.length,
                            )
                            .toUpperCase()
                      : '',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xff384c41),
                    fontSize: 22 * scaleFactor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4 * scaleFactor),
                if (personalInfo.info.isNotEmpty)
                  Text(
                    personalInfo.info.substring(
                      0,
                      personalInfo.info.length > 60
                          ? 60
                          : personalInfo.info.length,
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xff384c41),
                      fontSize: 8 * scaleFactor,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                SizedBox(height: 6 * scaleFactor),
                // Contact row
                if (personalInfo.phone.isNotEmpty ||
                    personalInfo.email.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: [
                      if (personalInfo.phone.isNotEmpty)
                        Text(
                          personalInfo.phone,
                          style: TextStyle(fontSize: 8 * scaleFactor),
                        ),
                      if (personalInfo.email.isNotEmpty)
                        Text(
                          personalInfo.email,
                          style: TextStyle(fontSize: 8 * scaleFactor),
                        ),
                    ],
                  ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        personalInfo.fullName.isNotEmpty
                            ? personalInfo.fullName.toUpperCase()
                            : '',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          color: const Color(0xff384c41),
                          fontSize: 22 * scaleFactor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2 * scaleFactor),
                      if (personalInfo.info.isNotEmpty)
                        Text(
                          personalInfo.info,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: TextStyle(
                            color: const Color(0xff384c41),
                            fontSize: 8 * scaleFactor,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      SizedBox(height: 6 * scaleFactor),
                      Row(
                        children: [
                          if (personalInfo.email.isNotEmpty)
                            Expanded(
                              child: Text(
                                personalInfo.email,
                                style: TextStyle(fontSize: 8 * scaleFactor),
                              ),
                            ),
                          if (personalInfo.phone.isNotEmpty)
                            Expanded(
                              child: Text(
                                personalInfo.phone,
                                style: TextStyle(fontSize: 8 * scaleFactor),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10 * scaleFactor),
                Container(
                  width: 80 * scaleFactor,
                  height: 80 * scaleFactor,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: personalInfo.profileImageBytes != null
                        ? Image.memory(
                            personalInfo.profileImageBytes!,
                            fit: BoxFit.cover,
                          )
                        : Container(),
                  ),
                ),
              ],
            ),
    ),
  );
}



// Color(0xffFF6500)
// #FC9332
// Color(0xffFF6500)






