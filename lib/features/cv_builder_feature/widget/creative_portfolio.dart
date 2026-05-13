import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class PortfolioTemplate extends ResumeTemplate {
  const PortfolioTemplate({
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
    var size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: size.width * 0.95,
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context, size),
                        const SizedBox(height: 20),

                        // Professional Summary
                        if (personalInfo.professionalSummary.isNotEmpty) ...[
                          buildDescriptionBlock(
                            text: personalInfo.professionalSummary.substring(
                              0,
                              personalInfo.professionalSummary.length > 500
                                  ? 500
                                  : personalInfo.professionalSummary.length,
                            ),
                            isBulletFormat: personalInfo.isBulletFormat,
                            textStyle: const TextStyle(
                              fontSize: 10,
                              height: 1.5,
                            ),
                            maxLineLength: 200,
                          ),
                          const SizedBox(height: 25),
                        ],

                        // Experience
                        if (experiences.any((exp) =>
                            exp.jobTitle.isNotEmpty ||
                            exp.company.isNotEmpty ||
                            exp.startDate.isNotEmpty)) ...[
                          _buildSectionHeader("EXPERIENCE"),
                          const SizedBox(height: 10),
                          ...experiences.map((exp) {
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
                          }),
                          const SizedBox(height: 15),
                        ],

                        // Core Skills
                        if (skills.any((skill) => skill.isNotEmpty)) ...[
                          _buildSectionHeader("CORE SKILLS"),
                          const SizedBox(height: 10),
                          ..._buildSkillsByCategory(),
                          const SizedBox(height: 15),
                        ],

                        // Education
                        if (education.any((edu) =>
                            edu.degree.isNotEmpty ||
                            edu.school.isNotEmpty ||
                            edu.graduationDate.isNotEmpty)) ...[
                          _buildSectionHeader("EDUCATION"),
                          const SizedBox(height: 10),
                          ...education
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
                          }),
                          const SizedBox(height: 15),
                        ],

                        // Projects
                        if (projects.any((project) =>
                            project.name.isNotEmpty || project.description.isNotEmpty)) ...[
                          _buildSectionHeader("PROJECTS"),
                          const SizedBox(height: 10),
                          ...projects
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
                          }),
                          const SizedBox(height: 15),
                        ],

                        // Certifications
                        if (certifications.any((cert) =>
                            cert.name.isNotEmpty ||
                            cert.organization.isNotEmpty)) ...[
                          _buildSectionHeader("CERTIFICATIONS"),
                          const SizedBox(height: 10),
                          ...certifications
                              .where((cert) =>
                                  cert.name.isNotEmpty || cert.organization.isNotEmpty)
                              .map((cert) {
                            return _buildCertEntry(
                              name: cert.name.isNotEmpty ? cert.name : '',
                              organization: cert.organization.isNotEmpty ? cert.organization : '',
                              date: cert.issueDate,
                              expiryDate: cert.expiryDate ?? '',
                              credentialId: cert.credentialId ?? '',
                              link: cert.link ?? '',
                            );
                          }),
                          const SizedBox(height: 15),
                        ],

                        // Hobbies
                        if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                          _buildSectionHeader("INTERESTS & HOBBIES"),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: hobbies.map((hobby) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xffEFEBF6),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  hobby.substring(
                                      0, hobby.length > 20 ? 20 : hobby.length),
                                  style: const TextStyle(fontSize: 10),
                                ),
                              );
                            }).toList(),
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

  Widget _buildHeader(BuildContext context, Size size) {
    return Center(
      child: Column(
        children: [
          Container(
            // height: 60,
            width: double.infinity,
            color: const Color(0xffEFEBF6),
            padding: const EdgeInsets.symmetric(
              vertical: 6,
              horizontal: 12,
            ),
            child: Center(
              child: Text(
                personalInfo.fullName.isNotEmpty
                    ? personalInfo.fullName.substring(
                        0,
                        personalInfo.fullName.length > 30
                            ? 30
                            : personalInfo.fullName.length)
                    : '',
                style: TextStyle(
                  fontSize: size.width < 390 ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                softWrap: true,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 6),
          // Contact info in a single line
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: _buildContactRow(),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow() {
    List<String> contacts = [];

    if (personalInfo.phone.isNotEmpty) {
      contacts.add(personalInfo.phone.substring(
          0, personalInfo.phone.length > 15 ? 15 : personalInfo.phone.length));
    }
    if (personalInfo.email.isNotEmpty) {
      contacts.add(personalInfo.email.substring(
          0, personalInfo.email.length > 150 ? 150 : personalInfo.email.length));
    }
    if (personalInfo.linkedIn.isNotEmpty) {
      contacts.add(personalInfo.linkedIn.substring(
          0, personalInfo.linkedIn.length > 50 ? 50 : personalInfo.linkedIn.length));
    }
    if (personalInfo.location.isNotEmpty) {
      contacts.add(personalInfo.location.substring(
          0, personalInfo.location.length > 30 ? 30 : personalInfo.location.length));
    }
    if (personalInfo.website.isNotEmpty) {
      contacts.add(personalInfo.website.substring(
          0, personalInfo.website.length > 50 ? 50 : personalInfo.website.length));
    }

    if (contacts.isEmpty) return const SizedBox.shrink();

    List<Widget> children = [];
    for (var i = 0; i < contacts.length; i++) {
      children.add(Text(
        contacts[i],
        style: const TextStyle(fontSize: 11),
        softWrap: true,
      ));
      if (i != contacts.length - 1) {
        children.add(const Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: SizedBox(
            width: 6,
            height: 6,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black54,
              ),
            ),
          ),
        ));
      }
    }

    return Center(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.center,
        children: children,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      color: const Color(0xffEFEBF6),
      padding: const EdgeInsets.all(6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  List<Widget> _buildSkillsByCategory() {
    // Group skills by categories based on keywords
    final Map<String, List<String>> categorizedSkills = {};

    for (var skill in skills) {
      String category = _getSkillCategory(skill);
      if (!categorizedSkills.containsKey(category)) {
        categorizedSkills[category] = [];
      }
      categorizedSkills[category]!.add(skill);
    }

    List<Widget> result = [];
    categorizedSkills.forEach((category, items) {
      result.add(_buildSkillsCategory(
        category: category,
        items: items,
      ));
    });

    return result;
  }

  String _getSkillCategory(String skill) {
    final skillLower = skill.toLowerCase();
    if (skillLower.contains('flutter') ||
        skillLower.contains('dart') ||
        skillLower.contains('mobile') ||
        skillLower.contains('android') ||
        skillLower.contains('ios')) {
      return 'Flutter & Dart';
    } else if (skillLower.contains('firebase') ||
        skillLower.contains('auth') ||
        skillLower.contains('firestore') ||
        skillLower.contains('storage') ||
        skillLower.contains('cloud function')) {
      return 'Firebase Suite';
    } else if (skillLower.contains('backend') ||
        skillLower.contains('node') ||
        skillLower.contains('laravel') ||
        skillLower.contains('api') ||
        skillLower.contains('graphql') ||
        skillLower.contains('express')) {
      return 'Backend Development';
    } else if (skillLower.contains('state') ||
        skillLower.contains('provider') ||
        skillLower.contains('riverpod') ||
        skillLower.contains('bloc') ||
        skillLower.contains('getx')) {
      return 'State Management';
    } else if (skillLower.contains('devops') ||
        skillLower.contains('ci/cd') ||
        skillLower.contains('docker') ||
        skillLower.contains('kubernetes') ||
        skillLower.contains('deployment')) {
      return 'DevOps & Deployment';
    } else if (skillLower.contains('database') ||
        skillLower.contains('mysql') ||
        skillLower.contains('postgresql') ||
        skillLower.contains('mongodb') ||
        skillLower.contains('sqlite')) {
      return 'Databases';
    } else if (skillLower.contains('git') ||
        skillLower.contains('version') ||
        skillLower.contains('github') ||
        skillLower.contains('bitbucket')) {
      return 'Version Control';
    } else if (skillLower.contains('jira') ||
        skillLower.contains('trello') ||
        skillLower.contains('clickup') ||
        skillLower.contains('agile') ||
        skillLower.contains('scrum')) {
      return 'Project Tools';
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
                      color: Color(0x1AA2383F), // 10% opacity of #A2383F
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Color(0x4DA2383F), // 30% opacity of #A2383F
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
              Text(
                date,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 2),
          if (location.isNotEmpty)
            Text(
              location,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade700,
              ),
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
              Text(
                date,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 2),
          if (location.isNotEmpty || location2.isNotEmpty)
            Text(
              '$location${location.isNotEmpty && location2.isNotEmpty ? ' - ' : ''}$location2',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade700,
              ),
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
                Text(
                  date,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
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

  Widget _buildCertEntry({
    required String name,
    required String organization,
    required String date,
    required String expiryDate,
    required String credentialId,
    required String link,
  }) {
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
                  name,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              if (date.isNotEmpty)
                Text(
                  '$date${expiryDate.isNotEmpty ? '-$expiryDate' : ''}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
            ],
          ),
          if (organization.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              organization,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            ),
          ],
          if (credentialId.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text('Credential ID: $credentialId',
                style: const TextStyle(fontSize: 11)),
          ],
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