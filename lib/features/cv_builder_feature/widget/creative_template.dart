import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';


class CreativeTemplate extends ResumeTemplate {
  const CreativeTemplate({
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
    final hasProfileImage = personalInfo.profileImageBytes != null;
    
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: size.width*0.3,
            // mainAxisAlignment: MainAxisAlignment.start,
            child: 
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Text(
                        personalInfo.fullName.isNotEmpty
                            ? personalInfo.fullName.substring(0, personalInfo.fullName.length > 30 ? 30 : personalInfo.fullName.length).toUpperCase()
                            : '',
                        style: TextStyle(
                          color: Color(0xff384c41),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text(
                    personalInfo.info.isNotEmpty
                        ? personalInfo.info.substring(0, personalInfo.info.length > 60 ? 60 : personalInfo.info.length)
                        : '',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 8,
                      fontWeight: FontWeight.normal,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  if (personalInfo.phone.isNotEmpty || personalInfo.email.isNotEmpty || personalInfo.linkedIn.isNotEmpty || personalInfo.location.isNotEmpty)
                    SizedBox(height: 6),
                  if (personalInfo.phone.isNotEmpty || personalInfo.email.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        children: [
                          if (personalInfo.phone.isNotEmpty)
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: size.width * 0.25),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 5),
                                    child: _buildDot(3, const Color(0xff384c41)),
                                  ),
                                  Flexible(
                                    child: Text(
                                      ' ${personalInfo.phone}',
                                      softWrap: true,
                                      style: TextStyle(
                                        color: Color(0xff384c41),
                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          if (personalInfo.email.isNotEmpty)
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: size.width * 0.25),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 5),
                                    child: _buildDot(3, const Color(0xff384c41)),
                                  ),
                                  Flexible(
                                    child: Text(
                                      ' ${personalInfo.email}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Color(0xff384c41),
                                        fontSize: 8,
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
                 
                  if (personalInfo.linkedIn.isNotEmpty || personalInfo.location.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        children: [
                          if (personalInfo.linkedIn.isNotEmpty)
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: size.width * 0.25),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 5),
                                    child: _buildDot(3, const Color(0xff384c41)),
                                  ),
                                  Flexible(
                                    child: Text(
                                      ' ${personalInfo.linkedIn}',
                                      softWrap: true,
                                      style: TextStyle(
                                        color: Color(0xff384c41),
                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (personalInfo.location.isNotEmpty)
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: size.width * 0.25),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 5),
                                    child: _buildDot(3, const Color(0xff384c41)),
                                  ),
                                  Flexible(
                                    child: Text(
                                      ' ${personalInfo.location}',
                                      softWrap: true,
                                      style: TextStyle(
                                        color: Color(0xff384c41),
                                        fontSize: 8,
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
                  if (personalInfo.website.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: size.width * 0.28),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 5),
                              child: _buildDot(3, const Color(0xff384c41)),
                            ),
                            Flexible(
                              child: Text(
                                ' ${personalInfo.website}',
                                softWrap: true,
                                style: TextStyle(
                                  color: Color(0xff384c41),
                                  fontSize: 8,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            
              SizedBox(width: size.width * 0.008),

                ],
              ),
              // SizedBox(width: size.width * 0.008),
            // ],
          ),
          if (hasProfileImage)
            Container(
              width: size.width < 890 ? 60 : 80,
              height: size.width < 890 ? 60 : 80,
              decoration: const BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.memory(
                  personalInfo.profileImageBytes!,
                  fit: BoxFit.cover,
                  width: size.width < 890 ? 60 : 80,
                  height: size.width < 890 ? 60 : 80,
                ),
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
          // OBJECTIVE SECTION
          if (personalInfo.professionalSummary.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.only(top: 14),
              child: Row(
                children: [
                  Text(
                    'OBJECTIVE',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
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
                      bulletColor: const Color(0xff384c41),
                      maxLineLength: 200,
                    ),
                  ),
                ],
              ),
            ),
          ],

          // WORK SECTION (from experiences)
//         if (experiences.any((e) => e.jobTitle.isNotEmpty || e.company.isNotEmpty || e.startDate.isNotEmpty || e.endDate.isNotEmpty || e.description.isNotEmpty)) ...[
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
//           // EDUCATION SECTION
          if (education.any((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty || edu.location.isNotEmpty || edu.fieldOfStudy.isNotEmpty || edu.gpa.isNotEmpty || edu.description.isNotEmpty)) ...[
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Text(
                    'EDUCATION',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
            ...education.where((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty || edu.location.isNotEmpty || edu.fieldOfStudy.isNotEmpty || edu.gpa.isNotEmpty || edu.description.isNotEmpty).map((edu) {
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
                
                // Show institute and location on same line, truncating each separately
                if (edu.school.isNotEmpty || edu.location.isNotEmpty)
                  Wrap(
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          '${edu.school.isNotEmpty ? (edu.school.length > 50 ? edu.school.substring(0, 50) : edu.school) : ''}${(edu.school.isNotEmpty && edu.location.isNotEmpty) ? ' - ' : ''}${edu.location.isNotEmpty ? (edu.location.length > 50 ? edu.location.substring(0, 50) : edu.location) : ''}',
                          style: TextStyle(
                            color: Colors.black,
                            fontStyle: FontStyle.italic,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                            
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ),
                    ],
                  ),
                  // Show field of study (if provided)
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


                // Show GPA before description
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
                      bulletColor: const Color(0xff384c41),
                      maxLineLength: 200,
                    ),
                  ),
                 
                ],
              );
            }),
          ],

          // SKILLS SECTION
          if (skills.any((skill) => skill.isNotEmpty)) ...[
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Text(
                    'SKILLS',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.012),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildSkillsGrid(),
              ),
            ),
          ],

          // CERTIFICATION SECTION
          if (certifications.any((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty || (cert.expiryDate?.isNotEmpty ?? false) || (cert.link?.isNotEmpty ?? false) || (cert.credentialId ?? '').isNotEmpty)) ...[
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Text(
                    'CERTIFICATION',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
            ...certifications.where((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty || (cert.expiryDate?.isNotEmpty ?? false) || (cert.link?.isNotEmpty ?? false) || (cert.credentialId ?? '').isNotEmpty).map((cert) {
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
                          flex: 3,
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
                        SizedBox(width: 8),
                        Flexible(
                          flex: 1,
                          child: Text(
                            '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? ' – ${cert.expiryDate}' : ''}',
                            textAlign: TextAlign.right,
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
                  SizedBox(height: 3),
                  // Credential ID (if present)
                  if ((cert.credentialId ?? '').isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Credential ID: ${cert.credentialId}',
                              softWrap: true,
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

                  // Link (on its own line)
                  if (certLink.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              certLink,
                              softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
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
              );
           
            }),
          ],

          // HOBBIES SECTION
          if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Text(
                    'HOBBIES',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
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
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Text(
                    'PROJECTS',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
            ...projects.where((project) => project.name.isNotEmpty || project.description.isNotEmpty || (project.technologies.isNotEmpty) || (project.startDate?.isNotEmpty ?? false) || (project.endDate?.isNotEmpty ?? false) || (project.link?.isNotEmpty ?? false)).map((project) {
              final techs = (project.technologies ?? []).join(', ');
              final link = project.link ?? '';
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.012),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

                  // Technologies on next line
                  if (techs.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              techs.substring(0, techs.length > 100 ? 100 : techs.length),
                              style: TextStyle(
                                color: Colors.black,
                                fontStyle: FontStyle.italic,
                                fontSize: 8,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Project link on its own line
                  if (link.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              link.substring(0, link.length > 50 ? 50 : link.length),
                              style: TextStyle(
                                // color: Colors.blueAccent,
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
                      padding: const EdgeInsets.only(top: 0),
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
                        bulletColor: const Color(0xff384c41),
                        maxLineLength: 200,
                      ),
                    ),
                ],
              );
            }),
          ],

          // EXPERIENCE SECTION (duplicate of WORK but from a different perspective in Card1Preview)
          if (experiences.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  Text(
                    'EXPERIENCE',
                    style: TextStyle(
                      color: Color(0xff384c41),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 3),
              child: Divider(
                color: Color(0xff384c41),
                thickness: 1,
                height: 0,
                indent: 0,
                endIndent: 0,
              ),
            ),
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
                  if (exp.company.isNotEmpty)
                    Row(
                      children: [
                        Text(
                          exp.company.substring(0, exp.company.length > 50 ? 50 : exp.company.length),
                          style: TextStyle(
                            color: Colors.black,
                            fontStyle: FontStyle.italic,
                            fontSize: 8,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                       
                      ],
                    ),
                     if (exp.location.isNotEmpty) ...[
                          SizedBox(width: 6),
                          Text(
                            exp.location.substring(0, exp.location.length > 50 ? 50 : exp.location.length),
                            style: TextStyle(
                              color: Colors.black,
                              // fontStyle: FontStyle.italic,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                  SizedBox(height: 1),
                  Padding(
                    padding: EdgeInsets.only(top: 0),
                    child: Row(
                      children: [
                        Text(
                          '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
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
                    Padding(
                      padding: const EdgeInsets.only(top: 0),
                      child: buildDescriptionBlock(
                        text: exp.description,
                        isBulletFormat: exp.isBulletFormat,
                        textStyle: const TextStyle(
                          color: Colors.black,
                          fontSize: 8,
                          fontWeight: FontWeight.normal,
                        ),
                        bulletColor: const Color(0xff384c41),
                        maxLineLength: 200,
                      ),
                    ),
                ],
              );
            }),
          ],
       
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
}
