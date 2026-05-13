import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showskill/core/models/resume_model.dart';

class AcademicTemplate extends StatelessWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<String> hobbies;
  final double scaleFactor;
  final bool isMobile;

  const AcademicTemplate({
    super.key,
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

  @override
  Widget build(BuildContext context) {
    final filteredExperiences = experiences.where(_hasExperienceData).toList();
    final filteredEducation = education.where(_hasEducationData).toList();
    final filteredProjects = projects.where(_hasProjectData).toList();
    final filteredCertifications = certifications
        .where(_hasCertificationData)
        .toList();
    final filteredSkills = skills
        .where((skill) => skill.trim().isNotEmpty)
        .toList();
    final filteredHobbies = hobbies
        .where((hobby) => hobby.trim().isNotEmpty)
        .toList();

    final hasPersonalDetails =
        personalInfo.fullName.trim().isNotEmpty ||
        personalInfo.location.trim().isNotEmpty ||
        personalInfo.phone.trim().isNotEmpty ||
        personalInfo.email.trim().isNotEmpty ||
        personalInfo.linkedIn.trim().isNotEmpty ||
        personalInfo.website.trim().isNotEmpty;

    return Material(
      color: Colors.white,
      child: Row(
        children: [
          // Left sidebar - dark blue (AcademicTemplate color)
          Container(width: 30, color: const Color(0xff0D2742)),
          // Main content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 10,
                top: 20,
                right: 30,
                bottom: 20,
              ),
              child: SingleChildScrollView(
                child: Container(
                  width: 520,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and job title/headline (centered)
                      if (personalInfo.fullName.trim().isNotEmpty) ...[
                        Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                personalInfo.fullName.length > 50
                                    ? '${personalInfo.fullName.substring(0, 50)}...'
                                    : personalInfo.fullName,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.openSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                              const SizedBox(height: 6),
                              if (personalInfo.info.trim().isNotEmpty)
                                Text(
                                  personalInfo.info,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.openSans(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey[700],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Personal Details Section
                      if (hasPersonalDetails) ...[
                        _buildSection(
                          title: "Personal Details",
                          child: Column(
                            children: [
                              if (personalInfo.fullName.trim().isNotEmpty)
                                _buildPersonalDetailRow(
                                  "Name",
                                  personalInfo.fullName,
                                ),
                              if (personalInfo.location.trim().isNotEmpty)
                                _buildPersonalDetailRow(
                                  "Address",
                                  personalInfo.location,
                                ),
                              if (personalInfo.phone.trim().isNotEmpty)
                                _buildPersonalDetailRow(
                                  "Phone number",
                                  personalInfo.phone,
                                ),
                              if (personalInfo.email.trim().isNotEmpty)
                                _buildPersonalDetailRow(
                                  "Email address",
                                  personalInfo.email,
                                ),
                              if (personalInfo.linkedIn.trim().isNotEmpty)
                                _buildPersonalDetailRow(
                                  "LinkedIn",
                                  personalInfo.linkedIn,
                                ),
                              if (personalInfo.website.trim().isNotEmpty)
                                _buildPersonalDetailRow(
                                  "Website",
                                  personalInfo.website,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Profile Section
                      if (personalInfo.professionalSummary
                          .trim()
                          .isNotEmpty) ...[
                        _buildSection(
                          title: "Profile",
                          child: personalInfo.isBulletFormat
                              ? Column(
                                  children: personalInfo.professionalSummary
                                      .split('\n')
                                      .where(
                                        (point) => point.trim().isNotEmpty,
                                      )
                                      .map((point) => _buildBulletPoint(point))
                                      .toList(),
                                )
                              : Text(
                                  personalInfo.professionalSummary,
                                  style: GoogleFonts.openSans(
                                    fontSize: 7,
                                    color: Colors.grey[700],
                                  ),
                                  textAlign: TextAlign.justify,
                                ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Work Experience Section
                      if (filteredExperiences.isNotEmpty) ...[
                        _buildSection(
                          title: "Work Experience",
                          child: Column(
                            children: filteredExperiences
                                .map((exp) => _buildExperienceItem(exp))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Projects Section
                      if (filteredProjects.isNotEmpty) ...[
                        _buildSection(
                          title: "Projects",
                          child: Column(
                            children: filteredProjects
                                .map((project) => _buildProjectItem(project))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Education Section
                      if (filteredEducation.isNotEmpty) ...[
                        _buildSection(
                          title: "Education and Qualifications",
                          child: Column(
                            children: filteredEducation
                                .map((edu) => _buildEducationItem(edu))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Skills Section
                      if (filteredSkills.isNotEmpty) ...[
                        _buildSection(
                          title: "Skills",
                          child: Column(
                            children: filteredSkills
                                .map((skill) => _buildSkillItem(skill))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // Hobbies Section
                      if (filteredHobbies.isNotEmpty) ...[
                        _buildSection(
                          title: "HOBBIES",
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: filteredHobbies
                                .take(3)
                                .map((hobby) => _buildHobbyItem(hobby))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],

                      // CERTIFICATIONS SECTION - Complete with all data
                      if (filteredCertifications.isNotEmpty) ...[
                        _buildSection(
                          title: "CERTIFICATIONS",
                          child: Column(
                            children: filteredCertifications
                                .map((cert) => _buildCertificationItem(cert))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Row(
        children: [
          Container(
            width: 110,
            child: Text(
              label,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ),
          // Use a fixed label column width so all values start aligned
          // const SizedBox(width: 110),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: GoogleFonts.openSans(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Divider(color: Colors.grey[400]),
        const SizedBox(height: 5),
        child,
      ],
    );
  }

  Widget _buildExperienceItem(Experience exp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and dates
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  exp.jobTitle,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
              ),
              if (exp.startDate.isNotEmpty || exp.endDate.isNotEmpty)
                Text(
                  '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    color: Colors.grey[700],
                  ),
                ),
            ],
          ),
          // Company
          if (exp.company.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              exp.company,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],

          // Location
          if (exp.location.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              exp.location,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],

          // Website
          if (exp.website?.isNotEmpty ?? false) ...[
            const SizedBox(height: 2),
            Text(
              exp.website!,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],

          // Description
          if (exp.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            if (exp.isBulletFormat)
              ...exp.description
                  .split('\n')
                  .where((point) => point.trim().isNotEmpty)
                  .map((point) => _buildBulletPoint(point))
            else
              Text(
                exp.description,
                style:
                    GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildProjectItem(Project project) {
    final techs = project.technologies.join(', ');
    final link = project.link ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project name
          Text(
            project.name,
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          // Type/Technologies
          if (techs.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              techs,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontStyle: FontStyle.italic,
                color: Colors.grey[700],
              ),
            ),
          ],

          // Dates
          if ((project.startDate ?? '').isNotEmpty ||
              (project.endDate ?? '').isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' - ${project.endDate}' : ''}',
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],

          // Link
          if (link.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              link,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],

          // Description
          if (project.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            if (project.isBulletFormat)
              ...project.description
                  .split('\n')
                  .where((point) => point.trim().isNotEmpty)
                  .map((point) => _buildBulletPoint(point))
            else
              Text(
                project.description,
                style:
                    GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildEducationItem(Education edu) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Degree
                Text(
                  edu.degree,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                // School
                if (edu.school.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    edu.school,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      color: Colors.grey[700],
                    ),
                  ),
                ],

                // Location
                if (edu.location.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    edu.location,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      color: Colors.grey[700],
                    ),
                  ),
                ],

                // Field of study
                if (edu.fieldOfStudy.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    edu.fieldOfStudy,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      color: Colors.grey[700],
                    ),
                  ),
                ],

                // GPA
                if (edu.gpa.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    'GPA: ${edu.gpa}',
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      color: Colors.grey[700],
                    ),
                  ),
                ],

                // Description
                if (edu.description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  if (edu.isBulletFormat)
                    ...edu.description
                        .split('\n')
                        .where((point) => point.trim().isNotEmpty)
                        .map((point) => _buildBulletPoint(point))
                  else
                    Text(
                      edu.description,
                      style: GoogleFonts.openSans(
                        fontSize: 7,
                        color: Colors.grey[700],
                      ),
                    ),
                ],
              ],
            ),
          ),

          // Graduation date
          if (edu.graduationDate.isNotEmpty)
            Text(
              edu.graduationDate,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
        ],
      ),
    );
  }

  Widget _buildSkillItem(String skill) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 3,
            margin: const EdgeInsets.only(top: 4, right: 5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey,
            ),
          ),
          Expanded(
            child: Text(
              skill,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAwardItem(String award, String year) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 3,
                width: 3,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                award,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
          if (year.isNotEmpty)
            Text(
              " - $year",
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 3,
            margin: const EdgeInsets.only(top: 4, right: 5),
            decoration: const BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHobbyItem(String hobby) {
    return Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          hobby,
          style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
        ),
      ],
    );
  }

  // COMPLETE CERTIFICATION ITEM WITH ALL DATA
  Widget _buildCertificationItem(Certification cert) {
    final certLink = cert.link ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Certification name and dates
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  cert.name,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
              ),
              if (cert.issueDate.isNotEmpty ||
                  (cert.expiryDate?.isNotEmpty ?? false))
                Text(
                  '${cert.issueDate}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    color: Colors.grey[700],
                  ),
                ),
            ],
          ),

          // Organization
          if (cert.organization.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              cert.organization,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontStyle: FontStyle.italic,
                color: Colors.grey[700],
              ),
            ),
          ],

          // Credential ID
          if ((cert.credentialId ?? '').isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              'Credential ID: ${cert.credentialId}',
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],

          // Link
          if (certLink.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              certLink,
              style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLanguageItem(String language) {
    return Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          language,
          style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
        ),
      ],
    );
  }

  bool _hasExperienceData(Experience exp) {
    return exp.jobTitle.trim().isNotEmpty ||
        exp.company.trim().isNotEmpty ||
        exp.location.trim().isNotEmpty ||
        exp.startDate.trim().isNotEmpty ||
        exp.endDate.trim().isNotEmpty ||
        exp.description.trim().isNotEmpty ||
        (exp.website?.trim().isNotEmpty ?? false);
  }

  bool _hasEducationData(Education edu) {
    return edu.degree.trim().isNotEmpty ||
        edu.school.trim().isNotEmpty ||
        edu.location.trim().isNotEmpty ||
        edu.graduationDate.trim().isNotEmpty ||
        edu.gpa.trim().isNotEmpty ||
        edu.description.trim().isNotEmpty ||
        edu.fieldOfStudy.trim().isNotEmpty;
  }

  bool _hasProjectData(Project project) {
    final hasTechnologies = project.technologies.any(
      (tech) => tech.trim().isNotEmpty,
    );
    return project.name.trim().isNotEmpty ||
        project.description.trim().isNotEmpty ||
        hasTechnologies ||
        (project.link?.trim().isNotEmpty ?? false) ||
        (project.startDate?.trim().isNotEmpty ?? false) ||
        (project.endDate?.trim().isNotEmpty ?? false);
  }

  bool _hasCertificationData(Certification cert) {
    return cert.name.trim().isNotEmpty ||
        cert.organization.trim().isNotEmpty ||
        cert.issueDate.trim().isNotEmpty ||
        (cert.expiryDate?.trim().isNotEmpty ?? false) ||
        (cert.link?.trim().isNotEmpty ?? false) ||
        (cert.credentialId?.trim().isNotEmpty ?? false);
  }
}
