import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showskill/core/models/resume_model.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class MinimalistTemplate extends StatelessWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<String> hobbies;
  final double scaleFactor;
  final bool isMobile;

  const MinimalistTemplate({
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
    return Material(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Colors.white,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Name centered
              Text(
                personalInfo.fullName.isNotEmpty
                    ? personalInfo.fullName.toUpperCase()
                    : '',
                style: GoogleFonts.openSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF004F8B),
                ),
              ),
              
              const SizedBox(height: 2),

              // Job title / headline under name
              if (personalInfo.info.isNotEmpty)
                Text(
                  personalInfo.info,
                  style: GoogleFonts.openSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),

              const SizedBox(height: 10),
              
              // Contact info with dots (centered) - First row
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  if (personalInfo.location.isNotEmpty)
                    _buildContactChip(personalInfo.location),
                  if (personalInfo.email.isNotEmpty)
                    _buildContactChip(personalInfo.email),
                  if (personalInfo.phone.isNotEmpty)
                    _buildContactChip(personalInfo.phone),
                ],
              ),
              
              const SizedBox(height: 2),
              
              // Second row - LinkedIn and website
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  if (personalInfo.linkedIn.isNotEmpty)
                    _buildContactChip(personalInfo.linkedIn),
                  if (personalInfo.website.isNotEmpty)
                    _buildContactChip(personalInfo.website),
                ],
              ),
              
              const SizedBox(height: 20),

              // PROFILE SECTION (OBJECTIVE in CreativeTemplate)
              if (personalInfo.professionalSummary.isNotEmpty) ...[
                _buildSectionTitle("PROFILE"),
                const SizedBox(height: 15),
                // Make the profile paragraph left-aligned (start), not centered
                SizedBox(
                  width: double.infinity,
                  child: buildDescriptionBlock(
                    text: personalInfo.professionalSummary,
                    isBulletFormat: personalInfo.isBulletFormat,
                    textStyle: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLineLength: 200,
                  ),
                ),
                const SizedBox(height: 15),
              ],

              // WORK EXPERIENCE SECTION
              if (experiences.any((e) => 
                e.jobTitle.isNotEmpty || 
                e.company.isNotEmpty || 
                e.startDate.isNotEmpty || 
                e.endDate.isNotEmpty || 
                e.description.isNotEmpty
              )) ...[
                _buildSectionTitle("WORK EXPERIENCE"),
                const SizedBox(height: 15),
                ...experiences.where((exp) => 
                  exp.jobTitle.isNotEmpty || 
                  exp.company.isNotEmpty || 
                  exp.startDate.isNotEmpty
                ).map((exp) => _buildExperienceItem(exp)),
              ],

              // PROJECTS SECTION (with all project details)
              if (projects.any((project) => 
                project.name.isNotEmpty || 
                project.description.isNotEmpty
              )) ...[
                _buildSectionTitle("PROJECTS"),
                const SizedBox(height: 15),
                ...projects.where((project) => 
                  project.name.isNotEmpty || 
                  project.description.isNotEmpty ||
                  project.technologies.isNotEmpty ||
                  (project.startDate ?? '').isNotEmpty ||
                  (project.endDate ?? '').isNotEmpty ||
                  (project.link ?? '').isNotEmpty
                ).map((project) => _buildProjectItem(project)),
              ],

              // EDUCATION AND QUALIFICATIONS SECTION
              if (education.any((edu) => 
                edu.degree.isNotEmpty || 
                edu.school.isNotEmpty || 
                edu.graduationDate.isNotEmpty ||
                edu.location.isNotEmpty ||
                edu.fieldOfStudy.isNotEmpty ||
                edu.gpa.isNotEmpty ||
                edu.description.isNotEmpty
              )) ...[
                _buildSectionTitle("EDUCATION AND QUALIFICATIONS"),
                const SizedBox(height: 15),
                ...education.where((edu) => 
                  edu.degree.isNotEmpty || 
                  edu.school.isNotEmpty || 
                  edu.graduationDate.isNotEmpty
                ).map((edu) => _buildEducationItem(edu)),
              ],

              // SKILLS & STRENGTHS SECTION
              if (skills.any((skill) => skill.isNotEmpty)) ...[
                _buildSectionTitle("SKILLS & STRENGTHS"),
                const SizedBox(height: 15),
                ...skills.map((skill) => _buildBulletPoint(skill)).toList(),
              ],

             
              // HOBBIES SECTION
              if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                const SizedBox(height: 20),
                _buildSectionTitle("HOBBIES"),
                const SizedBox(height: 15),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: hobbies.map((hobby) => 
                    Row(
                      // mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildDot(3, Colors.black),
                        const SizedBox(width: 2),
                        Text(
                          hobby,
                          style: GoogleFonts.openSans(
                            fontSize: 7,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )
                  ).toList(),
                ),
              ],

              // CERTIFICATIONS SECTION (full details)
              if (certifications.any((cert) => 
                cert.name.isNotEmpty || 
                cert.organization.isNotEmpty || 
                cert.issueDate.isNotEmpty ||
                (cert.expiryDate ?? '').isNotEmpty ||
                (cert.link ?? '').isNotEmpty ||
                (cert.credentialId ?? '').isNotEmpty
              )) ...[
                const SizedBox(height: 20),
                _buildSectionTitle("CERTIFICATIONS"),
                const SizedBox(height: 15),
                ...certifications.map((cert) => _buildCertificationItem(cert)),
              ],

             
              ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactChip(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 5,
          width: 5,
          decoration: BoxDecoration(
            color: Colors.blue[800],
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 2),
        Flexible(
          child: Text(
            "$text ",
            softWrap: true,
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w600,
              color: Colors.blue[800],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "$title ",
          style: GoogleFonts.openSans(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF25669C),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: const Color(0xFF25669C),
          ),
        ),
      ],
    );
  }

  Widget _buildExperienceItem(Experience exp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                  ),
                ),
              ),
              Text(
                '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          
          // Company and location on same line (like in CreativeTemplate)
          if (exp.company.isNotEmpty || exp.location.isNotEmpty)
            Text(
              '${exp.company}${exp.company.isNotEmpty && exp.location.isNotEmpty ? ' - ' : ''}${exp.location}',
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
              ),
            ),
          
          // Website
          if (exp.website?.isNotEmpty ?? false) ...[
            const SizedBox(height: 2),
            Text(
              exp.website!,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          
          const SizedBox(height: 2),
          
          // Description with bullet points
          if (exp.description.isNotEmpty)
            buildDescriptionBlock(
              text: exp.description,
              isBulletFormat: exp.isBulletFormat,
              textStyle: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
              maxLineLength: 200,
            ),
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
          // Project name and dates
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  project.name,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if ((project.startDate ?? '').isNotEmpty || (project.endDate ?? '').isNotEmpty)
                Text(
                  '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' - ${project.endDate}' : ''}',
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          
          // Technologies
          if (techs.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              techs,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          
          // Link
          if (link.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              link,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          
          const SizedBox(height: 2),
          
          // Description
          if (project.description.isNotEmpty)
            buildDescriptionBlock(
              text: project.description,
              isBulletFormat: project.isBulletFormat,
              textStyle: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
              maxLineLength: 200,
            ),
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
                  ),
                ),
                
                // School and location
                if (edu.school.isNotEmpty || edu.location.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      '${edu.school}${edu.school.isNotEmpty && edu.location.isNotEmpty ? ' - ' : ''}${edu.location}',
                      style: GoogleFonts.openSans(
                        fontSize: 7,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                
                // Field of study
                if (edu.fieldOfStudy.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    edu.fieldOfStudy,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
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
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                
                // Description
                if (edu.description.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  buildDescriptionBlock(
                    text: edu.description,
                    isBulletFormat: edu.isBulletFormat,
                    textStyle: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLineLength: 200,
                  ),
                ],
              ],
            ),
          ),
          
          // Graduation date
          if (edu.graduationDate.isNotEmpty)
            Text(
              edu.graduationDate,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCertificationItem(Certification cert) {
    final certLink = cert.link ?? '';
    
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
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
                  ),
                ),
              ),
              if (cert.issueDate.isNotEmpty || (cert.expiryDate?.isNotEmpty ?? false))
                Text(
                  '${cert.issueDate}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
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
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          
          // Credential ID
          if ((cert.credentialId ?? '').isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              'Credential ID: ${cert.credentialId}',
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          
          // Link
          if (certLink.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              certLink,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAwardItem(Certification cert) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 3,
            margin: const EdgeInsets.only(top: 4),
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: Text(
              cert.name,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (cert.issueDate.isNotEmpty)
            Text(
              " - ${cert.issueDate}",
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 3,
            margin: const EdgeInsets.only(top: 4),
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageItem(String language) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 2),
        Text(
          language,
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDot(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}