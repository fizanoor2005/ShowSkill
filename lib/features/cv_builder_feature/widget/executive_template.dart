import 'package:flutter/material.dart';
import 'package:showskill/features/cv_builder_feature/widget/preview_section.dart';

class ExecutiveTemplate extends ResumeTemplate {
  const ExecutiveTemplate({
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
            SizedBox(height: 20),
            _buildContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final hasProfileImage = personalInfo.profileImageBytes != null;
    
    return Container(
      // height: 150,
      width: double.infinity,
      color: const Color(0xff495963),
      child: Padding(
        padding: EdgeInsets.only(top: size.width*0.02, bottom: size.width*0.02,left: size.width*0.01,right:size.width*0.01
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (hasProfileImage)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: size.width < 955 ? 3 : size.width * 0.02,
                            ),
                            child: Container(
                              width: size.width < 869 ? 40 : 60,
                              height: size.width < 869 ? 40 : 60,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: ClipOval(
                                child: Image.memory(
                                  personalInfo.profileImageBytes!,
                                  fit: BoxFit.cover,
                                  width: size.width < 869 ? 40 : 60,
                                  height: size.width < 869 ? 40 : 60,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                SizedBox(
                  width: hasProfileImage ? (size.width < 969 ? 5 : 10) : 0,
                ),
                SizedBox(
                  width: size.width*0.3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Column(
                            children: [
                              Text(
                                personalInfo.fullName.isNotEmpty
                                    ? personalInfo.fullName.substring(0, personalInfo.fullName.length > 30 ? 30 : personalInfo.fullName.length).toUpperCase()
                                    : '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              children: [
                                Text(
                                  personalInfo.info.isNotEmpty
                                      ? personalInfo.info.substring(0, personalInfo.info.length > 60 ? 60 : personalInfo.info.length)
                                      : '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  textAlign: TextAlign.center,
                                  softWrap: true,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
        
                      if (personalInfo.phone.isNotEmpty || personalInfo.email.isNotEmpty)
                        const SizedBox(height: 6),
        
                      if (personalInfo.phone.isNotEmpty || personalInfo.email.isNotEmpty)
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            if (personalInfo.phone.isNotEmpty)
                              ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: size.width * 0.6),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(width: 8),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: _buildDot(3, Colors.white),
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        personalInfo.phone.substring(0, personalInfo.phone.length > 15 ? 15 : personalInfo.phone.length),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                        ),
                                        softWrap: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (personalInfo.email.isNotEmpty)
                              ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: size.width * 0.7),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: _buildDot(3, Colors.white),
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        personalInfo.email.substring(0, personalInfo.email.length > 30 ? 30 : personalInfo.email.length),
                                        style: const TextStyle(
                                          color: Colors.white,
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
                        ),
        
                      if (personalInfo.linkedIn.isNotEmpty || personalInfo.location.isNotEmpty || personalInfo.website.isNotEmpty)
                        const SizedBox(height: 6),
        
                      if (personalInfo.linkedIn.isNotEmpty || personalInfo.location.isNotEmpty)
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            if (personalInfo.linkedIn.isNotEmpty)
                              ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: size.width * 0.6),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: _buildDot(3, Colors.white),
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        personalInfo.linkedIn.substring(0, personalInfo.linkedIn.length > 50 ? 50 : personalInfo.linkedIn.length),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                        ),
                                        softWrap: true,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (personalInfo.location.isNotEmpty)
                              ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: size.width * 0.5),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: _buildDot(3, Colors.white),
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        personalInfo.location.substring(0, personalInfo.location.length > 30 ? 30 : personalInfo.location.length),
                                        style: const TextStyle(
                                          color: Colors.white,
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
                        ),
        
                      if (personalInfo.website.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: _buildDot(3, Colors.white),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: size.width * 0.7),
                                    child: Text(
                                      personalInfo.website.substring(0, personalInfo.website.length > 50 ? 50 : personalInfo.website.length),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 8,
                                        fontWeight: FontWeight.normal,
                                      ),
                                      textAlign: TextAlign.center,
                                      softWrap: true,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    var size = MediaQuery.of(context).size;
    
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Column
          Expanded(
            flex: 1,
            child: Column(
              children: [
                // OBJECTIVE Section
                if (personalInfo.professionalSummary.isNotEmpty) ...[
                  _buildSectionHeader('OBJECTIVE'),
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
                            bulletColor: const Color(0xff495963),
                            maxLineLength: 200,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // WORK Section
                // if (experiences.any((e) => e.jobTitle.isNotEmpty || e.company.isNotEmpty || e.startDate.isNotEmpty)) ...[
                //   _buildSectionHeader('WORK'),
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
                //                 style: const TextStyle(
                //                   color: Colors.black,
                //                   fontSize: 8,
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //               ),
                //               SizedBox(width: size.width * 0.020),
                //               Expanded(
                //                 child: Text(
                //                   '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                //                   style: const TextStyle(
                //                     color: Colors.black,
                //                     fontSize: 8,
                //                     fontWeight: FontWeight.normal,
                //                   ),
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
                //                 style: const TextStyle(
                //                   color: Colors.black,
                //                   fontStyle: FontStyle.italic,
                //                   fontSize: 8,
                //                   fontWeight: FontWeight.normal,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         const SizedBox(height: 1),
                //         if (exp.website?.isNotEmpty ?? false)
                //           Padding(
                //             padding: const EdgeInsets.only(top: 0),
                //             child: Row(
                //               children: [
                //                 Text(
                //                   exp.website!.substring(0, exp.website!.length > 50 ? 50 : exp.website!.length),
                //                   style: const TextStyle(
                //                     color: Colors.black,
                //                     fontSize: 8,
                //                     fontWeight: FontWeight.normal,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         if (exp.description.isNotEmpty) ...[
                //           const SizedBox(height: 4),
                //           ...exp.description
                //               .split('\n')
                //               .where((point) => point.trim().isNotEmpty)
                //               .map((point) => Column(
                //                     crossAxisAlignment: CrossAxisAlignment.start,
                //                     children: [
                //                       Row(
                //                         crossAxisAlignment: CrossAxisAlignment.start,
                //                         children: [
                //                           const Text(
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
                //                               style: const TextStyle(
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
                //         const SizedBox(height: 8),
                //       ],
                //     );
                //   }).toList(),
                //   const SizedBox(height: 20),
                // ],

                // EDUCATION Section
                if (education.any((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty)) ...[
                  _buildSectionHeader('EDUCATION'),
                  ...education.where((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty || edu.graduationDate.isNotEmpty).map((edu) {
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
                                  edu.degree.isNotEmpty ? '${edu.degree.substring(0, edu.degree.length > 50 ? 50 : edu.degree.length)},' : '',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  softWrap: true,
                                ),
                              ),
                              Text(
                                edu.graduationDate,
                                style: const TextStyle(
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
                              Expanded(
                                child: Text(
                                  edu.school.substring(0, edu.school.length > 50 ? 50 : edu.school.length),
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  softWrap: true,
                                ),
                              ),
                            ],
                          ),
                        if (edu.location.isNotEmpty)
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  edu.location.substring(0, edu.location.length > 50 ? 50 : edu.location.length),
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  softWrap: true,
                                ),
                              ),
                            ],
                          ),
                        if (edu.fieldOfStudy.isNotEmpty)
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  edu.fieldOfStudy.substring(0, edu.fieldOfStudy.length > 50 ? 50 : edu.fieldOfStudy.length),
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 8,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  softWrap: true,
                                ),
                              ),
                            ],
                          ),
                        if (edu.gpa.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'GPA: ${edu.gpa.substring(0, edu.gpa.length > 50 ? 50 : edu.gpa.length)}',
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
                        if (edu.description.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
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
                              bulletColor: const Color(0xff495963),
                              maxLineLength: 200,
                            ),
                          ),
                        const SizedBox(height: 8),
                      ],
                    );
                  
                  }),
                  const SizedBox(height: 20),
                ],

                // EXPERIENCES Section (detailed)
                if (experiences.isNotEmpty) ...[
                  _buildSectionHeader('EXPERIENCES'),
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
                        if (exp.company.isNotEmpty || (exp.website?.isNotEmpty ?? false))
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${exp.company}${exp.website?.isNotEmpty ?? false ? ' ${exp.website}' : ''}',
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
                        const SizedBox(height: 4),
                        if (exp.description.isNotEmpty)
                          buildDescriptionBlock(
                            text: exp.description,
                            isBulletFormat: exp.isBulletFormat,
                            textStyle: const TextStyle(
                              color: Colors.black,
                              fontSize: 8,
                              fontWeight: FontWeight.normal,
                            ),
                            bulletColor: const Color(0xff495963),
                            maxLineLength: 200,
                          ),
                        const SizedBox(height: 8),
                      ],
                    );
                  }),
                ],
              ],
            ),
          ),
          
          const SizedBox(width: 20),
          
          // Right Column
          Expanded(
            flex: 1,
            child: Column(
              children: [
                // SKILLS Section
                if (skills.any((skill) => skill.isNotEmpty)) ...[
                  _buildSectionHeader('SKILLS'),
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.012),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _buildSkillsGrid(),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // CERTIFICATION Section
                if (certifications.any((cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty || cert.issueDate.isNotEmpty)) ...[
                  _buildSectionHeader('CERTIFICATION'),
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
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    if (cert.organization.isNotEmpty)
                                      Text(
                                        cert.organization.substring(0, cert.organization.length > 30 ? 30 : cert.organization.length),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontStyle: FontStyle.italic,
                                          fontSize: 8,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              SizedBox(width: size.width * 0.020),
                              Text(
                                '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? '-${cert.expiryDate}' : ''}',
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 8,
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
                                    certLink.substring(0, certLink.length > 50 ? 50 : certLink.length),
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
                        const SizedBox(height: 8),
                      ],
                    );
               
                  }),
                  const SizedBox(height: 20),
                ],

                // HOBBIES Section
                if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                  _buildSectionHeader('HOBBIES'),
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
                  const SizedBox(height: 20),
                ],

                // VOLUNTEER EXPERIENCE Section
                // Note: This section can be populated from experiences marked as volunteer
                // For now, it will remain empty unless you have a volunteer flag in your data model
                // _buildSectionHeader('VOLUNTEER EXPERIENCE'),
                
                // PROJECTS Section
                if (projects.any((project) => project.name.isNotEmpty || project.description.isNotEmpty)) ...[
                  const SizedBox(height: 20),
                  _buildSectionHeader('PROJECTS'),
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
                        const SizedBox(height: 3),
                        if (techs.isNotEmpty || (project.startDate ?? '').isNotEmpty || (project.endDate ?? '').isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Row(
                              children: [
                                Expanded(
                                  child: techs.isNotEmpty
                                      ? Text(
                                          techs.substring(0, techs.length > 100 ? 100 : techs.length),
                                          style: const TextStyle(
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
                                    '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
                                    style: const TextStyle(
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
                            padding: const EdgeInsets.only(top: 4),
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
                        const SizedBox(height: 3),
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
                              bulletColor: const Color(0xff495963),
                              maxLineLength: 200,
                            ),
                          ),
                        const SizedBox(height: 8),
                      ],
                    );
                  }),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      height: 20,
      width: double.infinity,
      color: const Color(0xffeeeef6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: _buildDot(3, const Color(0xff384c41)),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  skills[i].substring(0, skills[i].length > 20 ? 20 : skills[i].length),
                  style: const TextStyle(fontSize: 7),
                  softWrap: true,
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
