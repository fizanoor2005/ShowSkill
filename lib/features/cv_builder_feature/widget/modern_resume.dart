import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class ModernTemplate extends ResumeTemplate {
  const ModernTemplate({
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
    return Padding(
      padding: EdgeInsets.all(0),
      child: Container(
        child: Column(
          children: [
            _buildHeader(context),
            _buildContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    var size = MediaQuery.of(context).size;
    
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    personalInfo.fullName.isNotEmpty
                        ? personalInfo.fullName.substring(0, personalInfo.fullName.length > 30 ? 30 : personalInfo.fullName.length).toUpperCase()
                        : '',
                    style: TextStyle(
                      color: Colors.green[800],
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    personalInfo.info.isNotEmpty
                        ? personalInfo.info.substring(0, personalInfo.info.length > 60 ? 60 : personalInfo.info.length)
                        : '',
                    style: TextStyle(
                      color: Colors.green[800],
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              if (personalInfo.phone.isNotEmpty || personalInfo.email.isNotEmpty || personalInfo.linkedIn.isNotEmpty)
                SizedBox(height: 6),
              if (personalInfo.phone.isNotEmpty || personalInfo.email.isNotEmpty)
                Row(
                  children: [
                    if (personalInfo.phone.isNotEmpty) ...[
                      _buildDot(3, Colors.green[800]!),
                      Text(
                        ' ${personalInfo.phone.substring(0, personalInfo.phone.length > 15 ? 15 : personalInfo.phone.length)}',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                    if (personalInfo.phone.isNotEmpty && personalInfo.email.isNotEmpty)
                      SizedBox(width: 8),
                    if (personalInfo.email.isNotEmpty) ...[
                      _buildDot(3, Colors.green[800]!),
                      Text(
                        ' ${personalInfo.email.substring(0, personalInfo.email.length > 30 ? 30 : personalInfo.email.length)}',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ],
                ),
              if (personalInfo.linkedIn.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      _buildDot(3, Colors.green[800]!),
                      Text(
                        ' ${personalInfo.linkedIn.substring(0, personalInfo.linkedIn.length > 50 ? 50 : personalInfo.linkedIn.length)}',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              if (personalInfo.location.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      _buildDot(3, Colors.green[800]!),
                      Text(
                        ' ${personalInfo.location.substring(0, personalInfo.location.length > 30 ? 30 : personalInfo.location.length)}',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              if (personalInfo.website.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      _buildDot(3, Colors.green[800]!),
                      Text(
                        ' ${personalInfo.website.substring(0, personalInfo.website.length > 50 ? 50 : personalInfo.website.length)}',
                        style: TextStyle(
                          color: Colors.green[800],
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    var size = MediaQuery.of(context).size;
    
    return Container(
      child: Column(
        children: [
          SizedBox(height: 28),
          
          // OBJECTIVE SECTION
          if (personalInfo.professionalSummary.isNotEmpty) ...[
            _buildSectionHeader(context, 'OBJECTIVE'),
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.012),
              child: Row(
                children: [
                  Expanded(
                    child: buildDescriptionBlock(
                      text: personalInfo.professionalSummary.isNotEmpty
                          ? personalInfo.professionalSummary.substring(
                              0,
                              personalInfo.professionalSummary.length > 500
                                  ? 500
                                  : personalInfo.professionalSummary.length,
                            )
                          : "",
                      isBulletFormat: personalInfo.isBulletFormat,
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 8,
                        fontWeight: FontWeight.normal,
                      ),
                      bulletColor: Colors.green[800],
                      maxLineLength: 200,
                    ),
                  ),
                ],
              ),
            ),
          ],

          // WORK SECTION
          // if (experiences.any((e) => e.jobTitle.isNotEmpty || e.company.isNotEmpty || e.startDate.isNotEmpty)) ...[
          //   SizedBox(height: 20),
          //   _buildSectionHeader(context, 'WORK'),
          //   ...experiences.where((exp) => exp.jobTitle.isNotEmpty || exp.company.isNotEmpty || exp.startDate.isNotEmpty).map((exp) {
          //     return Column(
          //       children: [
          //         Padding(
          //           padding: EdgeInsets.only(top: size.height * 0.012),
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Text(
          //                 exp.jobTitle.isNotEmpty ? '${exp.jobTitle.substring(0, exp.jobTitle.length > 30 ? 30 : exp.jobTitle.length)},' : '',
          //                 style: TextStyle(
          //                   color: Colors.black,
          //                   fontSize: 8,
          //                   fontWeight: FontWeight.bold,
          //                 ),
          //               ),
          //               Text(
          //                 '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
          //                 style: TextStyle(
          //                   color: Colors.black,
          //                   fontSize: 8,
          //                   fontWeight: FontWeight.normal,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //         if (exp.company.isNotEmpty)
          //           Row(
          //             children: [
          //               Text(
          //                 exp.company.substring(0, exp.company.length > 50 ? 50 : exp.company.length),
          //                 style: TextStyle(
          //                   color: Colors.black,
          //                   fontStyle: FontStyle.italic,
          //                   fontSize: 8,
          //                   fontWeight: FontWeight.normal,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         SizedBox(height: 1),
          //         if (exp.website?.isNotEmpty ?? false)
          //           Padding(
          //             padding: EdgeInsets.only(top: 0),
          //             child: Row(
          //               children: [
          //                 Text(
          //                   exp.website!.substring(0, exp.website!.length > 50 ? 50 : exp.website!.length),
          //                   style: TextStyle(
          //                     color: Colors.black,
          //                     fontSize: 8,
          //                     fontWeight: FontWeight.normal,
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         if (exp.description.isNotEmpty) ...[
          //           SizedBox(height: 4),
          //           ...exp.description
          //               .split('\n')
          //               .where((point) => point.trim().isNotEmpty)
          //               .map((point) => Column(
          //                     crossAxisAlignment: CrossAxisAlignment.start,
          //                     children: [
          //                       Row(
          //                         crossAxisAlignment: CrossAxisAlignment.start,
          //                         children: [
          //                           Text(
          //                             '- ',
          //                             style: TextStyle(
          //                               color: Colors.black,
          //                               fontSize: 8,
          //                               fontWeight: FontWeight.normal,
          //                             ),
          //                           ),
          //                           Expanded(
          //                             child: Text(
          //                               point.trim().substring(0, point.trim().length > 200 ? 200 : point.trim().length),
          //                               style: TextStyle(
          //                                 color: Colors.black,
          //                                 fontSize: 8,
          //                                 fontWeight: FontWeight.normal,
          //                               ),
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                     ],
          //                   ))
          //               .toList(),
          //         ],
          //       ],
          //     );
          //   }).toList(),
          // ],

          // EDUCATION SECTION
          if (education.any((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty)) ...[
            SizedBox(height: 20),
            _buildSectionHeader(context, 'EDUCATION'),
            ...education.where((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty).map((edu) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.012),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          edu.degree.isNotEmpty ? '${edu.degree.substring(0, edu.degree.length > 50 ? 50 : edu.degree.length)},' : '',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          edu.graduationDate,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (edu.school.isNotEmpty)
                    Row(
                      children: [
                        Text(
                          edu.school.substring(0, edu.school.length > 50 ? 50 : edu.school.length),
                          style: TextStyle(
                            color: Colors.black,
                            fontStyle: FontStyle.italic,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  if (edu.location.isNotEmpty)
                    Row(
                      children: [
                        Text(
                          edu.location.substring(0, edu.location.length > 50 ? 50 : edu.location.length),
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  if (edu.fieldOfStudy.isNotEmpty)
                    Row(
                      children: [
                        Text(
                          edu.fieldOfStudy.substring(0, edu.fieldOfStudy.length > 50 ? 50 : edu.fieldOfStudy.length),
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  if (edu.gpa.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: Row(
                        children: [
                          Text(
                            'GPA: ${edu.gpa.substring(0, edu.gpa.length > 50 ? 50 : edu.gpa.length)}',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (edu.description.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 3),
                      child: buildDescriptionBlock(
                        text: edu.description.substring(
                          0,
                          edu.description.length > 300
                              ? 300
                              : edu.description.length,
                        ),
                        isBulletFormat: edu.isBulletFormat,
                        textStyle: const TextStyle(
                          color: Colors.black,
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                        bulletColor: Colors.green[800],
                        maxLineLength: 200,
                      ),
                    ),
                  SizedBox(height: 8),
                ],
              );
            }),
          ],

          // SKILLS SECTION
          if (skills.any((skill) => skill.isNotEmpty)) ...[
            SizedBox(height: 20),
            _buildSectionHeader(context, 'SKILLS'),
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.012),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildSkillsGrid(),
              ),
            ),
          ],

          // CERTIFICATION SECTION
          if (certifications.any((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty)) ...[
            SizedBox(height: 20),
            _buildSectionHeader(context, 'CERTIFICATION'),
            ...certifications.where((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty).map((cert) {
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
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              if (cert.organization.isNotEmpty)
                                Text(
                                  cert.organization.substring(0, cert.organization.length > 30 ? 30 : cert.organization.length),
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Text(
                          '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? ' – ${cert.expiryDate}' : ''}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3),
                  if ((cert.credentialId ?? '').isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Credential ID: ${cert.credentialId}',
                              style: TextStyle(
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
                      padding: EdgeInsets.only(top: 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              certLink.substring(0, certLink.length > 50 ? 50 : certLink.length),
                              style: TextStyle(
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
                ],
              );
            }),
          ],

          // HOBBIES SECTION
          if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
            SizedBox(height: 20),
            _buildSectionHeader(context, 'HOBBIES'),
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.012),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hobbies.join(', '),
                      style: TextStyle(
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

          // PROJECTS SECTION
          if (projects.any((project) => project.name.isNotEmpty || project.description.isNotEmpty)) ...[
            SizedBox(height: 20),
            _buildSectionHeader(context, 'PROJECTS'),
            ...projects.where((project) => project.name.isNotEmpty || project.description.isNotEmpty || (project.technologies.isNotEmpty)).map((project) {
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
                            project.name.substring(0, project.name.length > 50 ? 50 : project.name.length),
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (techs.isNotEmpty || (project.startDate ?? '').isNotEmpty || (project.endDate ?? '').isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: techs.isNotEmpty
                                ? Text(
                                    techs.substring(0, techs.length > 100 ? 100 : techs.length),
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 8,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                          if ((project.startDate ?? '').isNotEmpty || (project.endDate ?? '').isNotEmpty)
                            Text(
                              '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' – ${project.endDate}' : ''}',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                        ],
                      ),
                    ),
                  if (link.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              link.substring(0, link.length > 50 ? 50 : link.length),
                              style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: 3),
                  if ((project.description ?? '').isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: buildDescriptionBlock(
                        text: project.description.substring(
                          0,
                          project.description.length > 500
                              ? 500
                              : project.description.length,
                        ),
                        isBulletFormat: project.isBulletFormat,
                        textStyle: const TextStyle(
                          color: Colors.black,
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                        bulletColor: Colors.green[800],
                        maxLineLength: 200,
                      ),
                    ),
                ],
              );
            }),
          ],

          // EXPERIENCE SECTION (for additional experiences if needed)
          if (experiences.isNotEmpty) ...[
            SizedBox(height: 20),
            _buildSectionHeader(context, 'EXPERIENCES'),
            ...experiences.map((exp) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.012),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            exp.jobTitle.isNotEmpty ? exp.jobTitle.substring(0, exp.jobTitle.length > 50 ? 50 : exp.jobTitle.length) : '',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (exp.company.isNotEmpty || exp.location.isNotEmpty)
                    Wrap(
                      spacing: 6,
                      runSpacing: 2,
                      children: [
                        if (exp.company.isNotEmpty)
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.6),
                            child: Text(
                              exp.company.substring(0, exp.company.length > 50 ? 50 : exp.company.length),
                              style: TextStyle(
                                color: Colors.black,
                                fontStyle: FontStyle.italic,
                                fontSize: 8,
                                fontWeight: FontWeight.normal,
                              ),
                              softWrap: true,
                            ),
                          ),
                        if (exp.location.isNotEmpty)
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.35),
                            child: Text(
                              exp.location.substring(0, exp.location.length > 50 ? 50 : exp.location.length),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.normal,
                              ),
                              softWrap: true,
                            ),
                          ),
                      ],
                    ),
                  SizedBox(height: 1),
                  Padding(
                    padding: EdgeInsets.only(top: 0),
                    child: Row(
                      children: [
                        Text(
                          '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 4),
                  if (exp.description.isNotEmpty)
                    buildDescriptionBlock(
                      text: exp.description,
                      isBulletFormat: exp.isBulletFormat,
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 8,
                        fontWeight: FontWeight.normal,
                      ),
                      bulletColor: Colors.green[800],
                      maxLineLength: 200,
                    ),
                ],
              );
            }),
          ],

          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Container(
      height: 20,
      width: MediaQuery.of(context).size.width,
      color: Colors.grey[200],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.green[800],
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSkillsGrid() {
    List<Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();
    
    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length ? startIndex + itemsPerColumn : skills.length;
      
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
        columns.add(Expanded(child: Container()));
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
                  style: TextStyle(fontSize: 7),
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

  Color _getTemplateColor(int templateId) {
    final colors = [
      const Color(0xFF6200EE), // Primary Purple
      const Color(0xFFFF9800), // Orange
      const Color(0xFF00A86B), // Green
      const Color(0xFF2196F3), // Blue
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFF44336), // Red
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFFFF9800), // Amber
      const Color(0xFF795548), // Brown
      const Color(0xFF009688), // Teal
    ];
    return colors[templateId % colors.length];
  }
}