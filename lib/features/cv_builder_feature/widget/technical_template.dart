import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class TechnicalTemplate extends ResumeTemplate {
  const TechnicalTemplate({
    required super.personalInfo,
    required super.experiences,
    required super.education,
    required super.skills,
    required super.projects,
    required super.certifications,
    required super.hobbies,
    required super.scaleFactor,
    required super.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: s.width * 0.95,
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context),
                        const SizedBox(height: 30),

                        // Professional Summary
                        if (personalInfo.professionalSummary.isNotEmpty) ...[
                          _buildSectionRow(
                            context,
                            "PROFESSIONAL SUMMARY",
                            _buildSummaryContent(context),
                          ),
                          const SizedBox(height: 25),
                        ],

                        // Education
                        if (education.any((edu) =>
                            edu.degree.isNotEmpty ||
                            edu.school.isNotEmpty ||
                            edu.graduationDate.isNotEmpty)) ...[
                          _buildSectionRow(
                            context,
                            "EDUCATION",
                            _buildEducationContent(context),
                          ),
                          const SizedBox(height: 15),
                        ],

                        // Experience
                        if (experiences.any((exp) =>
                            exp.jobTitle.isNotEmpty ||
                            exp.company.isNotEmpty ||
                            exp.startDate.isNotEmpty)) ...[
                          _buildSectionRow(
                            context,
                            "EXPERIENCE",
                            _buildExperienceContent(context),
                          ),
                          const SizedBox(height: 15),
                        ],

                        // Skills
                        if (skills.any((skill) => skill.isNotEmpty)) ...[
                          _buildSectionRow(
                            context,
                            "SKILLS",
                            _buildSkillsContent(context),
                          ),
                          const SizedBox(height: 15),
                        ],

                        // Projects
                        if (projects.any((project) =>
                            project.name.isNotEmpty ||
                            project.description.isNotEmpty)) ...[
                          _buildSectionRow(
                            context,
                            "PROJECTS",
                            _buildProjectsContent(context),
                          ),
                          const SizedBox(height: 15),
                        ],

                        // Certifications (if any)
                        if (certifications.any((cert) =>
                            cert.name.isNotEmpty ||
                            cert.organization.isNotEmpty)) ...[
                          _buildSectionRow(
                            context,
                            "CERTIFICATIONS",
                            _buildCertificationsContent(context),
                          ),
                          const SizedBox(height: 15),
                        ],

                        // Hobbies (if any)
                        if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                          _buildSectionRow(
                            context,
                            "INTERESTS",
                            _buildHobbiesContent(context),
                          ),
                          const SizedBox(height: 15),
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

  Widget _buildHeader(BuildContext context) {
    final hasProfileImage = personalInfo.profileImageBytes != null;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasProfileImage)
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: MemoryImage(personalInfo.profileImageBytes!),
                fit: BoxFit.cover,
              ),
            ),
          ),
        if (hasProfileImage) const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (personalInfo.fullName.isNotEmpty)
                Text(
                  personalInfo.fullName.substring(
                      0,
                      personalInfo.fullName.length > 30
                          ? 30
                          : personalInfo.fullName.length),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              const SizedBox(height: 8),
              if (personalInfo.info.isNotEmpty)
                Text(
                  personalInfo.info.substring(
                      0,
                      personalInfo.info.length > 60
                          ? 60
                          : personalInfo.info.length),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              const SizedBox(height: 12),
              if (personalInfo.phone.isNotEmpty)
                Text(
                  personalInfo.phone.substring(
                      0,
                      personalInfo.phone.length > 15
                          ? 15
                          : personalInfo.phone.length),
                  style: const TextStyle(fontSize: 10),
                ),
              if (personalInfo.email.isNotEmpty)
                Text(
                  personalInfo.email.substring(
                      0,
                      personalInfo.email.length > 254
                          ? 254
                          : personalInfo.email.length),
                  style: const TextStyle(fontSize: 10),
                ),
              if (personalInfo.linkedIn.isNotEmpty)
                Text(
                  personalInfo.linkedIn.substring(
                      0,
                      personalInfo.linkedIn.length > 50
                          ? 50
                          : personalInfo.linkedIn.length),
                  style: const TextStyle(fontSize: 10),
                ),
              if (personalInfo.location.isNotEmpty)
                Text(
                  personalInfo.location.substring(
                      0,
                      personalInfo.location.length > 30
                          ? 30
                          : personalInfo.location.length),
                  style: const TextStyle(fontSize: 10),
                ),
              if (personalInfo.website.isNotEmpty)
                Text(
                  personalInfo.website.substring(
                      0,
                      personalInfo.website.length > 50
                          ? 50
                          : personalInfo.website.length),
                  style: const TextStyle(fontSize: 10),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionRow(
      BuildContext context, String title, Widget content) {
    final s = MediaQuery.of(context).size;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Heading on left
        SizedBox(
          width: isMobile ? s.width * 0.22 : 120,
          child: _buildSectionHeader(title),
        ),
        SizedBox(width: isMobile ? 8 : 20),

        // Content on right
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              content,
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 1,
          width: double.infinity,
          color: const Color(0xffA2383F),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xffA2383F),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryContent(BuildContext context) {
    return buildDescriptionBlock(
      text: personalInfo.professionalSummary.substring(
        0,
        personalInfo.professionalSummary.length > 500
            ? 500
            : personalInfo.professionalSummary.length,
      ),
      isBulletFormat: personalInfo.isBulletFormat,
      textStyle: const TextStyle(fontSize: 10, height: 1.5),
      maxLineLength: 200,
    );
  }

  Widget _buildEducationContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: education
          .where((edu) =>
              edu.degree.isNotEmpty ||
              edu.school.isNotEmpty ||
              edu.graduationDate.isNotEmpty)
          .map((edu) {
        String detail = edu.fieldOfStudy.isNotEmpty
            ? edu.fieldOfStudy
            : '';
        if (edu.gpa.isNotEmpty) {
          detail = detail.isNotEmpty
              ? '$detail - GPA: ${edu.gpa}'
              : 'GPA: ${edu.gpa}';
        }
        return _buildEduEntry(
          school: edu.degree.isNotEmpty ? edu.degree : '',
          location: edu.school.isNotEmpty ? edu.school : '',
          date: edu.graduationDate,
          detail: detail,
          location2: edu.location.isNotEmpty ? edu.location : '',
          description: edu.description,
          isBulletFormat: edu.isBulletFormat,
        );
      }).toList(),
    );
  }

  Widget _buildExperienceContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: experiences.map((exp) {
        String location = exp.company.isNotEmpty ? exp.company : '';
        if (exp.website?.isNotEmpty ?? false) {
          location = location.isNotEmpty
              ? '$location | ${exp.website}'
              : (exp.website ?? '');
        }
        return _buildJobEntry(
          title: exp.jobTitle.isNotEmpty ? exp.jobTitle : '',
          location: location,
          date: '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
          description: exp.description.isNotEmpty ? exp.description : '',
          isBulletFormat: exp.isBulletFormat,
        );
      }).toList(),
    );
  }

  Widget _buildSkillsContent(BuildContext context) {
    // Group skills by categories (using first letter or predefined categories)
    // Since we don't have categories in the data model, we'll create a simple list
    // and then group them artificially for demonstration
    if (skills.isEmpty) return const SizedBox.shrink();

    // Create skill categories based on skill names
    final Map<String, List<String>> categorizedSkills = {};

    for (var skill in skills) {
      String category = _getSkillCategory(skill);
      if (!categorizedSkills.containsKey(category)) {
        categorizedSkills[category] = [];
      }
      categorizedSkills[category]!.add(skill);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: categorizedSkills.entries.map((entry) {
        return _buildSkillsCategory(
          category: entry.key,
          items: entry.value,
        );
      }).toList(),
    );
  }

  String _getSkillCategory(String skill) {
    final skillLower = skill.toLowerCase();
    if (skillLower.contains('flutter') ||
        skillLower.contains('dart') ||
        skillLower.contains('mobile') ||
        skillLower.contains('android') ||
        skillLower.contains('ios')) {
      return 'Mobile Development';
    } else if (skillLower.contains('backend') ||
        skillLower.contains('node') ||
        skillLower.contains('laravel') ||
        skillLower.contains('api') ||
        skillLower.contains('graphql') ||
        skillLower.contains('express')) {
      return 'Backend & APIs';
    } else if (skillLower.contains('firebase') ||
        skillLower.contains('auth') ||
        skillLower.contains('firestore') ||
        skillLower.contains('storage')) {
      return 'Firebase Suite';
    } else if (skillLower.contains('state') ||
        skillLower.contains('provider') ||
        skillLower.contains('riverpod') ||
        skillLower.contains('bloc')) {
      return 'State Management';
    } else if (skillLower.contains('devops') ||
        skillLower.contains('ci/cd') ||
        skillLower.contains('docker') ||
        skillLower.contains('kubernetes')) {
      return 'DevOps & Deployment';
    } else if (skillLower.contains('database') ||
        skillLower.contains('mysql') ||
        skillLower.contains('postgresql') ||
        skillLower.contains('mongodb')) {
      return 'Databases';
    } else if (skillLower.contains('git') ||
        skillLower.contains('version') ||
        skillLower.contains('github')) {
      return 'Version Control';
    } else {
      return 'Other Skills';
    }
  }

  Widget _buildSkillsCategory({
    required String category,
    required List<String> items,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: items
                .map(
                  (item) => Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Color(0x1AA2383F), // 10% opacity of A2383F
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color(0x4DA2383F), // 30% opacity of A2383F
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      item.substring(0, item.length > 30 ? 30 : item.length),
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xffA2383F)),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildProjectsContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: projects
          .where((project) =>
              project.name.isNotEmpty || project.description.isNotEmpty)
          .map((project) {
        final techs = (project.technologies ?? []).join(', ');
        final type = techs.isNotEmpty ? techs : 'Mobile Application';
        return _buildProjectEntry(
          title: project.name.isNotEmpty ? project.name : '',
          type: type,
          description: project.description.isNotEmpty ? project.description : '',
          link: project.link ?? '',
          date: '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
          isBulletFormat: project.isBulletFormat,
        );
      }).toList(),
    );
  }

  Widget _buildCertificationsContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: certifications
          .where((cert) =>
              cert.name.isNotEmpty || cert.organization.isNotEmpty)
          .map((cert) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      cert.name.substring(0, cert.name.length > 40 ? 40 : cert.name.length),
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                    ),
                  ),
                  if (cert.issueDate.isNotEmpty || (cert.expiryDate?.isNotEmpty ?? false))
                    Text(
                      '${cert.issueDate}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              if (cert.organization.isNotEmpty)
                Text(
                  cert.organization.substring(0, cert.organization.length > 40 ? 40 : cert.organization.length),
                  style: TextStyle(fontSize: 9, color: Colors.grey.shade600, fontStyle: FontStyle.italic),
                ),
              if ((cert.credentialId ?? '').isNotEmpty) ...[
                const SizedBox(height: 2),
                Text('Credential ID: ${cert.credentialId}', style: TextStyle(fontSize: 9, color: Colors.grey.shade700)),
              ],
              if ((cert.link ?? '').isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(cert.link ?? '', style: TextStyle(fontSize: 9, color: Colors.grey.shade700)),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildHobbiesContent(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: hobbies.map((hobby) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            hobby.substring(0, hobby.length > 20 ? 20 : hobby.length),
            style: const TextStyle(fontSize: 10),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEduEntry({
    required String school,
    required String location,
    required String date,
    required String detail,
    String location2 = '',
    required String description,
    required bool isBulletFormat,
  }) {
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
                  school,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              Text(date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 2),
          if (location.isNotEmpty || location2.isNotEmpty)
            Text(
              '$location${location.isNotEmpty && location2.isNotEmpty ? ' - ' : ''}$location2',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            ),
          const SizedBox(height: 2),
          if (detail.isNotEmpty)
            Text(detail, style: const TextStyle(fontSize: 11)),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 2),
            buildDescriptionBlock(
              text: description,
              isBulletFormat: isBulletFormat,
              textStyle: const TextStyle(fontSize: 11),
              maxLineLength: 200,
            ),
          ],
          const SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildJobEntry({
    required String title,
    required String location,
    required String date,
    required String description,
    required bool isBulletFormat,
  }) {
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
                  title,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              Text(date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 2),
          if (location.isNotEmpty)
            Text(
              location,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            ),
          const SizedBox(height: 4),
          if (description.isNotEmpty)
            buildDescriptionBlock(
              text: description,
              isBulletFormat: isBulletFormat,
              textStyle: const TextStyle(fontSize: 11),
              bullet: '•',
              maxLineLength: 200,
            ),
          const SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildProjectEntry({
    required String title,
    required String type,
    required String description,
    required String link,
    required String date,
    required bool isBulletFormat,
  }) {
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
                  title,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              if (date.isNotEmpty)
                Text(date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 2),
          if (type.isNotEmpty)
            Text(
              type,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
          const SizedBox(height: 4),
          if (description.isNotEmpty)
            buildDescriptionBlock(
              text: description,
              isBulletFormat: isBulletFormat,
              textStyle: const TextStyle(fontSize: 11),
              maxLineLength: 200,
            ),
          if (link.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(link, style: const TextStyle(fontSize: 11)),
          ],
          const SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }
}
