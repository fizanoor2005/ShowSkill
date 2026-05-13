import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class BasicTemplate extends ResumeTemplate {
  const BasicTemplate({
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

    return Column(
      children: [
        Container(
          child: Column(
            children: [
              Column(
                children: [
                  _buildHeader(context, size),
                  Container(
                    child: _buildContent(context, size),
                  ),

                  // EXPERIENCE Section (detailed)
                  if (experiences.isNotEmpty) ...[
                    _buildSectionHeader('EXPERIENCE'),
                    const SizedBox(height: 3),
                    _buildDivider(),
                    ...experiences.map((exp) {
                      return _buildDetailedExperience(exp, size);
                    }),
                  ],

                  // PROJECTS Section
                  if (projects.any((project) =>
                      project.name.isNotEmpty || project.description.isNotEmpty)) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Row(
                        children: [
                          Text(
                            'PROJECTS (MOBILE APPLICATION)',
                            style: const TextStyle(
                              color: Color(0xff384c41),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: _buildDivider(),
                    ),
                    ...projects
                        .where((project) =>
                            project.name.isNotEmpty || project.description.isNotEmpty)
                        .map((project) {
                      return _buildProjectEntry(project, size);
                    }),
                  ],

                  // Additional projects if any from the list
                  const SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, Size size) {
  return Container(
    // height: 150,
    width: double.infinity,
    color: const Color(0xffB9CDC2),
    child: Padding(
      padding:  EdgeInsets.only(top:size.height * 0.02, bottom: size.height * 0.02,left: size.width * 0.01, right: size.width * 0.01),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width * 0.4,
               
                child: Column(
      
                  children: [
                    Text(
                      personalInfo.fullName.isNotEmpty
                          ? personalInfo.fullName.substring(
                              0,
                              personalInfo.fullName.length > 30
                                  ? 30
                                  : personalInfo.fullName.length).toUpperCase()
                          : '',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                personalInfo.info.isNotEmpty
                    ? personalInfo.info.substring(
                        0,
                        personalInfo.info.length > 60
                            ? 60
                            : personalInfo.info.length)
                    : '',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 9,
                  fontWeight: FontWeight.normal,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 8),
          
          // First Row - Phone and LinkedIn
          if (personalInfo.phone.isNotEmpty ||
              personalInfo.linkedIn.isNotEmpty)
            SizedBox(
              width: size.width * 0.95,
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 4,
                children: [
                  if (personalInfo.phone.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildDot(4, Colors.black),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            personalInfo.phone.substring(
                                0,
                                personalInfo.phone.length > 15
                                    ? 15
                                    : personalInfo.phone.length),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  if (personalInfo.linkedIn.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildDot(4, Colors.black),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            personalInfo.linkedIn.substring(
                                0,
                                personalInfo.linkedIn.length > 50
                                    ? 50
                                    : personalInfo.linkedIn.length),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          
          // Second Row - Email, Location and Website
          if (personalInfo.email.isNotEmpty ||
              personalInfo.location.isNotEmpty ||
              personalInfo.website.isNotEmpty)
            SizedBox(
              width: size.width * 0.95,
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 4,
                children: [
                  if (personalInfo.email.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildDot(4, Colors.black),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            personalInfo.email.substring(
                                0,
                                personalInfo.email.length > 30
                                    ? 30
                                    : personalInfo.email.length),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  if (personalInfo.location.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildDot(4, Colors.black),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            personalInfo.location.substring(
                                0,
                                personalInfo.location.length > 30
                                    ? 30
                                    : personalInfo.location.length),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                            softWrap: true,
                          ),
                        ),
                      ],
                    ),
                  if (personalInfo.website.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildDot(4, Colors.black),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            personalInfo.website.substring(
                                0,
                                personalInfo.website.length > 50
                                    ? 50
                                    : personalInfo.website.length),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                            softWrap: true,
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
  );
}
  Widget _buildContent(BuildContext context, Size size) {
    return Column(
      children: [
        // OBJECTIVE Section
        if (personalInfo.professionalSummary.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Row(
              children: [
                Text(
                  'OBJECTIVE',
                  style: const TextStyle(
                    color: Color(0xff384c41),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: _buildDivider(),
          ),
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.012),
            child: Row(
              children: [
                Expanded(
                  child: buildDescriptionBlock(
                    text: personalInfo.professionalSummary.substring(
                      0,
                      personalInfo.professionalSummary.length > 500
                          ? 500
                          : personalInfo.professionalSummary.length,
                    ),
                    isBulletFormat: personalInfo.isBulletFormat,
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                    bulletColor: Colors.black,
                    maxLineLength: 200,
                  ),
                ),
              ],
            ),
          ),
        ],

        // WORK Section
        // if (experiences.any((exp) =>
        //     exp.jobTitle.isNotEmpty ||
        //     exp.company.isNotEmpty ||
        //     exp.startDate.isNotEmpty)) ...[
        //   Padding(
        //     padding: const EdgeInsets.only(top: 16),
        //     child: Row(
        //       children: [
        //         Text(
        //           'WORK',
        //           style: const TextStyle(
        //             color: Color(0xff384c41),
        //             fontSize: 10,
        //             fontWeight: FontWeight.bold,
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        //   Padding(
        //     padding: const EdgeInsets.only(top: 3),
        //     child: _buildDivider(),
        //   ),
        //   ...experiences
        //       .where((exp) =>
        //           exp.jobTitle.isNotEmpty ||
        //           exp.company.isNotEmpty ||
        //           exp.startDate.isNotEmpty)
        //       .map((exp) {
        //     return _buildWorkEntry(exp, size);
        //   }).toList(),
        // ],

        // EDUCATION Section
        if (education.any((edu) =>
            edu.degree.isNotEmpty ||
            edu.school.isNotEmpty ||
            edu.graduationDate.isNotEmpty)) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                Text(
                  'EDUCATION',
                  style: const TextStyle(
                    color: Color(0xff384c41),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: _buildDivider(),
          ),
          ...education
              .where((edu) =>
                  edu.degree.isNotEmpty ||
                  edu.school.isNotEmpty ||
                  edu.graduationDate.isNotEmpty)
              .map((edu) {
            return _buildEducationEntry(edu, size);
          }),
        ],

        // SKILLS Section
        if (skills.any((skill) => skill.isNotEmpty)) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                Text(
                  'SKILLS',
                  style: const TextStyle(
                    color: Color(0xff384c41),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: _buildDivider(),
          ),
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.012),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildSkillsGrid(),
            ),
          ),
        ],

        // CERTIFICATION Section
        if (certifications.any((cert) =>
            cert.name.isNotEmpty ||
            cert.organization.isNotEmpty ||
            cert.issueDate.isNotEmpty)) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                Text(
                  'CERTIFICATION',
                  style: const TextStyle(
                    color: Color(0xff384c41),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: _buildDivider(),
          ),
          ...certifications
              .where((cert) =>
                  cert.name.isNotEmpty ||
                  cert.organization.isNotEmpty ||
                  cert.issueDate.isNotEmpty)
              .map((cert) {
            return _buildCertificationEntry(cert, size);
          }),
        ],

        // HOBBIES Section
        if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                Text(
                  'HOBBIES',
                  style: const TextStyle(
                    color: Color(0xff384c41),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: _buildDivider(),
          ),
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.012),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    hobbies.join(', '),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
       
        ],
      ],
    );
  }

  Widget _buildWorkEntry(dynamic exp, Size size) {
    String location = exp.company.isNotEmpty ? exp.company : '';
    if (exp.website?.isNotEmpty ?? false) {
      location = location.isNotEmpty
          ? '$location | ${exp.website}'
          : (exp.website ?? '');
    }
    
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exp.jobTitle.isNotEmpty
                    ? '${exp.jobTitle.substring(0, exp.jobTitle.length > 30 ? 30 : exp.jobTitle.length)},'
                    : '',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: size.width * 0.180),
              Expanded(
                child: Text(
                  '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 9,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (exp.company.isNotEmpty)
          Row(
            children: [
              Text(
                exp.company.substring(
                    0, exp.company.length > 50 ? 50 : exp.company.length),
                style: const TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                  fontSize: 8,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        const SizedBox(height: 1),
        if (exp.website?.isNotEmpty ?? false)
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Row(
              children: [
                Text(
                  exp.website!.substring(
                      0, exp.website!.length > 50 ? 50 : exp.website!.length),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 8,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildEducationEntry(dynamic edu, Size size) {
    String detail = edu.fieldOfStudy.isNotEmpty ? edu.fieldOfStudy : '';
    if (edu.gpa.isNotEmpty) {
      detail = detail.isNotEmpty
          ? '$detail - GPA: ${edu.gpa}'
          : 'GPA: ${edu.gpa}';
    }
    
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  edu.degree.isNotEmpty
                      ? '${edu.degree.substring(0, edu.degree.length > 50 ? 50 : edu.degree.length)},'
                      : '',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                edu.graduationDate,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 9,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
        if (edu.school.isNotEmpty)
          Row(
            children: [
              Expanded(
                child: Text(
                  edu.school.substring(
                      0, edu.school.length > 50 ? 50 : edu.school.length),
                  style: const TextStyle(
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                    fontSize: 8,
                    fontWeight: FontWeight.normal,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        if (edu.location.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.005),
            child: Row(
              children: [
                Text(
                  edu.location.substring(
                      0, edu.location.length > 50 ? 50 : edu.location.length),
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 8,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        if (detail.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.005),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    detail,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (edu.description.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.005),
            child: buildDescriptionBlock(
              text: edu.description.substring(
                0,
                edu.description.length > 300 ? 300 : edu.description.length,
              ),
              isBulletFormat: edu.isBulletFormat,
              textStyle: const TextStyle(
                color: Colors.black,
                fontSize: 8,
                fontWeight: FontWeight.normal,
              ),
              bulletColor: Colors.black,
              maxLineLength: 200,
            ),
          ),
      ],
    );
  }

  Widget _buildCertificationEntry(dynamic cert, Size size) {
    String certLink = cert.link ?? '';
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 4,
                  children: [
                    if (cert.name.isNotEmpty)
                      Text(
                        '${cert.name.substring(0, cert.name.length > 30 ? 30 : cert.name.length)},',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    if (cert.organization.isNotEmpty)
                      Text(
                        cert.organization.substring(0, cert.organization.length > 30 ? 30 : cert.organization.length),
                        style: const TextStyle(
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 9,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? '-${cert.expiryDate}' : ''}',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 9,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 3),
        if ((cert.credentialId ?? '').isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Credential ID: ${cert.credentialId}',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
        if (certLink.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    certLink.substring(
                        0, certLink.length > 50 ? 50 : certLink.length),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 8,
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

  Widget _buildDetailedExperience(dynamic exp, Size size) {
    String location = exp.company.isNotEmpty ? exp.company : '';
    if (exp.website?.isNotEmpty ?? false) {
      location = location.isNotEmpty
          ? '$location ${exp.website}'
          : (exp.website ?? '');
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  exp.jobTitle.isNotEmpty
                      ? exp.jobTitle.substring(
                          0, exp.jobTitle.length > 50 ? 50 : exp.jobTitle.length)
                      : '',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (location.isNotEmpty)
          Row(
            children: [
              Expanded(
                child: Text(
                  location,
                  style: const TextStyle(
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                    fontSize: 8,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        const SizedBox(height: 1),
        Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Row(
            children: [
              Text(
                '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 8,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
        if ((exp.description ?? '').toString().isNotEmpty) ...[
          const SizedBox(height: 4),
          buildDescriptionBlock(
            text: (exp.description ?? '').toString(),
            isBulletFormat: exp.isBulletFormat,
            textStyle: const TextStyle(
              color: Colors.black,
              fontSize: 8,
              fontWeight: FontWeight.normal,
            ),
            bulletColor: Colors.black,
            maxLineLength: 200,
          ),
        ],
      ],
    );
  }

  Widget _buildProjectEntry(dynamic project, Size size) {
    final techs = (project.technologies ?? []).join(', ');
    final link = project.link ?? '';
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: size.height * 0.012),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  project.name.isNotEmpty
                      ? project.name.substring(
                          0, project.name.length > 50 ? 50 : project.name.length)
                      : '',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 3),
        if (techs.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    techs.substring(0, techs.length > 100 ? 100 : techs.length),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (link.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    link.substring(0, link.length > 50 ? 50 : link.length),
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if ((project.description ?? '').isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: size.height * 0.012),
            child: buildDescriptionBlock(
              text: project.description.substring(
                0,
                project.description.length > 500 ? 500 : project.description.length,
              ),
              isBulletFormat: project.isBulletFormat,
              textStyle: const TextStyle(
                color: Colors.black,
                fontSize: 8,
                fontWeight: FontWeight.normal,
              ),
              bulletColor: Colors.black,
              maxLineLength: 200,
            ),
          ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xff384c41),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: const Color(0xff384c41),
      thickness: 1,
      height: 0,
      indent: 0,
      endIndent: 0,
    );
  }

  List<Widget> _buildSkillsGrid() {
    List<Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();
    
    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length
          ? startIndex + itemsPerColumn
          : skills.length;
      
      if (startIndex < skills.length) {
        columns.add(
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildSkillsColumn(startIndex, endIndex),
            ),
          ),
        );
      } else {
        columns.add(const Expanded(child: SizedBox.shrink()));
      }
    }
    
    return columns;
  }

  List<Widget> _buildSkillsColumn(int start, int end) {
    List<Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        Padding(
          padding: EdgeInsets.only(top: i == start ? 0 : 4),
          child: Row(
            children: [
              _buildDot(3, const Color(0xff384c41)),
              Expanded(
                child: Text(
                  ' ${skills[i].substring(0, skills[i].length > 20 ? 20 : skills[i].length)}',
                  style: const TextStyle(fontSize: 8),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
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