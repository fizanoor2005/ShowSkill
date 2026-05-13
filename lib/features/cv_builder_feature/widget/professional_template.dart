import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class ProfessionalTemplate extends ResumeTemplate {
  const ProfessionalTemplate({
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
      child: Column(
        children: [
          Container(
            child: Center(
              child: SizedBox(
                width: s.width * 0.70,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    const SizedBox(height: 16),

                    // PROFESSIONAL SUMMARY Section
                    if (personalInfo.professionalSummary.isNotEmpty) ...[
                      _buildSectionTitle('PROFESSIONAL SUMMARY'),
                      _buildDivider(),
                      const SizedBox(height: 10),
                      buildDescriptionBlock(
                        text: personalInfo.professionalSummary.isNotEmpty
                            ? personalInfo.professionalSummary.substring(
                                0,
                                personalInfo.professionalSummary.length > 500
                                    ? 500
                                    : personalInfo.professionalSummary.length,
                              )
                            : "",
                        isBulletFormat: personalInfo.isBulletFormat,
                        textStyle: const TextStyle(fontSize: 10),
                        maxLineLength: 200,
                      ),
                      const SizedBox(height: 20),
                    ],

                    // EDUCATION Section
                    if (education.any((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty)) ...[
                      _buildSectionTitle('EDUCATION'),
                      _buildDivider(),
                      const SizedBox(height: 2),
                      ...education.where((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty).map((edu) {
                        return _buildEduEntry(
                          school: edu.degree.isNotEmpty ? edu.degree : '',
                          location: edu.school.isNotEmpty ? edu.school : '',
                          date: edu.graduationDate,
                          detail: edu.fieldOfStudy.isNotEmpty ? edu.fieldOfStudy : '',
                          location2: edu.location.isNotEmpty ? edu.location : '',
                          gpa: edu.gpa.isNotEmpty ? edu.gpa : '',
                          description: edu.description,
                          isBulletFormat: edu.isBulletFormat,
                        );
                      }),
                      const SizedBox(height: 10),
                    ],

                    // EXPERIENCE Section
                    if (experiences.isNotEmpty) ...[
                      _buildSectionTitle('EXPERIENCE'),
                      _buildDivider(),
                      const SizedBox(height: 2),
                      ...experiences.map((exp) {
                        return _buildJobEntry(
                          title: exp.jobTitle.isNotEmpty ? exp.jobTitle : '',
                          location: exp.company.isNotEmpty ? exp.company : '',
                          website: exp.website ?? '',
                          date: '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                          description: exp.description.isNotEmpty ? exp.description : '',
                          isBulletFormat: exp.isBulletFormat,
                        );
                      }),
                      const SizedBox(height: 10),
                    ],

                    // CORE SKILLS Section
                    if (skills.any((skill) => skill.isNotEmpty)) ...[
                      _buildSectionTitle('CORE SKILLS'),
                      _buildDivider(),
                      const SizedBox(height: 2),
                      ..._buildSkillEntries(),
                      const SizedBox(height: 10),
                    ],

                    // PROJECTS Section
                    if (projects.any((project) => project.name.isNotEmpty || project.description.isNotEmpty)) ...[
                      _buildSectionTitle('PROJECTS'),
                      _buildDivider(),
                      const SizedBox(height: 2),
                      if (projects.any((p) => p.name.isNotEmpty))
                        Text(
                          "Mobile Applications",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      const SizedBox(height: 2),
                      ...projects.where((project) => project.name.isNotEmpty || project.description.isNotEmpty).map((project) {
                        final techs = (project.technologies ?? []).join(', ');
                        return _buildProjectEntry(
                          title: project.name.isNotEmpty ? project.name : '',
                          type: techs.isNotEmpty ? techs : 'Project',
                          description: project.description.isNotEmpty ? project.description : '',
                          link: project.link ?? '',
                          date: '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
                          isBulletFormat: project.isBulletFormat,
                        );
                      }),
                      const SizedBox(height: 10),
                    ],

                    // CERTIFICATION Section
                    if (certifications.any((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty)) ...[
                      _buildSectionTitle('CERTIFICATIONS'),
                      _buildDivider(),
                      const SizedBox(height: 2),
                      ...certifications.where((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty).map((cert) {
                        return _buildCertEntry(
                          name: cert.name.isNotEmpty ? cert.name : '',
                          organization: cert.organization.isNotEmpty ? cert.organization : '',
                          date: cert.issueDate ?? '',
                          expiryDate: cert.expiryDate ?? '',
                          credentialId: cert.credentialId ?? '',
                          link: cert.link ?? '',
                        );
                      }),
                      const SizedBox(height: 10),
                    ],

                    // HOBBIES Section
                    if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                      _buildSectionTitle('HOBBIES & INTERESTS'),
                      _buildDivider(),
                      const SizedBox(height: 10),
                      Text(
                        hobbies.join(', '),
                        style: const TextStyle(fontSize: 10),
                      ),
                      const SizedBox(height: 20),
                    ],

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          personalInfo.fullName.isNotEmpty
              ? personalInfo.fullName.substring(0, personalInfo.fullName.length > 30 ? 30 : personalInfo.fullName.length).toUpperCase()
              : '',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 0),
        if (personalInfo.info.isNotEmpty)
          Text(
            personalInfo.info.substring(0, personalInfo.info.length > 60 ? 60 : personalInfo.info.length),
            style: const TextStyle(fontSize: 10),
          ),
        if (personalInfo.phone.isNotEmpty)
          Text(
            personalInfo.phone.substring(0, personalInfo.phone.length > 15 ? 15 : personalInfo.phone.length),
            style: const TextStyle(fontSize: 10),
          ),
        if (personalInfo.email.isNotEmpty)
          Text(
            personalInfo.email.substring(0, personalInfo.email.length > 30 ? 30 : personalInfo.email.length),
            style: const TextStyle(fontSize: 10),
          ),
        if (personalInfo.linkedIn.isNotEmpty)
          Text(
            personalInfo.linkedIn.substring(0, personalInfo.linkedIn.length > 50 ? 50 : personalInfo.linkedIn.length),
            style: const TextStyle(fontSize: 10),
          ),
        if (personalInfo.location.isNotEmpty)
          Text(
            personalInfo.location.substring(0, personalInfo.location.length > 30 ? 30 : personalInfo.location.length),
            style: const TextStyle(fontSize: 10),
          ),
        if (personalInfo.website.isNotEmpty)
          Text(
            personalInfo.website.substring(0, personalInfo.website.length > 50 ? 50 : personalInfo.website.length),
            style: const TextStyle(fontSize: 10),
          ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 2,
      width: double.infinity,
      color: Colors.black,
    );
  }

  Widget _buildEduEntry({
    required String school,
    required String location,
    required String date,
    required String detail,
    String location2 = '',
    String gpa = '',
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
          if (gpa.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text('GPA: $gpa', style: const TextStyle(fontSize: 11)),
          ],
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
    required String website,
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
          if (location.isNotEmpty || website.isNotEmpty)
            Text(
              '$location${location.isNotEmpty && website.isNotEmpty ? ' ' : ''}$website',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            ),
          const SizedBox(height: 4),
          if (description.isNotEmpty)
            buildDescriptionBlock(
              text: description,
              isBulletFormat: isBulletFormat,
              textStyle: const TextStyle(fontSize: 11),
              maxLineLength: 200,
            ),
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
      padding: const EdgeInsets.symmetric(vertical: 8),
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
            Text('Credential ID: $credentialId', style: const TextStyle(fontSize: 11)),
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

  List<Widget> _buildSkillEntries() {
    List<Widget> entries = [];
    
    // Group skills with descriptions - since we don't have skill descriptions in the data model,
    // we'll just display the skills as a list with descriptions from the original design pattern
    for (int i = 0; i < skills.length; i++) {
      // Create a generic description based on the skill name
      String description = _getSkillDescription(skills[i]);
      entries.add(
        _buildSkillEntry(
          skill: skills[i].substring(0, skills[i].length > 20 ? 20 : skills[i].length),
          description: description,
        ),
      );
    }
    
    return entries;
  }

  String _getSkillDescription(String skill) {
    // Map common skills to descriptions based on the original design
    final skillLower = skill.toLowerCase();
    if (skillLower.contains('flutter') || skillLower.contains('dart')) {
      return 'Cross-Platform Development, iOS & Android';
    } else if (skillLower.contains('firebase')) {
      return 'Auth, Firestore, Storage, Cloud Functions, Messaging';
    } else if (skillLower.contains('backend')) {
      return 'Node.js, Laravel, REST, GraphQL, Express.js';
    } else if (skillLower.contains('state')) {
      return 'Provider, Riverpod, BLoC, GetX, Cubit';
    } else if (skillLower.contains('devops') || skillLower.contains('deployment')) {
      return 'CI/CD, Docker, GitHub Actions, App Store/Play Store';
    } else if (skillLower.contains('ai') || skillLower.contains('ml')) {
      return 'TensorFlow Lite, Firebase ML Kit, OpenAI APIs';
    } else if (skillLower.contains('database')) {
      return 'MySQL, PostgreSQL, MongoDB, SQLite';
    } else if (skillLower.contains('version') || skillLower.contains('git')) {
      return 'Git, GitHub, GitLab, Bitbucket';
    } else if (skillLower.contains('project') || skillLower.contains('jira')) {
      return 'Jira, Trello, ClickUp, Agile/Scrum';
    } else if (skillLower.contains('push') || skillLower.contains('notification')) {
      return 'FCM, OneSignal, Local Notifications';
    } else {
      return 'Professional expertise in $skill';
    }
  }

  Widget _buildSkillEntry({
    required String skill,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              skill,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(description, style: const TextStyle(fontSize: 10)),
          ),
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