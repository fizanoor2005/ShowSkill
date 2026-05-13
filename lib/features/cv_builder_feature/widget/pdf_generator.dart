import 'package:printing/printing.dart';
import 'package:showskill/core/models/resume_model.dart'
    show PersonalInfo, Experience, Education, Project, Certification;
import 'package:flutter/widgets.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:flutter/services.dart' show rootBundle;

class PdfGenerator {
  // Helper function to truncate strings to a maximum length
  static String _truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength);
  }

  // Normalize inputs using the Creative template truncation rules.
  // Returns a map with truncated versions of the provided data.
  static Map<String, dynamic> _normalizeForCreative(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    List<Project> projects,
    List<Certification> certifications,
    List<String> hobbies,
  ) {
    final truncatedPersonalInfo = PersonalInfo(
      fullName: _truncate(personalInfo.fullName, 30),
      info: _truncate(personalInfo.info, 60),
      phone: _truncate(personalInfo.phone, 15),
      email: _truncate(personalInfo.email, 254),
      linkedIn: _truncate(personalInfo.linkedIn, 50),
      location: _truncate(personalInfo.location, 30),
      website: _truncate(personalInfo.website, 50),
      professionalSummary: _truncate(personalInfo.professionalSummary, 500),
      profileImage: personalInfo.profileImage,
      profileImageBytes: personalInfo.profileImageBytes,
      isBulletFormat: personalInfo.isBulletFormat,
    );

    final truncatedExperiences = experiences
        .map(
          (exp) => Experience(
            jobTitle: _truncate(exp.jobTitle, 50),
            company: _truncate(exp.company, 50),
            startDate: exp.startDate,
            endDate: exp.endDate,
            description: exp.description
                .split('\n')
                .map((point) => _truncate(point, 100))
                .toList()
                .join('\n'),
            isBulletFormat: exp.isBulletFormat,
          ),
        )
        .toList();

    final truncatedEducation = education
        .map(
          (edu) => Education(
            degree: _truncate(edu.degree, 50),
            school: _truncate(edu.school, 50),
            graduationDate: edu.graduationDate,
            gpa: edu.gpa,
            fieldOfStudy: edu.fieldOfStudy,
            location: edu.location,
            description: edu.description,
            isBulletFormat: edu.isBulletFormat,
          ),
        )
        .toList();

    final truncatedSkills = skills.map((s) => _truncate(s, 20)).toList();
    final truncatedHobbies = hobbies.map((h) => _truncate(h, 20)).toList();

    final truncatedProjects = projects
        .map(
          (p) => Project(
            name: _truncate(p.name, 50),
            description: _truncate(p.description, 500),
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
            name: _truncate(c.name, 50),
            organization: _truncate(c.organization, 50),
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

  static Future<Uint8List> generateResumePDFBytes({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    List<String> hobbies = const [],
    required String templateDesign,
    List<Project> projects = const [],
    List<Certification> certifications = const [],
  }) async {
    final pdf = pw.Document();

    // Use the selected template design
    final effectiveTemplateDesign = templateDesign.toLowerCase();

    // For all templates except 'basic' apply the Creative template's
    // truncation/validation rules so long text is handled consistently.
    PersonalInfo personalForPdf = personalInfo;
    List<Experience> experiencesForPdf = experiences;
    List<Education> educationForPdf = education;
    List<String> skillsForPdf = skills;
    List<Project> projectsForPdf = projects;
    List<Certification> certificationsForPdf = certifications;
    List<String> hobbiesForPdf = hobbies;

    // Apply Creative-style normalization for all templates, including
    // `basic`, so Basic receives the same truncation/validation behavior.
    final normalized = _normalizeForCreative(
      personalInfo,
      experiences,
      education,
      skills,
      projects,
      certifications,
      hobbies,
    );

    personalForPdf = normalized['personalInfo'] as PersonalInfo;
    experiencesForPdf = (normalized['experiences'] as List).cast<Experience>();
    educationForPdf = (normalized['education'] as List).cast<Education>();
    skillsForPdf = (normalized['skills'] as List).cast<String>();
    projectsForPdf = (normalized['projects'] as List).cast<Project>();
    certificationsForPdf = (normalized['certifications'] as List)
        .cast<Certification>();
    hobbiesForPdf = (normalized['hobbies'] as List).cast<String>();

    // Filter out entries that are completely empty so PDF sections mirror preview behavior
    final filteredExperiences = experiencesForPdf.where((e) {
      return e.jobTitle.trim().isNotEmpty ||
          e.company.trim().isNotEmpty ||
          e.startDate.trim().isNotEmpty ||
          e.endDate.trim().isNotEmpty ||
          e.description.trim().isNotEmpty ||
          (e.website?.isNotEmpty ?? false);
    }).toList();

    final filteredEducation = educationForPdf.where((edu) {
      return edu.degree.trim().isNotEmpty ||
          edu.school.trim().isNotEmpty ||
          edu.graduationDate.trim().isNotEmpty ||
          edu.location.trim().isNotEmpty ||
          edu.fieldOfStudy.trim().isNotEmpty ||
          edu.gpa.trim().isNotEmpty ||
          edu.description.trim().isNotEmpty;
    }).toList();

    final filteredProjects = projectsForPdf.where((p) {
      final hasTech = (p.technologies.isNotEmpty);
      return p.name.trim().isNotEmpty ||
          p.description.trim().isNotEmpty ||
          hasTech ||
          (p.startDate?.trim().isNotEmpty ?? false) ||
          (p.endDate?.trim().isNotEmpty ?? false) ||
          (p.link?.isNotEmpty ?? false);
    }).toList();

    final filteredCertifications = certificationsForPdf.where((c) {
      return c.name.trim().isNotEmpty ||
          c.organization.trim().isNotEmpty ||
          c.issueDate.trim().isNotEmpty ||
          (c.expiryDate?.trim().isNotEmpty ?? false) ||
          (c.link?.isNotEmpty ?? false) ||
          (c.credentialId?.isNotEmpty ?? false);
    }).toList();

    switch (effectiveTemplateDesign) {
      case 'creative':
        await _buildCreativeDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'basic':
        // Use normalized/truncated data so PDF matches preview output.
        await _buildBasicDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'simple':
        // Use normalized/truncated data so PDF matches preview output.
        await _buildSimpleDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'minimalist':
        // Use the multipage minimalist builder so content spans pages correctly.
        await _buildMinimalistDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
        );
        break;
      case 'modern':
        // Use normalized/truncated data so PDF matches preview output.
        await _buildModernDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'executive':
        print('Building EXECUTIVE template');
        // Use normalized/truncated data so PDF matches preview output.
        await _buildExecutiveDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'professional':
        await _buildProfessionalDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'technical':
        await _buildTechnicalDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;

      case 'portfolio':
        await _buildPortfolioDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
      case 'academic':
        await _buildAcademicDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          // hobbies: hobbiesForPdf,
        );
        break;

      default:
        // For any other template, use Creative-style normalized data.
        await _buildCreativeDesign(
          pdf,
          personalInfo: personalForPdf,
          experiences: filteredExperiences,
          education: filteredEducation,
          skills: skillsForPdf,
          projects: filteredProjects,
          certifications: filteredCertifications,
          hobbies: hobbiesForPdf,
        );
        break;
    }

    return await pdf.save();
  }

  // ========== BASIC DESIGN ==========
  // ========== BASIC DESIGN ==========
  static Future<void> _buildBasicDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final headerColor = PdfColor.fromHex('#B9CDC2');
    final textColor = PdfColor.fromHex('#384c41');
    final blackColor = PdfColors.black;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // ================= HEADER (EXACTLY LIKE BASICTEMPLATE) =================
            pw.Container(
              width: double.infinity,
              color: headerColor,
              child: pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    // Name
                    pw.Center(
                      child: pw.Container(
                        width: 400,
                        child: pw.Text(
                          personalInfo.fullName.isNotEmpty
                              ? (personalInfo.fullName.length > 30
                                        ? personalInfo.fullName.substring(0, 30)
                                        : personalInfo.fullName)
                                    .toUpperCase()
                              : '',
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            color: blackColor,
                            fontSize: 28,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 2),

                    // Title/Info
                    pw.Center(
                      child: pw.Text(
                        personalInfo.info.isNotEmpty
                            ? (personalInfo.info.length > 60
                                  ? personalInfo.info.substring(0, 60)
                                  : personalInfo.info)
                            : '',
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(
                          color: blackColor,
                          fontSize: 9,
                          font: italicFont,
                          fontStyle: pw.FontStyle.italic,
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 8),

                    // First Row - Phone and LinkedIn
                    if (personalInfo.phone.isNotEmpty ||
                        personalInfo.linkedIn.isNotEmpty)
                      pw.Container(
                        width: 400,
                        child: pw.Wrap(
                          alignment: pw.WrapAlignment.center,
                          spacing: 10,
                          runSpacing: 4,
                          children: [
                            if (personalInfo.phone.isNotEmpty)
                              pw.Row(
                                mainAxisSize: pw.MainAxisSize.min,
                                children: [
                                  _buildBasicPdfDot(4, blackColor),
                                  pw.SizedBox(width: 4),
                                  pw.Text(
                                    personalInfo.phone.length > 15
                                        ? personalInfo.phone.substring(0, 15)
                                        : personalInfo.phone,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),
                            if (personalInfo.linkedIn.isNotEmpty)
                              pw.Row(
                                mainAxisSize: pw.MainAxisSize.min,
                                children: [
                                  _buildBasicPdfDot(4, blackColor),
                                  pw.SizedBox(width: 4),
                                  pw.Text(
                                    personalInfo.linkedIn.length > 50
                                        ? personalInfo.linkedIn.substring(0, 50)
                                        : personalInfo.linkedIn,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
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
                      pw.Container(
                        width: 400,
                        child: pw.Wrap(
                          alignment: pw.WrapAlignment.center,
                          spacing: 10,
                          runSpacing: 4,
                          children: [
                            if (personalInfo.email.isNotEmpty)
                              pw.Row(
                                mainAxisSize: pw.MainAxisSize.min,
                                children: [
                                  _buildBasicPdfDot(4, blackColor),
                                  pw.SizedBox(width: 4),
                                  pw.Text(
                                    personalInfo.email.length > 60
                                        ? personalInfo.email.substring(0, 60)
                                        : personalInfo.email,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),
                            if (personalInfo.location.isNotEmpty)
                              pw.Row(
                                mainAxisSize: pw.MainAxisSize.min,
                                children: [
                                  _buildBasicPdfDot(4, blackColor),
                                  pw.SizedBox(width: 4),
                                  pw.Text(
                                    personalInfo.location.length > 30
                                        ? personalInfo.location.substring(0, 30)
                                        : personalInfo.location,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),
                            if (personalInfo.website.isNotEmpty)
                              pw.Row(
                                mainAxisSize: pw.MainAxisSize.min,
                                children: [
                                  _buildBasicPdfDot(4, blackColor),
                                  pw.SizedBox(width: 4),
                                  pw.Text(
                                    personalInfo.website.length > 50
                                        ? personalInfo.website.substring(0, 50)
                                        : personalInfo.website,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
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
            ),

            // ================= MAIN CONTENT =================
            pw.Container(
              child: pw.Column(
                children: [
                  // OBJECTIVE SECTION
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    pw.SizedBox(height: 14),
                    pw.Row(
                      children: [
                        pw.Text(
                          'OBJECTIVE',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    pw.SizedBox(height: 12),
                    ..._buildPdfDescriptionWidgets(
                      text: personalInfo.professionalSummary.substring(
                        0,
                        personalInfo.professionalSummary.length > 500
                            ? 500
                            : personalInfo.professionalSummary.length,
                      ),
                      isBulletFormat: personalInfo.isBulletFormat,
                      textStyle: pw.TextStyle(
                        color: blackColor,
                        fontSize: 8,
                        font: regularFont,
                      ),
                      bulletColor: textColor,
                      maxLineLength: 500,
                    ),
                  ],

                  // WORK SECTION
                  if (experiences.any(
                    (e) =>
                        e.jobTitle.isNotEmpty ||
                        e.company.isNotEmpty ||
                        e.startDate.isNotEmpty ||
                        e.endDate.isNotEmpty ||
                        e.description.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'WORK',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...experiences
                        .where(
                          (exp) =>
                              exp.jobTitle.isNotEmpty ||
                              exp.company.isNotEmpty ||
                              exp.startDate.isNotEmpty,
                        )
                        .map((exp) {
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    exp.jobTitle.isNotEmpty
                                        ? '${exp.jobTitle.length > 30 ? exp.jobTitle.substring(0, 30) : exp.jobTitle},'
                                        : '',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 9,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.Container(
                                    child: pw.Text(
                                      '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                                      textAlign: pw.TextAlign.right,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 9,
                                        font: regularFont,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (exp.company.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      exp.company.length > 50
                                          ? exp.company.substring(0, 50)
                                          : exp.company,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontStyle: pw.FontStyle.italic,
                                        fontSize: 8,
                                        font: italicFont,
                                      ),
                                    ),
                                  ],
                                ),
                              pw.SizedBox(height: 1),
                              if (exp.website?.isNotEmpty ?? false)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      exp.website!.length > 50
                                          ? exp.website!.substring(0, 50)
                                          : exp.website!,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),
                              if (exp.description.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Column(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: _buildPdfDescriptionWidgets(
                                      text: exp.description,
                                      isBulletFormat: exp.isBulletFormat,
                                      textStyle: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                      bulletColor: textColor,
                                      maxLineLength: 200,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }),
                  ],

                  // EDUCATION SECTION
                  if (education.any(
                    (edu) =>
                        edu.degree.isNotEmpty ||
                        edu.school.isNotEmpty ||
                        edu.graduationDate.isNotEmpty ||
                        edu.location.isNotEmpty ||
                        edu.fieldOfStudy.isNotEmpty ||
                        edu.gpa.isNotEmpty ||
                        edu.description.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'EDUCATION',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...education
                        .where(
                          (edu) =>
                              edu.degree.isNotEmpty ||
                              edu.school.isNotEmpty ||
                              edu.graduationDate.isNotEmpty ||
                              edu.location.isNotEmpty ||
                              edu.fieldOfStudy.isNotEmpty ||
                              edu.gpa.isNotEmpty ||
                              edu.description.isNotEmpty,
                        )
                        .map((edu) {
                          String detail = edu.fieldOfStudy.isNotEmpty
                              ? edu.fieldOfStudy
                              : (edu.description.isNotEmpty
                                    ? edu.description
                                    : '');
                          if (edu.gpa.isNotEmpty) {
                            detail = detail.isNotEmpty
                                ? '$detail - GPA: ${edu.gpa}'
                                : 'GPA: ${edu.gpa}';
                          }

                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    edu.degree.isNotEmpty
                                        ? '${edu.degree.length > 50 ? edu.degree.substring(0, 50) : edu.degree},'
                                        : '',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 9,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.Text(
                                    edu.graduationDate,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 9,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),
                              if (edu.school.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.school.length > 50
                                          ? edu.school.substring(0, 50)
                                          : edu.school,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontStyle: pw.FontStyle.italic,
                                        fontSize: 8,
                                        font: italicFont,
                                      ),
                                    ),
                                  ],
                                ),
                              if (edu.location.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 5),
                                  child: pw.Row(
                                    children: [
                                      pw.Text(
                                        edu.location.length > 50
                                            ? edu.location.substring(0, 50)
                                            : edu.location,
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              if (detail.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 5),
                                  child: pw.Row(
                                    children: [
                                      pw.Container(
                                        child: pw.Text(
                                          detail,
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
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

                  // SKILLS SECTION
                  if (skills.any((skill) => skill.isNotEmpty)) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'SKILLS',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    pw.SizedBox(height: 12),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: _buildBasicSkillsGrid(skills, regularFont),
                    ),
                  ],

                  // CERTIFICATION SECTION
                  if (certifications.any(
                    (cert) =>
                        cert.name.isNotEmpty ||
                        cert.organization.isNotEmpty ||
                        cert.issueDate.isNotEmpty ||
                        (cert.expiryDate?.isNotEmpty ?? false) ||
                        (cert.link?.isNotEmpty ?? false) ||
                        (cert.credentialId ?? '').isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'CERTIFICATION',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...certifications
                        .where(
                          (cert) =>
                              cert.name.isNotEmpty ||
                              cert.organization.isNotEmpty ||
                              cert.issueDate.isNotEmpty ||
                              (cert.expiryDate?.isNotEmpty ?? false) ||
                              (cert.link?.isNotEmpty ?? false) ||
                              (cert.credentialId ?? '').isNotEmpty,
                        )
                        .map((cert) {
                          String certLink = cert.link ?? '';
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Row(
                                    children: [
                                      pw.Text(
                                        cert.name.isNotEmpty
                                            ? '${cert.name.length > 30 ? cert.name.substring(0, 30) : cert.name},'
                                            : '',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 9,
                                          font: boldFont,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      if (cert.organization.isNotEmpty)
                                        pw.Text(
                                          ' ${cert.organization.length > 30 ? cert.organization.substring(0, 30) : cert.organization}',
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontStyle: pw.FontStyle.italic,
                                            fontSize: 9,
                                            font: italicFont,
                                          ),
                                        ),
                                    ],
                                  ),
                                  pw.Container(
                                    child: pw.Text(
                                      '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? '-${cert.expiryDate}' : ''}',
                                      textAlign: pw.TextAlign.right,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 9,
                                        font: regularFont,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              pw.SizedBox(height: 3),

                              // Credential ID
                              if ((cert.credentialId ?? '').isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      'Credential ID: ${cert.credentialId}',
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Link
                              if (certLink.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Container(
                                      child: pw.Text(
                                        certLink.length > 50
                                            ? certLink.substring(0, 50)
                                            : certLink,
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          );
                        }),
                  ],

                  // HOBBIES SECTION
                  if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'HOBBIES',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    pw.SizedBox(height: 12),
                    pw.Column(
                      children: [
                        pw.Container(
                          child: pw.Text(
                            hobbies.join(', '),
                            textAlign: pw.TextAlign.left,
                            style: pw.TextStyle(
                              color: blackColor,
                              fontSize: 8,
                              font: regularFont,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                  // EXPERIENCE SECTION (Detailed)
                  if (experiences.isNotEmpty) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'EXPERIENCE',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...experiences.map((exp) {
                      String location = exp.company.isNotEmpty
                          ? exp.company
                          : '';
                      if (exp.website?.isNotEmpty ?? false) {
                        location = location.isNotEmpty
                            ? '$location ${exp.website}'
                            : (exp.website ?? '');
                      }

                      return pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 12),
                          pw.Row(
                            children: [
                              pw.Container(
                                child: pw.Text(
                                  exp.jobTitle.isNotEmpty
                                      ? (exp.jobTitle.length > 50
                                            ? exp.jobTitle.substring(0, 50)
                                            : exp.jobTitle)
                                      : '',
                                  style: pw.TextStyle(
                                    color: blackColor,
                                    fontSize: 8,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (location.isNotEmpty)
                            pw.Row(
                              children: [
                                pw.Container(
                                  child: pw.Text(
                                    location,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontStyle: pw.FontStyle.italic,
                                      fontSize: 8,
                                      font: italicFont,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          pw.SizedBox(height: 1),
                          pw.Row(
                            children: [
                              pw.Text(
                                '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                                style: pw.TextStyle(
                                  color: blackColor,
                                  fontSize: 8,
                                  font: regularFont,
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 4),

                          // Description Points
                          if (exp.description.isNotEmpty)
                            ..._buildPdfDescriptionWidgets(
                              text: exp.description,
                              isBulletFormat: exp.isBulletFormat,
                              textStyle: pw.TextStyle(
                                color: blackColor,
                                fontSize: 8,
                                font: regularFont,
                              ),
                              maxLineLength: 200,
                            ),
                        ],
                      );
                    }),
                  ],

                  // PROJECTS SECTION
                  if (projects.any(
                    (project) =>
                        project.name.isNotEmpty ||
                        project.description.isNotEmpty ||
                        (project.technologies.isNotEmpty) ||
                        (project.startDate?.isNotEmpty ?? false) ||
                        (project.endDate?.isNotEmpty ?? false) ||
                        (project.link?.isNotEmpty ?? false),
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'PROJECTS',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 10,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...projects
                        .where(
                          (project) =>
                              project.name.isNotEmpty ||
                              project.description.isNotEmpty ||
                              (project.technologies.isNotEmpty) ||
                              (project.startDate?.isNotEmpty ?? false) ||
                              (project.endDate?.isNotEmpty ?? false) ||
                              (project.link?.isNotEmpty ?? false),
                        )
                        .map((project) {
                          final techs = (project.technologies ?? []).join(', ');
                          final link = project.link ?? '';
                          return pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                children: [
                                  pw.Text(
                                    project.name.length > 50
                                        ? project.name.substring(0, 50)
                                        : project.name,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              pw.SizedBox(height: 3),

                              // Technologies
                              if (techs.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Container(
                                      child: pw.Text(
                                        techs.length > 100
                                            ? techs.substring(0, 100)
                                            : techs,
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                              // Link
                              if (link.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Container(
                                      child: pw.Text(
                                        link.length > 50
                                            ? link.substring(0, 50)
                                            : link,
                                        style: pw.TextStyle(
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                              // Description
                              if ((project.description ?? '').isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Column(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: _buildPdfDescriptionWidgets(
                                      text: project.description.substring(
                                        0,
                                        project.description.length > 500
                                            ? 500
                                            : project.description.length,
                                      ),
                                      isBulletFormat: project.isBulletFormat,
                                      textStyle: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                      bulletColor: textColor,
                                      maxLineLength: 500,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }),
                  ],
                ],
              ),
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildBasicPdfDot(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  static List<pw.Widget> _buildBasicSkillsGrid(
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();

    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length
          ? startIndex + itemsPerColumn
          : skills.length;

      if (startIndex < skills.length) {
        columns.add(
          pw.Container(
            width: 120,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _buildBasicSkillsColumn(
                startIndex,
                endIndex,
                skills,
                regularFont,
              ),
            ),
          ),
        );
      } else {
        columns.add(pw.Container(width: 120, child: pw.Container()));
      }

      // Add small horizontal gap between columns to match Creative spacing
      if (col < 2) columns.add(pw.SizedBox(width: 8));
    }

    return columns;
  }

  static List<pw.Widget> _buildBasicSkillsColumn(
    int start,
    int end,
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: i == start ? 0 : 4),
          child: pw.Row(
            children: [
              _buildBasicPdfDot(3, PdfColor.fromHex('384c41')),
              pw.Container(
                child: pw.Text(
                  ' ${skills[i].length > 50 ? skills[i].substring(0, 50) : skills[i]}',
                  style: pw.TextStyle(fontSize: 8, font: regularFont),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  } // ========== CREATIVE DESIGN ==========

  static Future<void> _buildCreativeDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts (with fallback to default if not available)
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // ================= HEADER =================
            pw.Container(
              width: double.infinity,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Container(
                    child: pw.Container(
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.start,
                        children: [
                          pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.center,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              // Name
                              pw.Text(
                                personalInfo.fullName.isNotEmpty
                                    ? (personalInfo.fullName.length > 30
                                              ? personalInfo.fullName.substring(
                                                  0,
                                                  30,
                                                )
                                              : personalInfo.fullName)
                                          .toUpperCase()
                                    : '',
                                style: pw.TextStyle(
                                  color: PdfColor.fromHex('384c41'),
                                  fontSize: 22,
                                  font: boldFont,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                              pw.SizedBox(height: 2),

                              // Info/Title
                              pw.Text(
                                personalInfo.info.isNotEmpty
                                    ? (personalInfo.info.length > 60
                                          ? personalInfo.info.substring(0, 60)
                                          : personalInfo.info)
                                    : '',
                                style: pw.TextStyle(
                                  color: PdfColor.fromHex('384c41'),
                                  fontSize: 8,
                                  font: italicFont,
                                  fontStyle: pw.FontStyle.italic,
                                ),
                              ),

                              // Phone and Email
                              if (personalInfo.phone.isNotEmpty ||
                                  personalInfo.email.isNotEmpty) ...[
                                pw.SizedBox(height: 6),
                                pw.Row(
                                  children: [
                                    if (personalInfo.phone.isNotEmpty) ...[
                                      _buildPdfDot(
                                        3,
                                        PdfColor.fromHex('384c41'),
                                      ),
                                      pw.Text(
                                        ' ${personalInfo.phone.length > 15 ? personalInfo.phone.substring(0, 15) : personalInfo.phone}',
                                        style: pw.TextStyle(
                                          color: PdfColor.fromHex('384c41'),
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                    if (personalInfo.phone.isNotEmpty &&
                                        personalInfo.email.isNotEmpty)
                                      pw.SizedBox(width: 8),
                                    if (personalInfo.email.isNotEmpty) ...[
                                      _buildPdfDot(
                                        3,
                                        PdfColor.fromHex('384c41'),
                                      ),
                                      pw.Text(
                                        ' ${personalInfo.email.length > 30 ? personalInfo.email.substring(0, 30) : personalInfo.email}',
                                        style: pw.TextStyle(
                                          color: PdfColor.fromHex('384c41'),
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],

                              // LinkedIn and Location
                              if (personalInfo.linkedIn.isNotEmpty ||
                                  personalInfo.location.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 6),
                                  child: pw.Row(
                                    children: [
                                      if (personalInfo.linkedIn.isNotEmpty) ...[
                                        _buildPdfDot(
                                          3,
                                          PdfColor.fromHex('384c41'),
                                        ),
                                        pw.Text(
                                          ' ${personalInfo.linkedIn.length > 50 ? personalInfo.linkedIn.substring(0, 50) : personalInfo.linkedIn}',
                                          style: pw.TextStyle(
                                            color: PdfColor.fromHex('384c41'),
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ],
                                      if (personalInfo.linkedIn.isNotEmpty &&
                                          personalInfo.location.isNotEmpty)
                                        pw.SizedBox(width: 8),
                                      if (personalInfo.location.isNotEmpty) ...[
                                        _buildPdfDot(
                                          3,
                                          PdfColor.fromHex('384c41'),
                                        ),
                                        pw.Text(
                                          ' ${personalInfo.location.length > 30 ? personalInfo.location.substring(0, 30) : personalInfo.location}',
                                          style: pw.TextStyle(
                                            color: PdfColor.fromHex('384c41'),
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),

                              // Website
                              if (personalInfo.website.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 6),
                                  child: pw.Row(
                                    children: [
                                      _buildPdfDot(
                                        3,
                                        PdfColor.fromHex('384c41'),
                                      ),
                                      pw.Text(
                                        ' ${personalInfo.website.length > 50 ? personalInfo.website.substring(0, 50) : personalInfo.website}',
                                        style: pw.TextStyle(
                                          color: PdfColor.fromHex('384c41'),
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                          pw.SizedBox(width: 8),
                        ],
                      ),
                    ),
                  ),

                  // Profile Image
                  pw.Container(
                    width: 80,
                    height: 80,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.black,
                      shape: pw.BoxShape.circle,
                    ),
                    child: imageBytes != null
                        ? pw.ClipOval(
                            child: pw.Image(
                              pw.MemoryImage(imageBytes),
                              fit: pw.BoxFit.cover,
                              width: 80,
                              height: 80,
                            ),
                          )
                        : pw.ClipOval(),
                  ),
                ],
              ),
            ),

            // ================= MAIN CONTENT =================
            pw.Container(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // OBJECTIVE SECTION
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    pw.SizedBox(height: 14),
                    pw.Text(
                      'OBJECTIVE',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    pw.SizedBox(height: 12),
                    ..._buildPdfDescriptionWidgets(
                      text: personalInfo.professionalSummary.length > 500
                          ? personalInfo.professionalSummary.substring(0, 500)
                          : personalInfo.professionalSummary,
                      isBulletFormat: personalInfo.isBulletFormat,
                      textStyle: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        font: regularFont,
                      ),
                      bulletColor: PdfColor.fromHex('384c41'),
                      maxLineLength: 500,
                    ),
                  ],

                  // WORK SECTION
                  // if (experiences.any((e) =>
                  //     e.jobTitle.isNotEmpty ||
                  //     e.company.isNotEmpty ||
                  //     e.startDate.isNotEmpty ||
                  //     e.endDate.isNotEmpty ||
                  //     e.description.isNotEmpty)) ...[
                  //   pw.SizedBox(height: 16),
                  //   pw.Text(
                  //     'WORK',
                  //     style: pw.TextStyle(
                  //       color: PdfColor.fromHex('384c41'),
                  //       fontSize: 10,
                  //       font: boldFont,
                  //       fontWeight: pw.FontWeight.bold,
                  //     ),
                  //   ),
                  //   pw.SizedBox(height: 3),
                  //   pw.Divider(
                  //     color: PdfColor.fromHex('384c41'),
                  //     thickness: 1,
                  //     height: 0,
                  //   ),
                  //   ...experiences.where((exp) =>
                  //     exp.jobTitle.isNotEmpty ||
                  //     exp.company.isNotEmpty ||
                  //     exp.startDate.isNotEmpty
                  //   ).map((exp) {
                  //     return pw.Column(
                  //       children: [
                  //         pw.SizedBox(height: 12),
                  //         pw.Row(
                  //           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  //           crossAxisAlignment: pw.CrossAxisAlignment.start,
                  //           children: [
                  //             pw.Text(
                  //               exp.jobTitle.isNotEmpty
                  //                   ? '${exp.jobTitle.length > 30 ? exp.jobTitle.substring(0, 30) : exp.jobTitle},'
                  //                   : '',
                  //               style: pw.TextStyle(
                  //                 color: PdfColors.black,
                  //                 fontSize: 8,
                  //                 font: boldFont,
                  //                 fontWeight: pw.FontWeight.bold,
                  //               ),
                  //             ),
                  //             pw.Text(
                  //               '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                  //               style: pw.TextStyle(
                  //                 color: PdfColors.black,
                  //                 fontSize: 8,
                  //                 font: regularFont,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //         if (exp.company.isNotEmpty)
                  //           pw.Row(
                  //             children: [
                  //               pw.Text(
                  //                 exp.company.length > 50
                  //                     ? exp.company.substring(0, 50)
                  //                     : exp.company,
                  //                 style: pw.TextStyle(
                  //                   color: PdfColors.black,
                  //                   fontStyle: pw.FontStyle.italic,
                  //                   fontSize: 8,
                  //                   font: italicFont,
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         pw.SizedBox(height: 1),
                  //         if (exp.website?.isNotEmpty ?? false)
                  //           pw.Padding(
                  //             padding: const pw.EdgeInsets.only(top: 0),
                  //             child: pw.Row(
                  //               children: [
                  //                 pw.Text(
                  //                   exp.website!.length > 50
                  //                       ? exp.website!.substring(0, 50)
                  //                       : exp.website!,
                  //                   style: pw.TextStyle(
                  //                     color: PdfColors.black,
                  //                     fontSize: 8,
                  //                     font: regularFont,
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         if (exp.description.isNotEmpty) ...[
                  //           pw.SizedBox(height: 4),
                  //           ...exp.description
                  //               .split('\n')
                  //               .where((point) => point.trim().isNotEmpty)
                  //               .map((point) => pw.Column(
                  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
                  //                     children: [
                  //                       pw.Row(
                  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
                  //                         children: [
                  //                           pw.Text(
                  //                             '- ',
                  //                             style: pw.TextStyle(
                  //                               color: PdfColors.black,
                  //                               fontSize: 8,
                  //                               font: regularFont,
                  //                             ),
                  //                           ),
                  //                           pw.Expanded(
                  //                             child: pw.Text(
                  //                               point.trim().length > 200
                  //                                   ? point.trim().substring(0, 200)
                  //                                   : point.trim(),
                  //                               style: pw.TextStyle(
                  //                                 color: PdfColors.black,
                  //                                 fontSize: 8,
                  //                                 font: regularFont,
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
                  if (education.any(
                    (edu) =>
                        edu.degree.isNotEmpty ||
                        edu.school.isNotEmpty ||
                        edu.graduationDate.isNotEmpty ||
                        edu.location.isNotEmpty ||
                        edu.fieldOfStudy.isNotEmpty ||
                        edu.gpa.isNotEmpty ||
                        edu.description.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Text(
                      'EDUCATION',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    ...education
                        .where(
                          (edu) =>
                              edu.degree.isNotEmpty ||
                              edu.school.isNotEmpty ||
                              edu.graduationDate.isNotEmpty ||
                              edu.location.isNotEmpty ||
                              edu.fieldOfStudy.isNotEmpty ||
                              edu.gpa.isNotEmpty ||
                              edu.description.isNotEmpty,
                        )
                        .map((edu) {
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    edu.degree.isNotEmpty
                                        ? '${edu.degree.length > 50 ? edu.degree.substring(0, 50) : edu.degree},'
                                        : '',
                                    style: pw.TextStyle(
                                      color: PdfColors.black,
                                      fontSize: 8,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.Text(
                                    edu.graduationDate,
                                    style: pw.TextStyle(
                                      color: PdfColors.black,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),

                              // School and Location on same line
                              if (edu.school.isNotEmpty ||
                                  edu.location.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      '${edu.school.isNotEmpty ? (edu.school.length > 50 ? edu.school.substring(0, 50) : edu.school) : ''}${(edu.school.isNotEmpty && edu.location.isNotEmpty) ? ' - ' : ''}${edu.location.isNotEmpty ? (edu.location.length > 50 ? edu.location.substring(0, 50) : edu.location) : ''}',
                                      style: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontStyle: pw.FontStyle.italic,
                                        fontSize: 8,
                                        font: italicFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Field of Study
                              if (edu.fieldOfStudy.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.fieldOfStudy.length > 50
                                          ? edu.fieldOfStudy.substring(0, 50)
                                          : edu.fieldOfStudy,
                                      style: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // GPA
                              if (edu.gpa.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 0),
                                  child: pw.Row(
                                    children: [
                                      pw.Text(
                                        'GPA: ${edu.gpa.length > 50 ? edu.gpa.substring(0, 50) : edu.gpa}',
                                        style: pw.TextStyle(
                                          color: PdfColors.black,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              // Description
                              if (edu.description.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 3),
                                  child: pw.Column(
                                    children: _buildPdfDescriptionWidgets(
                                      text: edu.description.substring(
                                        0,
                                        edu.description.length > 300
                                            ? 300
                                            : edu.description.length,
                                      ),
                                      isBulletFormat: edu.isBulletFormat,
                                      textStyle: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                      bulletColor: PdfColor.fromHex('384c41'),
                                      maxLineLength: 300,
                                    ),
                                  ),
                                ),
                              pw.SizedBox(height: 8),
                            ],
                          );
                        }),
                  ],

                  // SKILLS SECTION
                  if (skills.any((skill) => skill.isNotEmpty)) ...[
                    pw.SizedBox(height: 16),
                    pw.Text(
                      'SKILLS',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    pw.SizedBox(height: 12),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: _buildPdfSkillsGrid(skills, regularFont),
                    ),
                  ],

                  // CERTIFICATION SECTION
                  if (certifications.any(
                    (cert) =>
                        cert.name.isNotEmpty ||
                        cert.organization.isNotEmpty ||
                        cert.issueDate.isNotEmpty ||
                        (cert.link?.isNotEmpty ?? false) ||
                        (cert.credentialId ?? '').isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Text(
                      'CERTIFICATION',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    ...certifications
                        .where(
                          (cert) =>
                              cert.name.isNotEmpty ||
                              cert.organization.isNotEmpty ||
                              cert.issueDate.isNotEmpty ||
                              (cert.link?.isNotEmpty ?? false) ||
                              (cert.credentialId ?? '').isNotEmpty,
                        )
                        .map((cert) {
                          String certLink = cert.link ?? '';
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                children: [
                                  pw.Row(
                                    children: [
                                      pw.Text(
                                        cert.name.isNotEmpty
                                            ? '${cert.name.length > 30 ? cert.name.substring(0, 30) : cert.name},'
                                            : '',
                                        style: pw.TextStyle(
                                          color: PdfColors.black,
                                          fontSize: 8,
                                          font: boldFont,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      if (cert.organization.isNotEmpty)
                                        pw.Text(
                                          ' ${cert.organization.length > 30 ? cert.organization.substring(0, 30) : cert.organization}',
                                          style: pw.TextStyle(
                                            color: PdfColors.black,
                                            fontStyle: pw.FontStyle.italic,
                                            fontSize: 8,
                                            font: italicFont,
                                          ),
                                        ),
                                    ],
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                                      textAlign: pw.TextAlign.right,
                                      style: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              pw.SizedBox(height: 3),

                              // Credential ID
                              if ((cert.credentialId ?? '').isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 0),
                                  child: pw.Row(
                                    children: [
                                      pw.Text(
                                        'Credential ID: ${cert.credentialId}',
                                        style: pw.TextStyle(
                                          color: PdfColors.black,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              // Link
                              if (certLink.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 0),
                                  child: pw.Row(
                                    children: [
                                      pw.Text(
                                        certLink.length > 50
                                            ? certLink.substring(0, 50)
                                            : certLink,
                                        style: pw.TextStyle(
                                          color: PdfColors.black,
                                          fontSize: 8,
                                          font: regularFont,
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
                    pw.SizedBox(height: 16),
                    pw.Text(
                      'HOBBIES',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    pw.SizedBox(height: 12),
                    pw.Column(
                      children: [
                        pw.Container(
                          child: pw.Text(
                            hobbies.join(', '),
                            textAlign: pw.TextAlign.left,
                            style: pw.TextStyle(
                              color: PdfColors.black,
                              fontSize: 8,
                              font: regularFont,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                  // PROJECTS SECTION
                  if (projects.any(
                    (project) =>
                        project.name.isNotEmpty ||
                        project.description.isNotEmpty ||
                        (project.technologies.isNotEmpty) ||
                        (project.startDate?.isNotEmpty ?? false) ||
                        (project.endDate?.isNotEmpty ?? false) ||
                        (project.link?.isNotEmpty ?? false),
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Text(
                      'PROJECTS',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    ...projects
                        .where(
                          (project) =>
                              project.name.isNotEmpty ||
                              project.description.isNotEmpty ||
                              (project.technologies.isNotEmpty) ||
                              (project.startDate?.isNotEmpty ?? false) ||
                              (project.endDate?.isNotEmpty ?? false) ||
                              (project.link?.isNotEmpty ?? false),
                        )
                        .map((project) {
                          final techs = (project.technologies ?? []).join(', ');
                          final link = project.link ?? '';
                          return pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Expanded(
                                    child: pw.Text(
                                      project.name.length > 50
                                          ? project.name.substring(0, 50)
                                          : project.name,
                                      style: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if ((project.startDate ?? '').isNotEmpty ||
                                      (project.endDate ?? '').isNotEmpty)
                                    pw.Text(
                                      '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' - ${project.endDate}' : ''}',
                                      style: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                ],
                              ),

                              // Technologies on next line
                              if (techs.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          techs.length > 100
                                              ? techs.substring(0, 100)
                                              : techs,
                                          style: pw.TextStyle(
                                            color: PdfColors.black,
                                            fontStyle: pw.FontStyle.italic,
                                            fontSize: 8,
                                            font: italicFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              // Project Link
                              if (link.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          link.length > 50
                                              ? link.substring(0, 50)
                                              : link,
                                          style: pw.TextStyle(
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              pw.SizedBox(height: 3),

                              // Description
                              if ((project.description ?? '').isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 0),
                                  child: pw.Column(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: _buildPdfDescriptionWidgets(
                                      text: project.description.length > 500
                                          ? project.description.substring(
                                              0,
                                              500,
                                            )
                                          : project.description,
                                      isBulletFormat: project.isBulletFormat,
                                      textStyle: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                      bulletColor: PdfColor.fromHex('384c41'),
                                      maxLineLength: 500,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }),
                  ],

                  // EXPERIENCE SECTION (Detailed)
                  if (experiences.isNotEmpty) ...[
                    pw.SizedBox(height: 16),
                    pw.Text(
                      'EXPERIENCE',
                      style: pw.TextStyle(
                        color: PdfColor.fromHex('384c41'),
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(
                      color: PdfColor.fromHex('384c41'),
                      thickness: 1,
                      height: 0,
                    ),
                    ...experiences.map((exp) {
                      return pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 12),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                child: pw.Text(
                                  exp.jobTitle.isNotEmpty
                                      ? (exp.jobTitle.length > 50
                                            ? exp.jobTitle.substring(0, 50)
                                            : exp.jobTitle)
                                      : '',
                                  style: pw.TextStyle(
                                    color: PdfColors.black,
                                    fontSize: 8,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Company, Location and Date on same line
                          if (exp.company.isNotEmpty ||
                              exp.startDate.isNotEmpty ||
                              exp.endDate.isNotEmpty)
                            pw.Padding(
                              padding: const pw.EdgeInsets.only(top: 2),
                              child: pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Expanded(
                                    child: pw.Row(
                                      children: [
                                        if (exp.company.isNotEmpty)
                                          pw.Flexible(
                                            child: pw.Text(
                                              exp.company.length > 50
                                                  ? exp.company.substring(0, 50)
                                                  : exp.company,
                                              style: pw.TextStyle(
                                                color: PdfColors.black,
                                                fontStyle: pw.FontStyle.italic,
                                                fontSize: 8,
                                                font: italicFont,
                                              ),
                                            ),
                                          ),
                                        if (exp.location.isNotEmpty) ...[
                                          pw.SizedBox(width: 6),
                                          pw.Flexible(
                                            child: pw.Text(
                                              exp.location.length > 50
                                                  ? exp.location.substring(
                                                      0,
                                                      50,
                                                    )
                                                  : exp.location,
                                              style: pw.TextStyle(
                                                color: PdfColors.black,
                                                fontSize: 8,
                                                font: regularFont,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  if (exp.startDate.isNotEmpty ||
                                      exp.endDate.isNotEmpty)
                                    pw.Text(
                                      '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                                      style: pw.TextStyle(
                                        color: PdfColors.black,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                ],
                              ),
                            ),

                          pw.SizedBox(height: 4),

                          // Description Points
                          if (exp.description.isNotEmpty)
                            ..._buildPdfDescriptionWidgets(
                              text: exp.description,
                              isBulletFormat: exp.isBulletFormat,
                              textStyle: pw.TextStyle(
                                color: PdfColors.black,
                                fontSize: 8,
                                font: regularFont,
                              ),
                              bulletColor: PdfColor.fromHex('384c41'),
                              maxLineLength: 200,
                            ),
                        ],
                      );
                    }),
                  ],
                ],
              ),
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildPdfDot(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  static List<pw.Widget> _buildPdfDescriptionWidgets({
    required String text,
    required bool isBulletFormat,
    required pw.TextStyle textStyle,
    int? maxLineLength,
    PdfColor? bulletColor,
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return const [];

    final lines = trimmed
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    // If text has only one line or user didn't select bullet format, return as normal text
    if (!isBulletFormat || lines.length <= 1) {
      return [pw.Text(trimmed, style: textStyle)];
    }

    return lines
        .map(
          (line) {
            final safeLine =
                maxLineLength != null && line.length > maxLineLength
                    ? line.substring(0, maxLineLength)
                    : line;
            return pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 2),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 3, right: 6),
                    child: pw.Container(
                      width: 3,
                      height: 3,
                      decoration: pw.BoxDecoration(
                        color: bulletColor ?? textStyle.color ?? PdfColors.black,
                        shape: pw.BoxShape.circle,
                      ),
                    ),
                  ),
                  pw.Expanded(child: pw.Text(safeLine, style: textStyle)),
                ],
              ),
            );
          },
        )
        .toList();
  }

  static List<pw.Widget> _buildPdfSkillsGrid(
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();

    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length
          ? startIndex + itemsPerColumn
          : skills.length;

      if (startIndex < skills.length) {
        columns.add(
          pw.Container(
            width: 120,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _buildPdfSkillsColumn(
                startIndex,
                endIndex,
                skills,
                regularFont,
              ),
            ),
          ),
        );
      } else {
        columns.add(pw.Container(width: 120, child: pw.Container()));
      }

      // Small horizontal gap between columns for better spacing
      if (col < 2) columns.add(pw.SizedBox(width: 8));
    }

    return columns;
  }

  static List<pw.Widget> _buildPdfSkillsColumn(
    int start,
    int end,
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: i == start ? 0 : 4),
          child: pw.Row(
            children: [
              _buildPdfDot(3, PdfColor.fromHex('384c41')),
              pw.Container(
                child: pw.Text(
                  ' ${skills[i].length > 20 ? skills[i].substring(0, 20) : skills[i]}',
                  style: pw.TextStyle(fontSize: 7, font: regularFont),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  // Helper method for building skills columns in PDF (same as in CreativeDesign)
  static List<pw.Widget> _buildSkillsyColumnPdf(
    List<String> skills,
    int start,
    int end,
    double fontSize,
    PdfColor color,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: i == start ? 0 : 4),
          child: pw.Row(
            children: [
              pw.Container(
                width: 3,
                height: 3,
                decoration: pw.BoxDecoration(
                  color: color,
                  shape: pw.BoxShape.circle,
                ),
              ),
              pw.Text(' ${skills[i]}', style: pw.TextStyle(fontSize: fontSize)),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  // ========== MODERN DESIGN ==========
  // ========== MODERN DESIGN ==========
  static Future<void> _buildModernDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final greenColor = PdfColor.fromHex('#2E7D32'); // Green[800] equivalent
    final textColor = PdfColor.fromHex('#384c41');
    final blackColor = PdfColors.black;
    final grey200 = PdfColor.fromInt(
      0xffeeeef6,
    ); // Light grey for section headers

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // ================= HEADER (EXACTLY LIKE MODERNTEMPLATE) =================
            pw.Container(
              width: double.infinity,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        // Name
                        pw.Text(
                          personalInfo.fullName.isNotEmpty
                              ? (personalInfo.fullName.length > 30
                                        ? personalInfo.fullName.substring(0, 30)
                                        : personalInfo.fullName)
                                    .toUpperCase()
                              : '',
                          style: pw.TextStyle(
                            color: greenColor,
                            fontSize: 22,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                          softWrap: true,
                          maxLines: 2,
                        ),
                        pw.SizedBox(height: 2),

                        // Title/Info
                        pw.Text(
                          personalInfo.info.isNotEmpty
                              ? (personalInfo.info.length > 60
                                    ? personalInfo.info.substring(0, 60)
                                    : personalInfo.info)
                              : '',
                          style: pw.TextStyle(
                            color: greenColor,
                            fontSize: 8,
                            font: italicFont,
                            fontStyle: pw.FontStyle.italic,
                          ),
                        ),

                        // Phone and Email
                        if (personalInfo.phone.isNotEmpty ||
                            personalInfo.email.isNotEmpty) ...[
                          pw.SizedBox(height: 6),
                          pw.Row(
                            children: [
                              if (personalInfo.phone.isNotEmpty) ...[
                                _buildModernPdfDot(3, greenColor),
                                pw.SizedBox(width: 4),
                                pw.Text(
                                  personalInfo.phone.length > 15
                                      ? personalInfo.phone.substring(0, 15)
                                      : personalInfo.phone,
                                  style: pw.TextStyle(
                                    color: greenColor,
                                    fontSize: 8,
                                    font: regularFont,
                                  ),
                                ),
                              ],
                              if (personalInfo.phone.isNotEmpty &&
                                  personalInfo.email.isNotEmpty)
                                pw.SizedBox(width: 8),
                              if (personalInfo.email.isNotEmpty) ...[
                                _buildModernPdfDot(3, greenColor),
                                pw.SizedBox(width: 4),
                                pw.Text(
                                  personalInfo.email.length > 254
                                      ? personalInfo.email.substring(0, 254)
                                      : personalInfo.email,
                                  style: pw.TextStyle(
                                    color: greenColor,
                                    fontSize: 8,
                                    font: regularFont,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],

                        // LinkedIn
                        if (personalInfo.linkedIn.isNotEmpty)
                          pw.Padding(
                            padding: const pw.EdgeInsets.only(top: 6),
                            child: pw.Row(
                              children: [
                                _buildModernPdfDot(3, greenColor),
                                pw.SizedBox(width: 4),
                                pw.Text(
                                  personalInfo.linkedIn.length > 50
                                      ? personalInfo.linkedIn.substring(0, 50)
                                      : personalInfo.linkedIn,
                                  style: pw.TextStyle(
                                    color: greenColor,
                                    fontSize: 8,
                                    font: regularFont,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Location
                        if (personalInfo.location.isNotEmpty)
                          pw.Padding(
                            padding: const pw.EdgeInsets.only(top: 6),
                            child: pw.Row(
                              children: [
                                _buildModernPdfDot(3, greenColor),
                                pw.SizedBox(width: 4),
                                pw.Text(
                                  personalInfo.location.length > 30
                                      ? personalInfo.location.substring(0, 30)
                                      : personalInfo.location,
                                  style: pw.TextStyle(
                                    color: greenColor,
                                    fontSize: 8,
                                    font: regularFont,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Website
                        if (personalInfo.website.isNotEmpty)
                          pw.Padding(
                            padding: const pw.EdgeInsets.only(top: 6),
                            child: pw.Row(
                              children: [
                                _buildModernPdfDot(3, greenColor),
                                pw.SizedBox(width: 4),
                                pw.Text(
                                  personalInfo.website.length > 50
                                      ? personalInfo.website.substring(0, 50)
                                      : personalInfo.website,
                                  style: pw.TextStyle(
                                    color: greenColor,
                                    fontSize: 8,
                                    font: regularFont,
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
            ),

            pw.SizedBox(height: 28),

            // ================= MAIN CONTENT =================
            pw.Container(
              child: pw.Column(
                children: [
                  // OBJECTIVE SECTION
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    _buildModernSectionHeader(
                      'OBJECTIVE',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 12),
                    ..._buildPdfDescriptionWidgets(
                      text: personalInfo.professionalSummary.isNotEmpty
                          ? (personalInfo.professionalSummary.length > 500
                                ? personalInfo.professionalSummary.substring(
                                    0,
                                    500,
                                  )
                                : personalInfo.professionalSummary)
                          : "",
                      isBulletFormat: personalInfo.isBulletFormat,
                      textStyle: pw.TextStyle(
                        color: blackColor,
                        fontSize: 8,
                        font: regularFont,
                      ),
                      bulletColor: greenColor,
                      maxLineLength: 500,
                    ),
                  ],

                  // WORK SECTION (commented out in template but kept for reference)
                  // if (experiences.any((e) =>
                  //     e.jobTitle.isNotEmpty ||
                  //     e.company.isNotEmpty ||
                  //     e.startDate.isNotEmpty)) ...[
                  //   pw.SizedBox(height: 20),
                  //   _buildModernSectionHeader('WORK', grey200, greenColor, boldFont),
                  //   ...experiences.where((exp) =>
                  //     exp.jobTitle.isNotEmpty ||
                  //     exp.company.isNotEmpty ||
                  //     exp.startDate.isNotEmpty
                  //   ).map((exp) => _buildModernWorkEntry(exp, regularFont, boldFont, italicFont)).toList(),
                  // ],

                  // EDUCATION SECTION
                  if (education.any(
                    (edu) =>
                        edu.degree.isNotEmpty ||
                        edu.school.isNotEmpty ||
                        edu.graduationDate.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 20),
                    _buildModernSectionHeader(
                      'EDUCATION',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    ...education
                        .where(
                          (edu) =>
                              edu.degree.isNotEmpty ||
                              edu.school.isNotEmpty ||
                              edu.graduationDate.isNotEmpty,
                        )
                        .map((edu) {
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    edu.degree.isNotEmpty
                                        ? '${edu.degree.length > 50 ? edu.degree.substring(0, 50) : edu.degree},'
                                        : '',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.Text(
                                    edu.graduationDate,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),

                              // School
                              if (edu.school.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.school.length > 50
                                          ? edu.school.substring(0, 50)
                                          : edu.school,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontStyle: pw.FontStyle.italic,
                                        fontSize: 8,
                                        font: italicFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Location
                              if (edu.location.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.location.length > 50
                                          ? edu.location.substring(0, 50)
                                          : edu.location,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Field of Study
                              if (edu.fieldOfStudy.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.fieldOfStudy.length > 50
                                          ? edu.fieldOfStudy.substring(0, 50)
                                          : edu.fieldOfStudy,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // GPA
                              if (edu.gpa.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 0),
                                  child: pw.Row(
                                    children: [
                                      pw.Text(
                                        'GPA: ${edu.gpa.length > 50 ? edu.gpa.substring(0, 50) : edu.gpa}',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              // Description
                              if (edu.description.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 3),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          edu.description.length > 300
                                              ? edu.description.substring(
                                                  0,
                                                  300,
                                                )
                                              : edu.description,
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              pw.SizedBox(height: 8),
                            ],
                          );
                        }),
                  ],

                  // SKILLS SECTION
                  if (skills.any((skill) => skill.isNotEmpty)) ...[
                    pw.SizedBox(height: 20),
                    _buildModernSectionHeader(
                      'SKILLS',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 12),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: _buildModernSkillsGrid(skills, regularFont),
                    ),
                  ],

                  // CERTIFICATION SECTION
                  if (certifications.any(
                    (cert) =>
                        cert.name.isNotEmpty ||
                        cert.organization.isNotEmpty ||
                        cert.issueDate.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 20),
                    _buildModernSectionHeader(
                      'CERTIFICATION',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    ...certifications
                        .where(
                          (cert) =>
                              cert.name.isNotEmpty ||
                              cert.organization.isNotEmpty ||
                              cert.issueDate.isNotEmpty,
                        )
                        .map((cert) {
                          String certLink = cert.link ?? '';
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Row(
                                    children: [
                                      pw.Text(
                                        cert.name.isNotEmpty
                                            ? '${cert.name.length > 30 ? cert.name.substring(0, 30) : cert.name},'
                                            : '',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: boldFont,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      if (cert.organization.isNotEmpty)
                                        pw.Text(
                                          ' ${cert.organization.length > 30 ? cert.organization.substring(0, 30) : cert.organization}',
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontStyle: pw.FontStyle.italic,
                                            fontSize: 8,
                                            font: italicFont,
                                          ),
                                        ),
                                    ],
                                  ),
                                  pw.Text(
                                    '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),
                              pw.SizedBox(height: 3),

                              // Credential ID
                              if ((cert.credentialId ?? '').isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      'Credential ID: ${cert.credentialId}',
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Link
                              if (certLink.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Expanded(
                                      child: pw.Text(
                                        certLink.length > 50
                                            ? certLink.substring(0, 50)
                                            : certLink,
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          );
                        }),
                  ],

                  // HOBBIES SECTION
                  if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                    pw.SizedBox(height: 20),
                    _buildModernSectionHeader(
                      'HOBBIES',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 12),
                    pw.Row(
                      children: [
                        pw.Expanded(
                          child: pw.Text(
                            hobbies.join(', '),
                            textAlign: pw.TextAlign.left,
                            style: pw.TextStyle(
                              color: blackColor,
                              fontSize: 8,
                              font: regularFont,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                  // PROJECTS SECTION
                  if (projects.any(
                    (project) =>
                        project.name.isNotEmpty ||
                        project.description.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 20),
                    _buildModernSectionHeader(
                      'PROJECTS',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    ...projects
                        .where(
                          (project) =>
                              project.name.isNotEmpty ||
                              project.description.isNotEmpty ||
                              (project.technologies.isNotEmpty),
                        )
                        .map((project) {
                          final techs = (project.technologies ?? []).join(', ');
                          final link = project.link ?? '';
                          return pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                children: [
                                  pw.Expanded(
                                    child: pw.Text(
                                      project.name.length > 50
                                          ? project.name.substring(0, 50)
                                          : project.name,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // Technologies and dates
                              if (techs.isNotEmpty ||
                                  (project.startDate ?? '').isNotEmpty ||
                                  (project.endDate ?? '').isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: techs.isNotEmpty
                                            ? pw.Text(
                                                techs.length > 100
                                                    ? techs.substring(0, 100)
                                                    : techs,
                                                style: pw.TextStyle(
                                                  color: blackColor,
                                                  fontStyle:
                                                      pw.FontStyle.italic,
                                                  fontSize: 8,
                                                  font: italicFont,
                                                ),
                                              )
                                            : pw.Container(),
                                      ),
                                      if ((project.startDate ?? '')
                                              .isNotEmpty ||
                                          (project.endDate ?? '').isNotEmpty)
                                        pw.Text(
                                          '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' - ${project.endDate}' : ''}',
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),

                              // Link
                              if (link.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          link.length > 50
                                              ? link.substring(0, 50)
                                              : link,
                                          style: pw.TextStyle(
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              pw.SizedBox(height: 3),

                              // Description
                              if ((project.description ?? '').isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 0),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          project.description.length > 500
                                              ? project.description.substring(
                                                  0,
                                                  500,
                                                )
                                              : project.description,
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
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

                  // EXPERIENCES SECTION (detailed)
                  if (experiences.isNotEmpty) ...[
                    pw.SizedBox(height: 20),
                    _buildModernSectionHeader(
                      'EXPERIENCES',
                      grey200,
                      greenColor,
                      boldFont,
                    ),
                    ...experiences.map((exp) {
                      return pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 12),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                child: pw.Text(
                                  exp.jobTitle.isNotEmpty
                                      ? (exp.jobTitle.length > 50
                                            ? exp.jobTitle.substring(0, 50)
                                            : exp.jobTitle)
                                      : '',
                                  style: pw.TextStyle(
                                    color: blackColor,
                                    fontSize: 8,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Company and Location
                          if (exp.company.isNotEmpty || exp.location.isNotEmpty)
                            pw.Row(
                              children: [
                                if (exp.company.isNotEmpty)
                                  pw.Container(
                                    constraints: pw.BoxConstraints(
                                      maxWidth: 200,
                                    ),
                                    child: pw.Text(
                                      exp.company.length > 50
                                          ? exp.company.substring(0, 50)
                                          : exp.company,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontStyle: pw.FontStyle.italic,
                                        fontSize: 8,
                                        font: italicFont,
                                      ),
                                      softWrap: true,
                                      maxLines: 2,
                                    ),
                                  ),
                                if (exp.location.isNotEmpty) ...[
                                  if (exp.company.isNotEmpty)
                                    pw.SizedBox(width: 6),
                                  pw.Container(
                                    constraints: pw.BoxConstraints(
                                      maxWidth: 150,
                                    ),
                                    child: pw.Text(
                                      exp.location.length > 50
                                          ? exp.location.substring(0, 50)
                                          : exp.location,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                      softWrap: true,
                                      maxLines: 2,
                                    ),
                                  ),
                                ],
                              ],
                            ),

                          pw.SizedBox(height: 1),

                          // Dates
                          pw.Row(
                            children: [
                              pw.Text(
                                '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                                style: pw.TextStyle(
                                  color: blackColor,
                                  fontSize: 8,
                                  font: regularFont,
                                ),
                              ),
                            ],
                          ),

                          pw.SizedBox(height: 4),

                          // Description Points
                          if (exp.description.isNotEmpty)
                            ...exp.description
                                .split('\n')
                                .where((point) => point.trim().isNotEmpty)
                                .map(
                                  (point) => pw.Row(
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Text(
                                        '- ',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                      pw.Expanded(
                                        child: pw.Text(
                                          point.trim().length > 200
                                              ? point.trim().substring(0, 200)
                                              : point.trim(),
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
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

                  pw.SizedBox(height: 20),
                ],
              ),
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildModernPdfDot(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  static pw.Widget _buildModernSectionHeader(
    String title,
    PdfColor bgColor,
    PdfColor textColor,
    pw.Font? boldFont,
  ) {
    return pw.Container(
      height: 20,
      width: double.infinity,
      color: bgColor,
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.center,
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(
              color: textColor,
              fontSize: 10,
              font: boldFont,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static List<pw.Widget> _buildModernSkillsGrid(
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();

    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length
          ? startIndex + itemsPerColumn
          : skills.length;

      if (startIndex < skills.length) {
        columns.add(
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _buildModernSkillsColumn(
                startIndex,
                endIndex,
                skills,
                regularFont,
              ),
            ),
          ),
        );
      } else {
        columns.add(pw.Expanded(child: pw.Container()));
      }
    }

    return columns;
  }

  static List<pw.Widget> _buildModernSkillsColumn(
    int start,
    int end,
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: i == start ? 0 : 4),
          child: pw.Row(
            children: [
              _buildModernPdfDot(3, PdfColor.fromHex('384c41')),
              pw.Expanded(
                child: pw.Text(
                  ' ${skills[i].length > 50 ? skills[i].substring(0, 50) : skills[i]}',
                  style: pw.TextStyle(fontSize: 7, font: regularFont),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  // Optional: Work entry builder (commented out in template but available if needed)
  pw.Widget _buildModernWorkEntry(
    Experience exp,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
  ) {
    return pw.Column(
      children: [
        pw.SizedBox(height: 12),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              exp.jobTitle.isNotEmpty
                  ? '${exp.jobTitle.length > 30 ? exp.jobTitle.substring(0, 30) : exp.jobTitle},'
                  : '',
              style: pw.TextStyle(
                color: PdfColors.black,
                fontSize: 8,
                font: boldFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
              style: pw.TextStyle(
                color: PdfColors.black,
                fontSize: 8,
                font: regularFont,
              ),
            ),
          ],
        ),
        if (exp.company.isNotEmpty)
          pw.Row(
            children: [
              pw.Text(
                exp.company.length > 50
                    ? exp.company.substring(0, 50)
                    : exp.company,
                style: pw.TextStyle(
                  color: PdfColors.black,
                  fontStyle: pw.FontStyle.italic,
                  fontSize: 8,
                  font: italicFont,
                ),
              ),
            ],
          ),
        pw.SizedBox(height: 1),
        if (exp.website?.isNotEmpty ?? false)
          pw.Row(
            children: [
              pw.Text(
                exp.website!.length > 50
                    ? exp.website!.substring(0, 50)
                    : exp.website!,
                style: pw.TextStyle(
                  color: PdfColors.black,
                  fontSize: 8,
                  font: regularFont,
                ),
              ),
            ],
          ),
        if (exp.description.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          ..._buildPdfDescriptionWidgets(
            text: exp.description,
            isBulletFormat: exp.isBulletFormat,
            textStyle: pw.TextStyle(
              color: PdfColors.black,
              fontSize: 8,
              font: regularFont,
            ),
            bulletColor: PdfColor.fromHex('#2E7D32'), // Modern accent color
            maxLineLength: 200,
          ),
        ],
      ],
    );
  }

  // Helper method for building skills columns in Modern Design
  static List<pw.Widget> _buildSkillstColumnModernPdf(
    List<String> skills,
    int start,
    int end,
    double fontSize,
    PdfColor color,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: skillWidgets.isEmpty ? 0 : 4),
          child: pw.Row(
            children: [
              pw.Container(
                width: 3,
                height: 3,
                decoration: pw.BoxDecoration(
                  color: color,
                  shape: pw.BoxShape.circle,
                ),
              ),
              pw.Text(' ${skills[i]}', style: pw.TextStyle(fontSize: fontSize)),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  // ========== EXECUTIVE DESIGN ==========
  // ========== EXECUTIVE DESIGN ==========
  static Future<void> _buildExecutiveDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final headerColor = PdfColor.fromHex('#495963');
    final sectionHeaderColor = PdfColor.fromInt(0xffeeeef6);
    final textColor = PdfColor.fromHex('#384c41');
    final whiteColor = PdfColors.white;
    final blackColor = PdfColors.black;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // ================= HEADER (EXACTLY LIKE EXECUTIVETEMPLATE) =================
            pw.Container(
              width: double.infinity,
              color: headerColor,
              child: pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        // Profile Image
                        pw.Column(
                          mainAxisAlignment: pw.MainAxisAlignment.center,
                          crossAxisAlignment: pw.CrossAxisAlignment.center,
                          children: [
                            pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.center,
                              crossAxisAlignment: pw.CrossAxisAlignment.center,
                              children: [
                                pw.Container(
                                  width: 60,
                                  height: 60,
                                  decoration: const pw.BoxDecoration(
                                    color: PdfColors.white,
                                    shape: pw.BoxShape.circle,
                                  ),
                                  child: imageBytes != null
                                      ? pw.ClipOval(
                                          child: pw.Image(
                                            pw.MemoryImage(imageBytes),
                                            fit: pw.BoxFit.cover,
                                            width: 60,
                                            height: 60,
                                          ),
                                        )
                                      : pw.ClipOval(),
                                ),
                              ],
                            ),
                          ],
                        ),
                        pw.SizedBox(width: 20),

                        // Personal Info
                        pw.Column(
                          mainAxisAlignment: pw.MainAxisAlignment.center,
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            // Name and Title
                            pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  personalInfo.fullName.isNotEmpty
                                      ? (personalInfo.fullName.length > 30
                                                ? personalInfo.fullName
                                                      .substring(0, 30)
                                                : personalInfo.fullName)
                                            .toUpperCase()
                                      : '',
                                  style: pw.TextStyle(
                                    color: whiteColor,
                                    fontSize: 22,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                                pw.SizedBox(height: 2),
                                pw.Text(
                                  personalInfo.info.isNotEmpty
                                      ? (personalInfo.info.length > 60
                                            ? personalInfo.info.substring(0, 60)
                                            : personalInfo.info)
                                      : '',
                                  style: pw.TextStyle(
                                    color: whiteColor,
                                    fontSize: 8,
                                    font: regularFont,
                                  ),
                                ),
                              ],
                            ),

                            pw.SizedBox(height: 6),

                            // Phone and Email
                            if (personalInfo.phone.isNotEmpty ||
                                personalInfo.email.isNotEmpty)
                              pw.Row(
                                children: [
                                  if (personalInfo.phone.isNotEmpty) ...[
                                    _buildExecutivePdfDot(3, whiteColor),
                                    pw.SizedBox(width: 4),
                                    pw.Text(
                                      ' ${personalInfo.phone.length > 15 ? personalInfo.phone.substring(0, 15) : personalInfo.phone}',
                                      style: pw.TextStyle(
                                        color: whiteColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                  if (personalInfo.phone.isNotEmpty &&
                                      personalInfo.email.isNotEmpty)
                                    pw.SizedBox(width: 8),
                                  if (personalInfo.email.isNotEmpty) ...[
                                    _buildExecutivePdfDot(3, whiteColor),
                                    pw.SizedBox(width: 4),
                                    pw.Text(
                                      ' ${personalInfo.email.length > 254 ? personalInfo.email.substring(0, 254) : personalInfo.email}',
                                      style: pw.TextStyle(
                                        color: whiteColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ],
                              ),

                            pw.SizedBox(height: 6),

                            // LinkedIn and Location
                            if (personalInfo.linkedIn.isNotEmpty ||
                                personalInfo.location.isNotEmpty)
                              pw.Row(
                                children: [
                                  if (personalInfo.linkedIn.isNotEmpty) ...[
                                    _buildExecutivePdfDot(3, whiteColor),
                                    pw.SizedBox(width: 4),
                                    pw.Text(
                                      ' ${personalInfo.linkedIn.length > 50 ? personalInfo.linkedIn.substring(0, 50) : personalInfo.linkedIn}',
                                      style: pw.TextStyle(
                                        color: whiteColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                  if (personalInfo.linkedIn.isNotEmpty &&
                                      personalInfo.location.isNotEmpty)
                                    pw.SizedBox(width: 8),
                                  if (personalInfo.location.isNotEmpty) ...[
                                    _buildExecutivePdfDot(3, whiteColor),
                                    pw.SizedBox(width: 4),
                                    pw.Text(
                                      ' ${personalInfo.location.length > 30 ? personalInfo.location.substring(0, 30) : personalInfo.location}',
                                      style: pw.TextStyle(
                                        color: whiteColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ],
                              ),

                            // Website
                            if (personalInfo.website.isNotEmpty)
                              pw.Padding(
                                padding: const pw.EdgeInsets.only(top: 6),
                                child: pw.Row(
                                  children: [
                                    _buildExecutivePdfDot(3, whiteColor),
                                    pw.SizedBox(width: 4),
                                    pw.Text(
                                      ' ${personalInfo.website.length > 50 ? personalInfo.website.substring(0, 50) : personalInfo.website}',
                                      style: pw.TextStyle(
                                        color: whiteColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            pw.SizedBox(height: 20),

            // ================= MAIN CONTENT - TWO COLUMN LAYOUT =================
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                // Left Column
                pw.Expanded(
                  flex: 1,
                  child: pw.Column(
                    children: [
                      // OBJECTIVE SECTION
                      if (personalInfo.professionalSummary.isNotEmpty) ...[
                        _buildExecutiveSectionHeader(
                          'OBJECTIVE',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        pw.SizedBox(height: 12),
                        pw.Text(
                          personalInfo.professionalSummary.isNotEmpty
                              ? (personalInfo.professionalSummary.length > 500
                                    ? personalInfo.professionalSummary
                                          .substring(0, 500)
                                    : personalInfo.professionalSummary)
                              : "",
                          style: pw.TextStyle(
                            color: blackColor,
                            fontSize: 8,
                            font: regularFont,
                          ),
                        ),
                        pw.SizedBox(height: 20),
                      ],

                      // WORK SECTION (commented out in template but kept for reference)
                      // if (experiences.any((e) => e.jobTitle.isNotEmpty || e.company.isNotEmpty || e.startDate.isNotEmpty)) ...[
                      //   _buildExecutiveSectionHeader('WORK', sectionHeaderColor, textColor, boldFont),
                      //   ...experiences.where((exp) => exp.jobTitle.isNotEmpty || exp.company.isNotEmpty || exp.startDate.isNotEmpty).map((exp) {
                      //     return pw.Column(
                      //       children: [
                      //         pw.SizedBox(height: 12),
                      //         pw.Row(
                      //           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      //           crossAxisAlignment: pw.CrossAxisAlignment.start,
                      //           children: [
                      //             pw.Text(
                      //               exp.jobTitle.isNotEmpty
                      //                   ? '${exp.jobTitle.length > 30 ? exp.jobTitle.substring(0, 30) : exp.jobTitle},'
                      //                   : '',
                      //               style: pw.TextStyle(
                      //                 color: blackColor,
                      //                 fontSize: 8,
                      //                 font: boldFont,
                      //                 fontWeight: pw.FontWeight.bold,
                      //               ),
                      //             ),
                      //             pw.Expanded(
                      //               child: pw.Text(
                      //                 '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                      //                 textAlign: pw.TextAlign.right,
                      //                 style: pw.TextStyle(
                      //                   color: blackColor,
                      //                   fontSize: 8,
                      //                   font: regularFont,
                      //                 ),
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //         if (exp.company.isNotEmpty)
                      //           pw.Row(
                      //             children: [
                      //               pw.Text(
                      //                 exp.company.length > 50
                      //                     ? exp.company.substring(0, 50)
                      //                     : exp.company,
                      //                 style: pw.TextStyle(
                      //                   color: blackColor,
                      //                   fontStyle: pw.FontStyle.italic,
                      //                   fontSize: 8,
                      //                   font: italicFont,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         pw.SizedBox(height: 1),
                      //         if (exp.website?.isNotEmpty ?? false)
                      //           pw.Row(
                      //             children: [
                      //               pw.Text(
                      //                 exp.website!.length > 50
                      //                     ? exp.website!.substring(0, 50)
                      //                     : exp.website!,
                      //                 style: pw.TextStyle(
                      //                   color: blackColor,
                      //                   fontSize: 8,
                      //                   font: regularFont,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //       ],
                      //     );
                      //   }).toList(),
                      //   pw.SizedBox(height: 20),
                      // ],

                      // EDUCATION SECTION
                      if (education.any(
                        (edu) =>
                            edu.degree.isNotEmpty ||
                            edu.school.isNotEmpty ||
                            edu.graduationDate.isNotEmpty,
                      )) ...[
                        _buildExecutiveSectionHeader(
                          'EDUCATION',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        ...education
                            .where(
                              (edu) =>
                                  edu.degree.isNotEmpty ||
                                  edu.school.isNotEmpty ||
                                  edu.graduationDate.isNotEmpty,
                            )
                            .map((edu) {
                              return pw.Column(
                                children: [
                                  pw.SizedBox(height: 12),
                                  pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          edu.degree.isNotEmpty
                                              ? '${edu.degree.length > 50 ? edu.degree.substring(0, 50) : edu.degree},'
                                              : '',
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: boldFont,
                                            fontWeight: pw.FontWeight.bold,
                                          ),
                                          softWrap: true,
                                          maxLines: 2,
                                        ),
                                      ),
                                      pw.Text(
                                        edu.graduationDate,
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // School
                                  if (edu.school.isNotEmpty)
                                    pw.Row(
                                      children: [
                                        pw.Expanded(
                                          child: pw.Text(
                                            edu.school.length > 50
                                                ? edu.school.substring(0, 50)
                                                : edu.school,
                                            style: pw.TextStyle(
                                              color: blackColor,
                                              fontStyle: pw.FontStyle.italic,
                                              fontSize: 8,
                                              font: italicFont,
                                            ),
                                            softWrap: true,
                                            maxLines: 2,
                                          ),
                                        ),
                                      ],
                                    ),

                                  // Location
                                  if (edu.location.isNotEmpty)
                                    pw.Row(
                                      children: [
                                        pw.Expanded(
                                          child: pw.Text(
                                            edu.location.length > 50
                                                ? edu.location.substring(0, 50)
                                                : edu.location,
                                            style: pw.TextStyle(
                                              color: blackColor,
                                              fontSize: 8,
                                              font: regularFont,
                                            ),
                                            softWrap: true,
                                            maxLines: 2,
                                          ),
                                        ),
                                      ],
                                    ),

                                  // Field of Study
                                  if (edu.fieldOfStudy.isNotEmpty)
                                    pw.Row(
                                      children: [
                                        pw.Expanded(
                                          child: pw.Text(
                                            edu.fieldOfStudy.length > 50
                                                ? edu.fieldOfStudy.substring(
                                                    0,
                                                    50,
                                                  )
                                                : edu.fieldOfStudy,
                                            style: pw.TextStyle(
                                              color: blackColor,
                                              fontSize: 8,
                                              font: regularFont,
                                            ),
                                            softWrap: true,
                                            maxLines: 2,
                                          ),
                                        ),
                                      ],
                                    ),

                                  // GPA
                                  if (edu.gpa.isNotEmpty)
                                    pw.Padding(
                                      padding: const pw.EdgeInsets.only(top: 0),
                                      child: pw.Row(
                                        children: [
                                          pw.Expanded(
                                            child: pw.Text(
                                              'GPA: ${edu.gpa.length > 50 ? edu.gpa.substring(0, 50) : edu.gpa}',
                                              style: pw.TextStyle(
                                                color: blackColor,
                                                fontSize: 8,
                                                font: regularFont,
                                              ),
                                              softWrap: true,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  // Description
                                  if (edu.description.isNotEmpty)
                                    pw.Padding(
                                      padding: const pw.EdgeInsets.only(top: 3),
                                      child: pw.Row(
                                        children: [
                                          pw.Expanded(
                                            child: pw.Column(
                                              crossAxisAlignment:
                                                  pw.CrossAxisAlignment.start,
                                              children:
                                                  _buildPdfDescriptionWidgets(
                                                text: edu.description,
                                                isBulletFormat:
                                                    edu.isBulletFormat,
                                                textStyle: pw.TextStyle(
                                                  color: blackColor,
                                                  fontSize: 8,
                                                  font: regularFont,
                                                ),
                                                bulletColor: headerColor,
                                                maxLineLength: 300,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  pw.SizedBox(height: 8),
                                ],
                              );
                            }),
                        pw.SizedBox(height: 20),
                      ],

                      // EXPERIENCES SECTION (detailed)
                      if (experiences.isNotEmpty) ...[
                        _buildExecutiveSectionHeader(
                          'EXPERIENCES',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        ...experiences.map((exp) {
                          return pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                children: [
                                  pw.Expanded(
                                    child: pw.Text(
                                      exp.jobTitle.isNotEmpty
                                          ? (exp.jobTitle.length > 50
                                                ? exp.jobTitle.substring(0, 50)
                                                : exp.jobTitle)
                                          : '',
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // Company and Website
                              if (exp.company.isNotEmpty ||
                                  (exp.website?.isNotEmpty ?? false))
                                pw.Row(
                                  children: [
                                    pw.Expanded(
                                      child: pw.Text(
                                        '${exp.company}${exp.website?.isNotEmpty ?? false ? ' ${exp.website}' : ''}',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontStyle: pw.FontStyle.italic,
                                          fontSize: 8,
                                          font: italicFont,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                              pw.SizedBox(height: 1),

                              // Dates
                              pw.Row(
                                children: [
                                  pw.Text(
                                    '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 8,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),

                              pw.SizedBox(height: 4),

                              // Description Points
                              if (exp.description.isNotEmpty)
                                ..._buildPdfDescriptionWidgets(
                                  text: exp.description,
                                  isBulletFormat: exp.isBulletFormat,
                                  textStyle: pw.TextStyle(
                                    color: blackColor,
                                    fontSize: 8,
                                    font: regularFont,
                                  ),
                                  bulletColor: headerColor,
                                  maxLineLength: 200,
                                ),
                              pw.SizedBox(height: 8),
                            ],
                          );
                        }),
                      ],
                    ],
                  ),
                ),

                pw.SizedBox(width: 20),

                // Right Column
                pw.Expanded(
                  flex: 1,
                  child: pw.Column(
                    children: [
                      // SKILLS SECTION
                      if (skills.any((skill) => skill.isNotEmpty)) ...[
                        _buildExecutiveSectionHeader(
                          'SKILLS',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        pw.SizedBox(height: 12),
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: _buildExecutiveSkillsGrid(
                            skills,
                            regularFont,
                          ),
                        ),
                        pw.SizedBox(height: 20),
                      ],

                      // CERTIFICATION SECTION
                      if (certifications.any(
                        (cert) =>
                            cert.name.isNotEmpty ||
                            cert.organization.isNotEmpty ||
                            cert.issueDate.isNotEmpty,
                      )) ...[
                        _buildExecutiveSectionHeader(
                          'CERTIFICATION',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        ...certifications
                            .where(
                              (cert) =>
                                  cert.name.isNotEmpty ||
                                  cert.organization.isNotEmpty ||
                                  cert.issueDate.isNotEmpty,
                            )
                            .map((cert) {
                              String certLink = cert.link ?? '';
                              return pw.Column(
                                children: [
                                  pw.SizedBox(height: 12),
                                  pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: [
                                      pw.Expanded(
                                        child: pw.Wrap(
                                          spacing: 4,
                                          runSpacing: 2,
                                          children: [
                                            if (cert.name.isNotEmpty)
                                              pw.Text(
                                                '${cert.name.length > 30 ? cert.name.substring(0, 30) : cert.name},',
                                                style: pw.TextStyle(
                                                  color: blackColor,
                                                  fontSize: 8,
                                                  font: boldFont,
                                                  fontWeight:
                                                      pw.FontWeight.bold,
                                                ),
                                              ),
                                            if (cert.organization.isNotEmpty)
                                              pw.Text(
                                                cert.organization.length > 30
                                                    ? cert.organization
                                                          .substring(0, 30)
                                                    : cert.organization,
                                                style: pw.TextStyle(
                                                  color: blackColor,
                                                  fontStyle:
                                                      pw.FontStyle.italic,
                                                  fontSize: 8,
                                                  font: italicFont,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      pw.SizedBox(width: 8),
                                      pw.Container(
                                        width: 90,
                                        child: pw.Text(
                                          '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? '-${cert.expiryDate}' : ''}',
                                          textAlign: pw.TextAlign.right,
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  pw.SizedBox(height: 3),

                                  // Credential ID
                                  if ((cert.credentialId ?? '').isNotEmpty)
                                    pw.Row(
                                      children: [
                                        pw.Text(
                                          'Credential ID: ${cert.credentialId}',
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ],
                                    ),

                                  // Link
                                  if (certLink.isNotEmpty)
                                    pw.Row(
                                      children: [
                                        pw.Expanded(
                                          child: pw.Text(
                                            certLink.length > 50
                                                ? certLink.substring(0, 50)
                                                : certLink,
                                            style: pw.TextStyle(
                                              color: blackColor,
                                              fontSize: 8,
                                              font: regularFont,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  pw.SizedBox(height: 8),
                                ],
                              );
                            }),
                        pw.SizedBox(height: 20),
                      ],

                      // HOBBIES SECTION
                      if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                        _buildExecutiveSectionHeader(
                          'HOBBIES',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        pw.SizedBox(height: 12),
                        pw.Row(
                          children: [
                            pw.Expanded(
                              child: pw.Text(
                                hobbies.join(', '),
                                textAlign: pw.TextAlign.left,
                                style: pw.TextStyle(
                                  color: blackColor,
                                  fontSize: 8,
                                  font: regularFont,
                                ),
                              ),
                            ),
                          ],
                        ),
                        pw.SizedBox(height: 20),
                      ],

                      // VOLUNTEER EXPERIENCE SECTION
                      // This section is kept for reference but can be populated with volunteer data if available

                      // PROJECTS SECTION
                      if (projects.any(
                        (project) =>
                            project.name.isNotEmpty ||
                            project.description.isNotEmpty,
                      )) ...[
                        _buildExecutiveSectionHeader(
                          'PROJECTS',
                          sectionHeaderColor,
                          textColor,
                          boldFont,
                        ),
                        ...projects
                            .where(
                              (project) =>
                                  project.name.isNotEmpty ||
                                  project.description.isNotEmpty ||
                                  (project.technologies.isNotEmpty),
                            )
                            .map((project) {
                              final techs = (project.technologies ?? []).join(
                                ', ',
                              );
                              final link = project.link ?? '';
                              return pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.SizedBox(height: 12),
                                  pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          project.name.length > 50
                                              ? project.name.substring(0, 50)
                                              : project.name,
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: boldFont,
                                            fontWeight: pw.FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  pw.SizedBox(height: 3),

                                  // Technologies and dates
                                  if (techs.isNotEmpty ||
                                      (project.startDate ?? '').isNotEmpty ||
                                      (project.endDate ?? '').isNotEmpty)
                                    pw.Row(
                                      children: [
                                        pw.Expanded(
                                          child: techs.isNotEmpty
                                              ? pw.Text(
                                                  techs.length > 100
                                                      ? techs.substring(0, 100)
                                                      : techs,
                                                  style: pw.TextStyle(
                                                    color: blackColor,
                                                    fontStyle:
                                                        pw.FontStyle.italic,
                                                    fontSize: 8,
                                                    font: italicFont,
                                                  ),
                                                )
                                              : pw.Container(),
                                        ),
                                        if ((project.startDate ?? '')
                                                .isNotEmpty ||
                                            (project.endDate ?? '').isNotEmpty)
                                          pw.Text(
                                            '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
                                            style: pw.TextStyle(
                                              color: blackColor,
                                              fontSize: 8,
                                              font: regularFont,
                                            ),
                                          ),
                                      ],
                                    ),

                                  // Link
                                  if (link.isNotEmpty)
                                    pw.Padding(
                                      padding: const pw.EdgeInsets.only(top: 4),
                                      child: pw.Row(
                                        children: [
                                          pw.Expanded(
                                            child: pw.Text(
                                              link.length > 50
                                                  ? link.substring(0, 50)
                                                  : link,
                                              style: pw.TextStyle(
                                                fontSize: 8,
                                                font: regularFont,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  pw.SizedBox(height: 3),

                                  // Description
                                  if ((project.description ?? '').isNotEmpty)
                                    pw.Column(
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: _buildPdfDescriptionWidgets(
                                        text: project.description,
                                        isBulletFormat: project.isBulletFormat,
                                        textStyle: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                        bulletColor: headerColor,
                                        maxLineLength: 500,
                                      ),
                                    ),
                                  pw.SizedBox(height: 8),
                                ],
                              );
                            }),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildExecutivePdfDot(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  static pw.Widget _buildExecutiveSectionHeader(
    String title,
    PdfColor bgColor,
    PdfColor textColor,
    pw.Font? boldFont,
  ) {
    return pw.Container(
      height: 20,
      width: double.infinity,
      color: bgColor,
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.center,
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(
              color: textColor,
              fontSize: 10,
              font: boldFont,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static List<pw.Widget> _buildExecutiveSkillsGrid(
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();

    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length
          ? startIndex + itemsPerColumn
          : skills.length;

      if (startIndex < skills.length) {
        columns.add(
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _buildExecutiveSkillsColumn(
                startIndex,
                endIndex,
                skills,
                regularFont,
              ),
            ),
          ),
        );
      } else {
        columns.add(pw.Expanded(child: pw.Container()));
      }
    }

    return columns;
  }

  static List<pw.Widget> _buildExecutiveSkillsColumn(
    int start,
    int end,
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: i == start ? 0 : 4),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              _buildExecutivePdfDot(3, PdfColor.fromHex('384c41')),
              pw.SizedBox(width: 6),
              pw.Expanded(
                child: pw.Text(
                  skills[i].length > 50
                      ? skills[i].substring(0, 50)
                      : skills[i],
                  textAlign: pw.TextAlign.left,
                  style: pw.TextStyle(fontSize: 8, font: regularFont),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  // Reusable Card5-style PDF header
  // ========== CREATIVE PDF HEADER ==========
  static pw.Widget _buildCreativePdfHeader(
    Uint8List? imageBytes,
    PersonalInfo personalInfo,
  ) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(vertical: 20),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          // Text Content
          pw.Expanded(
            flex: 1,
            child: pw.Container(
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Name
                  pw.Text(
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
                    style: pw.TextStyle(
                      color: PdfColor.fromHex('#384c41'),
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),

                  // Info
                  pw.Text(
                    personalInfo.info.substring(
                      0,
                      personalInfo.info.length > 60
                          ? 60
                          : personalInfo.info.length,
                    ),
                    style: pw.TextStyle(
                      color: PdfColor.fromHex('#384c41'),
                      fontSize: 8,
                      fontWeight: pw.FontWeight.normal,
                      fontStyle: pw.FontStyle.italic,
                    ),
                  ),

                  // Contact Info
                  if (personalInfo.phone.isNotEmpty ||
                      personalInfo.email.isNotEmpty ||
                      personalInfo.website.isNotEmpty ||
                      personalInfo.linkedIn.isNotEmpty ||
                      personalInfo.location.isNotEmpty)
                    pw.SizedBox(height: 6),

                  if (personalInfo.phone.isNotEmpty ||
                      personalInfo.email.isNotEmpty) ...[
                    pw.Row(
                      children: [
                        if (personalInfo.phone.isNotEmpty) ...[
                          _buildContactDotPdf(3, PdfColor.fromHex('#384c41')),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.phone}',
                            style: pw.TextStyle(
                              color: PdfColor.fromHex('#384c41'),
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                        if (personalInfo.phone.isNotEmpty &&
                            personalInfo.email.isNotEmpty)
                          pw.SizedBox(width: 10),
                        if (personalInfo.email.isNotEmpty) ...[
                          _buildContactDotPdf(3, PdfColor.fromHex('#384c41')),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.email}',
                            style: pw.TextStyle(
                              color: PdfColor.fromHex('#384c41'),
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],

                  if (personalInfo.linkedIn.isNotEmpty ||
                      personalInfo.location.isNotEmpty) ...[
                    pw.SizedBox(height: 6),
                    pw.Row(
                      children: [
                        if (personalInfo.linkedIn.isNotEmpty) ...[
                          _buildContactDotPdf(3, PdfColor.fromHex('#384c41')),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.linkedIn}',
                            style: pw.TextStyle(
                              color: PdfColor.fromHex('#384c41'),
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                        if (personalInfo.linkedIn.isNotEmpty &&
                            personalInfo.location.isNotEmpty)
                          pw.SizedBox(width: 10),
                        if (personalInfo.location.isNotEmpty) ...[
                          _buildContactDotPdf(3, PdfColor.fromHex('#384c41')),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.location}',
                            style: pw.TextStyle(
                              color: PdfColor.fromHex('#384c41'),
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],

                  if (personalInfo.website.isNotEmpty) ...[
                    pw.SizedBox(height: 6),
                    pw.Row(
                      children: [
                        _buildContactDotPdf(3, PdfColor.fromHex('#384c41')),
                        pw.SizedBox(width: 4),
                        pw.Expanded(
                          child: pw.Text(
                            ' ${personalInfo.website.substring(0, personalInfo.website.length > 50 ? 50 : personalInfo.website.length)}',
                            style: pw.TextStyle(
                              color: PdfColor.fromHex('#384c41'),
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Profile Image
          pw.Container(
            child: pw.Row(
              children: [
                pw.Container(
                  width: 80,
                  height: 80,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.grey300,
                    shape: pw.BoxShape.circle,
                  ),
                  child: imageBytes != null
                      ? pw.Image(
                          pw.MemoryImage(imageBytes),
                          fit: pw.BoxFit.cover,
                          width: 80,
                          height: 80,
                        )
                      : pw.Container(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========== CARD5 PDF HEADER ==========
  static pw.Widget _buildCard5PdfHeader(
    Uint8List? imageBytes,
    PersonalInfo personalInfo,
    PdfColor primaryColor,
  ) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(vertical: 20),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          // Profile Image
          pw.Container(
            width: 60,
            height: 60,
            decoration: pw.BoxDecoration(
              color: primaryColor,
              shape: pw.BoxShape.circle,
            ),
            child: imageBytes != null
                ? pw.ClipOval(
                    child: pw.Image(
                      pw.MemoryImage(imageBytes),
                      fit: pw.BoxFit.cover,
                    ),
                  )
                : pw.Container(),
          ),

          // Text Content
          pw.Expanded(
            flex: 2,
            child: pw.Container(
              padding: const pw.EdgeInsets.only(left: 20),
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Name
                  pw.Text(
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
                    style: pw.TextStyle(
                      color: primaryColor,
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),

                  // Info
                  pw.Text(
                    personalInfo.info.substring(
                      0,
                      personalInfo.info.length > 60
                          ? 60
                          : personalInfo.info.length,
                    ),
                    style: pw.TextStyle(
                      color: primaryColor,
                      fontSize: 8,
                      fontWeight: pw.FontWeight.normal,
                      fontStyle: pw.FontStyle.italic,
                    ),
                  ),

                  // Contact Info
                  if (personalInfo.phone.isNotEmpty ||
                      personalInfo.email.isNotEmpty ||
                      personalInfo.website.isNotEmpty ||
                      personalInfo.linkedIn.isNotEmpty ||
                      personalInfo.location.isNotEmpty)
                    pw.SizedBox(height: 6),

                  if (personalInfo.phone.isNotEmpty ||
                      personalInfo.email.isNotEmpty) ...[
                    pw.Row(
                      children: [
                        if (personalInfo.phone.isNotEmpty) ...[
                          _buildContactDotPdf(3, primaryColor),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.phone}',
                            style: pw.TextStyle(
                              color: primaryColor,
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                        if (personalInfo.phone.isNotEmpty &&
                            personalInfo.email.isNotEmpty)
                          pw.SizedBox(width: 10),
                        if (personalInfo.email.isNotEmpty) ...[
                          _buildContactDotPdf(3, primaryColor),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.email}',
                            style: pw.TextStyle(
                              color: primaryColor,
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],

                  if (personalInfo.linkedIn.isNotEmpty ||
                      personalInfo.location.isNotEmpty) ...[
                    pw.SizedBox(height: 6),
                    pw.Row(
                      children: [
                        if (personalInfo.linkedIn.isNotEmpty) ...[
                          _buildContactDotPdf(3, primaryColor),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.linkedIn}',
                            style: pw.TextStyle(
                              color: primaryColor,
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                        if (personalInfo.linkedIn.isNotEmpty &&
                            personalInfo.location.isNotEmpty)
                          pw.SizedBox(width: 10),
                        if (personalInfo.location.isNotEmpty) ...[
                          _buildContactDotPdf(3, primaryColor),
                          pw.SizedBox(width: 4),
                          pw.Text(
                            ' ${personalInfo.location}',
                            style: pw.TextStyle(
                              color: primaryColor,
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],

                  if (personalInfo.website.isNotEmpty) ...[
                    pw.SizedBox(height: 6),
                    pw.Row(
                      children: [
                        _buildContactDotPdf(3, primaryColor),
                        pw.SizedBox(width: 4),
                        pw.Expanded(
                          child: pw.Text(
                            ' ${personalInfo.website.substring(0, personalInfo.website.length > 50 ? 50 : personalInfo.website.length)}',
                            style: pw.TextStyle(
                              color: primaryColor,
                              fontSize: 8,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Contact dot for PDF
  static pw.Container _buildContactDotPdf(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  // Build experience entries (reusable)
  static List<pw.Widget> _buildExperiencePdfEntries(
    List<Experience> experiences,
  ) {
    return experiences.map((exp) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(height: 6),

          if (exp.location.isNotEmpty)
            pw.Text('${exp.location},', style: const pw.TextStyle(fontSize: 8)),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  exp.jobTitle.isNotEmpty ? exp.jobTitle : '',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (exp.startDate.isNotEmpty)
                pw.Text(
                  '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                  style: const pw.TextStyle(fontSize: 8),
                ),
            ],
          ),

          if (exp.company.isNotEmpty)
            pw.Text(
              exp.company,
              style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic),
            ),

          if (exp.description.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            ...exp.description
                .split('\n')
                .where((line) => line.trim().isNotEmpty)
                .map(
                  (line) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('- ', style: const pw.TextStyle(fontSize: 8)),
                      pw.Expanded(
                        child: pw.Text(
                          line,
                          style: const pw.TextStyle(fontSize: 8),
                        ),
                      ),
                    ],
                  ),
                ),
          ],

          pw.SizedBox(height: 8),
        ],
      );
    }).toList();
  }

  // Build education entries (reusable)
  static List<pw.Widget> _buildEducationPdfEntries(List<Education> education) {
    return education.map((edu) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(height: 6),

          // Degree + Date row
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  edu.degree.isNotEmpty ? edu.degree : '',
                  style: const pw.TextStyle(fontSize: 8),
                ),
              ),
              if (edu.graduationDate.isNotEmpty)
                pw.Text(
                  '${edu.graduationDate}${edu.gpa.isNotEmpty ? '-${edu.gpa}' : ''}',
                  style: const pw.TextStyle(fontSize: 8),
                ),
            ],
          ),

          // School (bold)
          if (edu.school.isNotEmpty)
            pw.Text(
              edu.school,
              style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold),
            ),

          // Field of Study / GPA (italic)
          if (edu.fieldOfStudy.isNotEmpty)
            pw.Text(
              edu.fieldOfStudy,
              style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic),
            ),

          if (edu.description.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            ...edu.description
                .split('\n')
                .where((line) => line.trim().isNotEmpty)
                .map(
                  (line) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('- ', style: const pw.TextStyle(fontSize: 8)),
                      pw.Expanded(
                        child: pw.Text(
                          line,
                          style: const pw.TextStyle(fontSize: 8),
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ],
      );
    }).toList();
  }

  // Build skills section matching Card5 preview (3 columns, small dots)
  static pw.Widget _buildSkillsPdfContent(List<String> skills) {
    final dotColor = PdfColor.fromHex('#384c41');
    if (skills.isEmpty) return pw.Container();

    // split into 3 columns
    final int perCol = (skills.length / 3).ceil();
    final List<List<String>> cols = [[], [], []];
    for (var i = 0; i < skills.length; i++) {
      cols[(i / perCol).floor().clamp(0, 2)].add(skills[i]);
    }

    pw.Column makeColumn(List<String> items) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: items
            .map(
              (it) => pw.Padding(
                padding: const pw.EdgeInsets.only(top: 2),
                child: pw.Row(
                  children: [
                    pw.Container(
                      width: 3,
                      height: 3,
                      decoration: pw.BoxDecoration(
                        color: dotColor,
                        shape: pw.BoxShape.circle,
                      ),
                    ),
                    pw.SizedBox(width: 4),
                    pw.Text(it, style: const pw.TextStyle(fontSize: 7)),
                  ],
                ),
              ),
            )
            .toList(),
      );
    }

    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(child: makeColumn(cols[0])),
        pw.SizedBox(width: 8),
        pw.Expanded(child: makeColumn(cols[1])),
        pw.SizedBox(width: 8),
        pw.Expanded(child: makeColumn(cols[2])),
      ],
    );
  }

  // ========== SIMPLE DESIGN ==========
  // ========== SIMPLE DESIGN ==========
  static Future<void> _buildSimpleDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final headerColor = PdfColor.fromHex('#A52C4A');
    final textColor = PdfColor.fromHex('#A52C4A');
    final whiteColor = PdfColors.white;
    final blackColor = PdfColors.black;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(12),
        build: (pw.Context context) {
          return [
            // ================= HEADER (EXACTLY LIKE SIMPLETEMPLATE) =================
            pw.Container(
              width: double.infinity,
              color: headerColor,
              child: pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    // Profile Image
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.Container(
                          width: 50,
                          height: 50,
                          decoration: const pw.BoxDecoration(
                            color: PdfColors.white,
                            shape: pw.BoxShape.circle,
                          ),
                          child: imageBytes != null
                              ? pw.ClipOval(
                                  child: pw.Image(
                                    pw.MemoryImage(imageBytes),
                                    fit: pw.BoxFit.cover,
                                    width: 50,
                                    height: 50,
                                  ),
                                )
                              : pw.ClipOval(),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),

                    // Name
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.Text(
                          personalInfo.fullName.isNotEmpty
                              ? (personalInfo.fullName.length > 30
                                        ? personalInfo.fullName.substring(0, 30)
                                        : personalInfo.fullName)
                                    .toUpperCase()
                              : '',
                          style: pw.TextStyle(
                            color: whiteColor,
                            fontSize: 20,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 2),

                    // Title/Info
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      children: [
                        pw.Text(
                          personalInfo.info.isNotEmpty
                              ? (personalInfo.info.length > 60
                                    ? personalInfo.info.substring(0, 60)
                                    : personalInfo.info)
                              : '',
                          style: pw.TextStyle(
                            color: whiteColor,
                            fontSize: 10,
                            font: italicFont,
                            fontStyle: pw.FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),

                    // First row - Phone and LinkedIn
                    if (personalInfo.phone.isNotEmpty ||
                        personalInfo.linkedIn.isNotEmpty)
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.center,
                        children: [
                          if (personalInfo.phone.isNotEmpty) ...[
                            _buildSimplePdfDot(3, whiteColor),
                            pw.SizedBox(width: 4),
                            pw.Text(
                              ' ${personalInfo.phone.length > 15 ? personalInfo.phone.substring(0, 15) : personalInfo.phone}',
                              style: pw.TextStyle(
                                color: whiteColor,
                                fontSize: 8,
                                font: regularFont,
                              ),
                            ),
                          ],
                          if (personalInfo.phone.isNotEmpty &&
                              personalInfo.linkedIn.isNotEmpty)
                            pw.SizedBox(width: 10),
                          if (personalInfo.linkedIn.isNotEmpty) ...[
                            _buildSimplePdfDot(3, whiteColor),
                            pw.SizedBox(width: 4),
                            pw.Text(
                              ' ${personalInfo.linkedIn.length > 50 ? personalInfo.linkedIn.substring(0, 50) : personalInfo.linkedIn}',
                              style: pw.TextStyle(
                                color: whiteColor,
                                fontSize: 8,
                                font: regularFont,
                              ),
                            ),
                          ],
                        ],
                      ),

                    // Second row - Email, Location and Website (match preview sequence)
                    if (personalInfo.email.isNotEmpty ||
                        personalInfo.location.isNotEmpty ||
                        personalInfo.website.isNotEmpty)
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.center,
                        children: [
                          if (personalInfo.email.isNotEmpty) ...[
                            _buildSimplePdfDot(3, whiteColor),
                            pw.SizedBox(width: 4),
                            pw.Text(
                              ' ${personalInfo.email.length > 254 ? personalInfo.email.substring(0, 254) : personalInfo.email}',
                              style: pw.TextStyle(
                                color: whiteColor,
                                fontSize: 8,
                                font: regularFont,
                              ),
                            ),
                          ],
                          if (personalInfo.email.isNotEmpty &&
                              personalInfo.location.isNotEmpty)
                            pw.SizedBox(width: 10),
                          if (personalInfo.location.isNotEmpty) ...[
                            _buildSimplePdfDot(3, whiteColor),
                            pw.SizedBox(width: 4),
                            pw.Text(
                              ' ${personalInfo.location.length > 30 ? personalInfo.location.substring(0, 30) : personalInfo.location}',
                              style: pw.TextStyle(
                                color: whiteColor,
                                fontSize: 8,
                                font: regularFont,
                              ),
                            ),
                          ],
                          if ((personalInfo.location.isNotEmpty) &&
                              personalInfo.website.isNotEmpty)
                            pw.SizedBox(width: 10),
                          if (personalInfo.website.isNotEmpty) ...[
                            _buildSimplePdfDot(3, whiteColor),
                            pw.SizedBox(width: 4),
                            pw.Text(
                              ' ${personalInfo.website.length > 50 ? personalInfo.website.substring(0, 50) : personalInfo.website}',
                              style: pw.TextStyle(
                                color: whiteColor,
                                fontSize: 8,
                                font: regularFont,
                              ),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ),

            pw.SizedBox(height: 14),

            // ================= MAIN CONTENT =================
            pw.Container(
              child: pw.Column(
                children: [
                  // OBJECTIVE SECTION
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    pw.Row(
                      children: [
                        pw.Text(
                          'OBJECTIVE',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    pw.SizedBox(height: 12),
                    ..._buildPdfDescriptionWidgets(
                      text: personalInfo.professionalSummary.substring(
                        0,
                        personalInfo.professionalSummary.length > 500
                            ? 500
                            : personalInfo.professionalSummary.length,
                      ),
                      isBulletFormat: personalInfo.isBulletFormat,
                      textStyle: pw.TextStyle(
                        color: blackColor,
                        fontSize: 8,
                        font: regularFont,
                      ),
                      bulletColor: headerColor,
                      maxLineLength: 500,
                    ),
                  ],

                  // EDUCATION SECTION
                  if (education.any(
                    (edu) =>
                        edu.degree.isNotEmpty ||
                        edu.school.isNotEmpty ||
                        edu.graduationDate.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'EDUCATION',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...education
                        .where(
                          (edu) =>
                              edu.degree.isNotEmpty ||
                              edu.school.isNotEmpty ||
                              edu.graduationDate.isNotEmpty,
                        )
                        .map((edu) {
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    edu.degree.isNotEmpty
                                        ? '${edu.degree.length > 50 ? edu.degree.substring(0, 50) : edu.degree},'
                                        : '',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 9,
                                      font: boldFont,
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                                  ),
                                  pw.Text(
                                    edu.graduationDate,
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontSize: 9,
                                      font: regularFont,
                                    ),
                                  ),
                                ],
                              ),

                              // School
                              if (edu.school.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.school.length > 50
                                          ? edu.school.substring(0, 50)
                                          : edu.school,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontStyle: pw.FontStyle.italic,
                                        fontSize: 8,
                                        font: italicFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Location
                              if (edu.location.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.location.length > 50
                                          ? edu.location.substring(0, 50)
                                          : edu.location,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Field of Study
                              if (edu.fieldOfStudy.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      edu.fieldOfStudy.length > 50
                                          ? edu.fieldOfStudy.substring(0, 50)
                                          : edu.fieldOfStudy,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // GPA
                              if (edu.gpa.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      'GPA: ${edu.gpa.length > 50 ? edu.gpa.substring(0, 50) : edu.gpa}',
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Description
                              if (edu.description.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 3),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          edu.description.length > 300
                                              ? edu.description.substring(
                                                  0,
                                                  300,
                                                )
                                              : edu.description,
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontSize: 8,
                                            font: regularFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              pw.SizedBox(height: 8),
                            ],
                          );
                        }),
                  ],

                  // SKILLS SECTION
                  if (skills.any((skill) => skill.isNotEmpty)) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'SKILLS',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    pw.SizedBox(height: 12),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: _buildSimpleSkillsGrid(skills, regularFont),
                    ),
                  ],

                  // CERTIFICATION SECTION
                  if (certifications.any(
                    (cert) =>
                        cert.name.isNotEmpty ||
                        cert.organization.isNotEmpty ||
                        cert.issueDate.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'CERTIFICATION',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...certifications
                        .where(
                          (cert) =>
                              cert.name.isNotEmpty ||
                              cert.organization.isNotEmpty ||
                              cert.issueDate.isNotEmpty,
                        )
                        .map((cert) {
                          String certLink = cert.link ?? '';
                          return pw.Column(
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Row(
                                    children: [
                                      pw.Text(
                                        cert.name.isNotEmpty
                                            ? '${cert.name.length > 30 ? cert.name.substring(0, 30) : cert.name},'
                                            : '',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 9,
                                          font: boldFont,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                      if (cert.organization.isNotEmpty)
                                        pw.Text(
                                          ' ${cert.organization.length > 30 ? cert.organization.substring(0, 30) : cert.organization}',
                                          style: pw.TextStyle(
                                            color: blackColor,
                                            fontStyle: pw.FontStyle.italic,
                                            fontSize: 8,
                                            font: italicFont,
                                          ),
                                        ),
                                    ],
                                  ),
                                  pw.Expanded(
                                    child: pw.Text(
                                      '${cert.issueDate ?? ''}${(cert.expiryDate?.isNotEmpty ?? false) ? '-${cert.expiryDate}' : ''}',
                                      textAlign: pw.TextAlign.right,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              pw.SizedBox(height: 3),

                              // Credential ID
                              if ((cert.credentialId ?? '').isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Text(
                                      'Credential ID: ${cert.credentialId}',
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: regularFont,
                                      ),
                                    ),
                                  ],
                                ),

                              // Link
                              if (certLink.isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Expanded(
                                      child: pw.Text(
                                        certLink.length > 50
                                            ? certLink.substring(0, 50)
                                            : certLink,
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 8,
                                          font: regularFont,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              pw.SizedBox(height: 8),
                            ],
                          );
                        }),
                  ],

                  // HOBBIES SECTION
                  if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'HOBBIES',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    pw.SizedBox(height: 12),
                    pw.Row(
                      children: [
                        pw.Expanded(
                          child: pw.Text(
                            hobbies.join(', '),
                            textAlign: pw.TextAlign.left,
                            style: pw.TextStyle(
                              color: blackColor,
                              fontSize: 8,
                              font: regularFont,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                  // EXPERIENCE SECTION (Detailed)
                  if (experiences.isNotEmpty) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'EXPERIENCE',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...experiences.map((exp) {
                      return pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.SizedBox(height: 12),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                child: pw.Text(
                                  exp.jobTitle.isNotEmpty
                                      ? (exp.jobTitle.length > 50
                                            ? exp.jobTitle.substring(0, 50)
                                            : exp.jobTitle)
                                      : '',
                                  style: pw.TextStyle(
                                    color: blackColor,
                                    fontSize: 8,
                                    font: boldFont,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Company and Website
                          if (exp.company.isNotEmpty ||
                              (exp.website?.isNotEmpty ?? false))
                            pw.Row(
                              children: [
                                pw.Expanded(
                                  child: pw.Text(
                                    '${exp.company}${exp.website?.isNotEmpty ?? false ? ' ${exp.website}' : ''}',
                                    style: pw.TextStyle(
                                      color: blackColor,
                                      fontStyle: pw.FontStyle.italic,
                                      fontSize: 8,
                                      font: italicFont,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                          pw.SizedBox(height: 1),

                          // Dates
                          pw.Row(
                            children: [
                              pw.Text(
                                '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                                style: pw.TextStyle(
                                  color: blackColor,
                                  fontSize: 8,
                                  font: regularFont,
                                ),
                              ),
                            ],
                          ),

                          pw.SizedBox(height: 4),

                          // Description Points
                          if (exp.description.isNotEmpty)
                            ..._buildPdfDescriptionWidgets(
                              text: exp.description,
                              isBulletFormat: exp.isBulletFormat,
                              textStyle: pw.TextStyle(
                                color: blackColor,
                                fontSize: 7,
                                font: regularFont,
                              ),
                              bulletColor: textColor,
                              maxLineLength: 200,
                            ),
                        ],
                      );
                    }),
                  ],

                  // PROJECTS SECTION
                  if (projects.any(
                    (project) =>
                        project.name.isNotEmpty ||
                        project.description.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 16),
                    pw.Row(
                      children: [
                        pw.Text(
                          'PROJECTS',
                          style: pw.TextStyle(
                            color: textColor,
                            fontSize: 14,
                            font: boldFont,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Divider(color: textColor, thickness: 1, height: 0),
                    ...projects
                        .where(
                          (project) =>
                              project.name.isNotEmpty ||
                              project.description.isNotEmpty ||
                              (project.technologies.isNotEmpty),
                        )
                        .map((project) {
                          final techs = (project.technologies ?? []).join(', ');
                          final link = project.link ?? '';
                          return pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 12),
                              pw.Row(
                                children: [
                                  pw.Expanded(
                                    child: pw.Text(
                                      project.name.length > 50
                                          ? project.name.substring(0, 50)
                                          : project.name,
                                      style: pw.TextStyle(
                                        color: blackColor,
                                        fontSize: 8,
                                        font: boldFont,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              pw.SizedBox(height: 3),

                              // Technologies and dates
                              if (techs.isNotEmpty ||
                                  (project.startDate ?? '').isNotEmpty ||
                                  (project.endDate ?? '').isNotEmpty)
                                pw.Row(
                                  children: [
                                    pw.Expanded(
                                      child: techs.isNotEmpty
                                          ? pw.Text(
                                              techs.length > 100
                                                  ? techs.substring(0, 100)
                                                  : techs,
                                              style: pw.TextStyle(
                                                color: blackColor,
                                                fontStyle: pw.FontStyle.italic,
                                                fontSize: 7,
                                                font: italicFont,
                                              ),
                                            )
                                          : pw.Container(),
                                    ),
                                    if ((project.startDate ?? '').isNotEmpty ||
                                        (project.endDate ?? '').isNotEmpty)
                                      pw.Text(
                                        '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
                                        style: pw.TextStyle(
                                          color: blackColor,
                                          fontSize: 7,
                                          font: regularFont,
                                        ),
                                      ),
                                  ],
                                ),

                              // Link
                              if (link.isNotEmpty)
                                pw.Padding(
                                  padding: const pw.EdgeInsets.only(top: 4),
                                  child: pw.Row(
                                    children: [
                                      pw.Expanded(
                                        child: pw.Text(
                                          link.length > 50
                                              ? link.substring(0, 50)
                                              : link,
                                          style: pw.TextStyle(
                                            fontSize: 7,
                                            font: regularFont,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              pw.SizedBox(height: 3),

                              // Description
                              if (project.description.isNotEmpty)
                                ..._buildPdfDescriptionWidgets(
                                  text: project.description.substring(
                                    0,
                                    project.description.length > 500
                                        ? 500
                                        : project.description.length,
                                  ),
                                  isBulletFormat: project.isBulletFormat,
                                  textStyle: pw.TextStyle(
                                    color: blackColor,
                                    fontSize: 7,
                                    font: regularFont,
                                  ),
                                  bulletColor: textColor,
                                  maxLineLength: 200,
                                ),
                              pw.SizedBox(height: 8),
                            ],
                          );
                        }),
                  ],
                ],
              ),
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildSimplePdfDot(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  static List<pw.Widget> _buildSimpleSkillsGrid(
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> columns = [];
    int itemsPerColumn = (skills.length / 3).ceil();

    for (int col = 0; col < 3; col++) {
      int startIndex = col * itemsPerColumn;
      int endIndex = (startIndex + itemsPerColumn) < skills.length
          ? startIndex + itemsPerColumn
          : skills.length;

      if (startIndex < skills.length) {
        columns.add(
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _buildSimpleSkillsColumn(
                startIndex,
                endIndex,
                skills,
                regularFont,
              ),
            ),
          ),
        );
      } else {
        columns.add(pw.Expanded(child: pw.Container()));
      }
    }

    return columns;
  }

  static List<pw.Widget> _buildSimpleSkillsColumn(
    int start,
    int end,
    List<String> skills,
    pw.Font? regularFont,
  ) {
    List<pw.Widget> skillWidgets = [];
    for (int i = start; i < end && i < skills.length; i++) {
      skillWidgets.add(
        pw.Padding(
          padding: pw.EdgeInsets.only(top: i == start ? 0 : 4),
          child: pw.Row(
            children: [
              _buildSimplePdfDot(3, PdfColor.fromHex('A52C4A')),
              pw.Expanded(
                child: pw.Text(
                  ' ${skills[i].length > 20 ? skills[i].substring(0, 20) : skills[i]}',
                  style: pw.TextStyle(fontSize: 8, font: regularFont),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return skillWidgets;
  }

  // ========== PROFESSIONAL DESIGN ==========
  // ========== PROFESSIONAL DESIGN ==========
  static Future<void> _buildProfessionalDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/libre/libre-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final blackColor = PdfColors.black;
    final greyColor = PdfColors.grey700;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // ================= HEADER =================
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Name
                pw.Text(
                  personalInfo.fullName.isNotEmpty
                      ? (personalInfo.fullName.length > 50
                                ? personalInfo.fullName.substring(0, 50)
                                : personalInfo.fullName)
                            .toUpperCase()
                      : '',
                  style: pw.TextStyle(
                    fontSize: 24,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),

                // Title
                if (personalInfo.info.isNotEmpty)
                  pw.Text(
                    personalInfo.info.length > 100
                        ? personalInfo.info.substring(0, 100)
                        : personalInfo.info,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),

                // Contact Info
                if (personalInfo.phone.isNotEmpty)
                  pw.Text(
                    personalInfo.phone.length > 15
                        ? personalInfo.phone.substring(0, 15)
                        : personalInfo.phone,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),

                if (personalInfo.email.isNotEmpty)
                  pw.Text(
                    personalInfo.email.length > 254
                        ? personalInfo.email.substring(0, 254)
                        : personalInfo.email,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),

                if (personalInfo.linkedIn.isNotEmpty)
                  pw.Text(
                    personalInfo.linkedIn.length > 50
                        ? personalInfo.linkedIn.substring(0, 50)
                        : personalInfo.linkedIn,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),

                if (personalInfo.location.isNotEmpty)
                  pw.Text(
                    personalInfo.location.length > 30
                        ? personalInfo.location.substring(0, 30)
                        : personalInfo.location,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),

                if (personalInfo.website.isNotEmpty)
                  pw.Text(
                    personalInfo.website.length > 50
                        ? personalInfo.website.substring(0, 50)
                        : personalInfo.website,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),

                pw.SizedBox(height: 16),

                // PROFESSIONAL SUMMARY SECTION
                if (personalInfo.professionalSummary.isNotEmpty) ...[
                  _buildProfessionalSectionTitle(
                    'PROFESSIONAL SUMMARY',
                    boldFont,
                  ),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    personalInfo.professionalSummary.length > 500
                        ? personalInfo.professionalSummary.substring(0, 500)
                        : personalInfo.professionalSummary,
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),
                  pw.SizedBox(height: 20),
                ],

                // EDUCATION SECTION
                if (education.any(
                  (edu) =>
                      edu.degree.isNotEmpty ||
                      edu.school.isNotEmpty ||
                      edu.graduationDate.isNotEmpty,
                )) ...[
                  _buildProfessionalSectionTitle('EDUCATION', boldFont),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),
                  ...education
                      .where(
                        (edu) =>
                            edu.degree.isNotEmpty ||
                            edu.school.isNotEmpty ||
                            edu.graduationDate.isNotEmpty,
                      )
                      .map(
                        (edu) => _buildProfessionalEduEntry(
                          edu,
                          regularFont,
                          boldFont,
                        ),
                      ),
                  pw.SizedBox(height: 10),
                ],

                // EXPERIENCE SECTION
                if (experiences.isNotEmpty) ...[
                  _buildProfessionalSectionTitle('EXPERIENCE', boldFont),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),
                  ...experiences.map(
                    (exp) =>
                        _buildProfessionalJobEntry(exp, regularFont, boldFont),
                  ),
                  pw.SizedBox(height: 10),
                ],

                // CORE SKILLS SECTION
                if (skills.any((skill) => skill.isNotEmpty)) ...[
                  _buildProfessionalSectionTitle('CORE SKILLS', boldFont),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),
                  ...skills.map(
                    (skill) => _buildProfessionalSkillEntry(skill, regularFont),
                  ),
                  pw.SizedBox(height: 10),
                ],

                // PROJECTS SECTION
                if (projects.any(
                  (project) =>
                      project.name.isNotEmpty || project.description.isNotEmpty,
                )) ...[
                  _buildProfessionalSectionTitle('PROJECTS', boldFont),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),

                  // Mobile Applications Subsection
                  pw.Text(
                    'Mobile Applications',
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: greyColor,
                      font: italicFont,
                    ),
                  ),
                  pw.SizedBox(height: 5),

                  ...projects
                      .where(
                        (project) =>
                            project.name.isNotEmpty ||
                            project.description.isNotEmpty,
                      )
                      .map(
                        (project) => _buildProfessionalProjectEntry(
                          project,
                          regularFont,
                          boldFont,
                        ),
                      ),

                  // Website + Backend Subsection
                  if (projects.any(
                    (p) => p.link?.contains('http') ?? false,
                  )) ...[
                    pw.SizedBox(height: 10),
                    pw.Text(
                      'Website + Backend',
                      style: pw.TextStyle(
                        fontSize: 14,
                        color: greyColor,
                        font: italicFont,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    ...projects
                        .where((p) => p.link?.contains('http') ?? false)
                        .map(
                          (project) => _buildProfessionalProjectEntry(
                            project,
                            regularFont,
                            boldFont,
                          ),
                        ),
                  ],
                ],

                // CERTIFICATION SECTION
                if (certifications.any(
                  (cert) =>
                      cert.name.isNotEmpty || cert.organization.isNotEmpty,
                )) ...[
                  pw.SizedBox(height: 20),
                  _buildProfessionalSectionTitle('CERTIFICATIONS', boldFont),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),
                  ...certifications.map(
                    (cert) => _buildProfessionalCertEntry(
                      cert,
                      regularFont,
                      boldFont,
                    ),
                  ),
                ],

                // HOBBIES SECTION
                if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                  pw.SizedBox(height: 20),
                  _buildProfessionalSectionTitle('HOBBIES', boldFont),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    height: 2,
                    width: double.infinity,
                    color: blackColor,
                  ),
                  pw.SizedBox(height: 10),
                  pw.Text(
                    hobbies.join(', '),
                    style: pw.TextStyle(fontSize: 10, font: regularFont),
                  ),
                ],
              ],
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildProfessionalSectionTitle(
    String title,
    pw.Font? boldFont,
  ) {
    return pw.Text(
      title,
      style: pw.TextStyle(
        fontSize: 14,
        font: boldFont,
        fontWeight: pw.FontWeight.bold,
      ),
    );
  }

  static pw.Widget _buildProfessionalEduEntry(
    Education edu,
    pw.Font? regularFont,
    pw.Font? boldFont,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  edu.degree.isNotEmpty
                      ? (edu.degree.length > 50
                            ? edu.degree.substring(0, 50)
                            : edu.degree)
                      : '',
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.Text(
                edu.graduationDate,
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey,
                  font: regularFont,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (edu.school.isNotEmpty)
            pw.Text(
              edu.school.length > 50 ? edu.school.substring(0, 50) : edu.school,
              style: pw.TextStyle(
                fontSize: 11,
                color: PdfColors.grey700,
                font: regularFont,
              ),
            ),
          pw.SizedBox(height: 2),
          if (edu.description.isNotEmpty)
            pw.Text(
              edu.description.length > 150
                  ? edu.description.substring(0, 150)
                  : edu.description,
              style: pw.TextStyle(fontSize: 11, font: regularFont),
            ),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  static pw.Widget _buildProfessionalJobEntry(
    Experience exp,
    pw.Font? regularFont,
    pw.Font? boldFont,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  exp.jobTitle.isNotEmpty
                      ? (exp.jobTitle.length > 50
                            ? exp.jobTitle.substring(0, 50)
                            : exp.jobTitle)
                      : '',
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.Text(
                '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey,
                  font: regularFont,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (exp.company.isNotEmpty || exp.location.isNotEmpty)
            pw.Text(
              '${exp.company}${exp.location.isNotEmpty ? ' ${exp.location}' : ''}',
              style: pw.TextStyle(
                fontSize: 11,
                color: PdfColors.grey700,
                font: regularFont,
              ),
            ),
          pw.SizedBox(height: 4),
          if (exp.description.isNotEmpty)
            ...exp.description
                .split('\n')
                .where((point) => point.trim().isNotEmpty)
                .map(
                  (point) => pw.Text(
                    point.trim().length > 200
                        ? point.trim().substring(0, 200)
                        : point.trim(),
                    style: pw.TextStyle(fontSize: 11, font: regularFont),
                  ),
                ),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  static pw.Widget _buildProfessionalSkillEntry(
    String skill,
    pw.Font? regularFont,
  ) {
    // Split skill by colon or dash to separate skill name and description
    List<String> parts = skill.split(RegExp(r'[-:]'));
    String skillName = parts[0].trim();
    String description = parts.length > 1 ? parts[1].trim() : '';

    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            flex: 2,
            child: pw.Text(
              skillName.length > 30 ? skillName.substring(0, 30) : skillName,
              style: pw.TextStyle(
                fontSize: 10,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.Expanded(
            flex: 3,
            child: pw.Text(
              description.length > 100
                  ? description.substring(0, 100)
                  : description,
              style: pw.TextStyle(fontSize: 10, font: regularFont),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildProfessionalProjectEntry(
    Project project,
    pw.Font? regularFont,
    pw.Font? boldFont,
  ) {
    final techs = (project.technologies ?? []).join(', ');
    final link = project.link ?? '';
    final date = project.startDate?.isNotEmpty == true
        ? '${project.startDate}${project.endDate?.isNotEmpty == true ? '-${project.endDate}' : ''}'
        : '';

    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  project.name.length > 50
                      ? project.name.substring(0, 50)
                      : project.name,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                pw.Text(
                  date,
                  style: pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey,
                    font: regularFont,
                  ),
                ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (techs.isNotEmpty)
            pw.Text(
              techs.length > 100 ? techs.substring(0, 100) : techs,
              style: pw.TextStyle(
                fontSize: 11,
                color: PdfColors.grey700,
                fontStyle: pw.FontStyle.italic,
                font: regularFont,
              ),
            ),
          pw.SizedBox(height: 4),
          if (project.description.isNotEmpty)
            pw.Text(
              project.description.length > 500
                  ? project.description.substring(0, 500)
                  : project.description,
              style: pw.TextStyle(fontSize: 11, font: regularFont),
            ),
          if (link.isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 4),
              child: pw.Text(
                link.length > 50 ? link.substring(0, 50) : link,
                style: pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.black,
                  font: regularFont,
                ),
              ),
            ),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  static pw.Widget _buildProfessionalCertEntry(
    Certification cert,
    pw.Font? regularFont,
    pw.Font? boldFont,
  ) {
    String certLink = cert.link ?? '';

    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  '${cert.name.isNotEmpty ? (cert.name.length > 30 ? cert.name.substring(0, 30) : cert.name) : ''}${cert.organization.isNotEmpty ? ', ${cert.organization.length > 30 ? cert.organization.substring(0, 30) : cert.organization}' : ''}',
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (cert.issueDate.isNotEmpty)
                pw.Text(
                  cert.issueDate,
                  style: pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey,
                    font: regularFont,
                  ),
                ),
            ],
          ),
          if ((cert.credentialId ?? '').isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2),
              child: pw.Text(
                'Credential ID: ${cert.credentialId}',
                style: pw.TextStyle(fontSize: 9, font: regularFont),
              ),
            ),
          if (certLink.isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2),
              child: pw.Text(
                certLink.length > 50 ? certLink.substring(0, 50) : certLink,
                style: pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.black,
                  font: regularFont,
                ),
              ),
            ),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // ========== MINIMALIST DESIGN ==========
  static Future<void> _buildMinimalistDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/open_sans/OpenSans-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/open_sans/OpenSans-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/open_sans/OpenSans-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final primaryColor = PdfColor.fromHex('004F8B');
    final dividerColor = PdfColor.fromHex('25669C');
    final textColor = PdfColors.black;
    final dotColor = PdfColors.black;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // ================= HEADER =================
            pw.Container(
              width: double.infinity,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  // Name centered
                  pw.Text(
                    personalInfo.fullName.isNotEmpty
                        ? personalInfo.fullName.toUpperCase()
                        : '',
                    style: pw.TextStyle(
                      color: primaryColor,
                      fontSize: 20,
                      font: boldFont,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),

                  // Job title / headline
                  if (personalInfo.info.isNotEmpty)
                    pw.Text(
                      _truncateText(personalInfo.info, 60),
                      style: pw.TextStyle(
                        color: textColor,
                        fontSize: 10,
                        font: boldFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),

                  pw.SizedBox(height: 10),

                  // Contact info - First row
                  pw.Wrap(
                    alignment: pw.WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      if (personalInfo.location.isNotEmpty)
                        _buildMinimalistContactChip(
                          personalInfo.location,
                          primaryColor,
                          regularFont,
                        ),
                      if (personalInfo.email.isNotEmpty)
                        _buildMinimalistContactChip(
                          personalInfo.email,
                          primaryColor,
                          regularFont,
                        ),
                      if (personalInfo.phone.isNotEmpty)
                        _buildMinimalistContactChip(
                          personalInfo.phone,
                          primaryColor,
                          regularFont,
                        ),
                    ],
                  ),

                  pw.SizedBox(height: 2),

                  // Second row - LinkedIn and website
                  pw.Wrap(
                    alignment: pw.WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      if (personalInfo.linkedIn.isNotEmpty)
                        _buildMinimalistContactChip(
                          personalInfo.linkedIn,
                          primaryColor,
                          regularFont,
                        ),
                      if (personalInfo.website.isNotEmpty)
                        _buildMinimalistContactChip(
                          personalInfo.website,
                          primaryColor,
                          regularFont,
                        ),
                    ],
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 20),

            // ================= MAIN CONTENT =================
            pw.Container(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // PROFILE SECTION
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    _buildMinimalistSectionTitle(
                      'PROFILE',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    pw.Text(
                      _truncateText(personalInfo.professionalSummary, 500),
                      textAlign: pw.TextAlign.left,
                      style: pw.TextStyle(
                        fontSize: 7,
                        font: regularFont,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 15),
                  ],

                  // WORK EXPERIENCE SECTION
                  if (experiences.any(
                    (e) =>
                        e.jobTitle.isNotEmpty ||
                        e.company.isNotEmpty ||
                        e.startDate.isNotEmpty,
                  )) ...[
                    _buildMinimalistSectionTitle(
                      'WORK EXPERIENCE',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    ...experiences
                        .where(
                          (exp) =>
                              exp.jobTitle.isNotEmpty ||
                              exp.company.isNotEmpty ||
                              exp.startDate.isNotEmpty,
                        )
                        .map(
                          (exp) => _buildMinimalistExperienceItem(
                            exp,
                            regularFont,
                            boldFont,
                            italicFont,
                          ),
                        ),
                  ],

                  // PROJECTS SECTION
                  if (projects.any(
                    (project) =>
                        project.name.isNotEmpty ||
                        project.description.isNotEmpty,
                  )) ...[
                    _buildMinimalistSectionTitle(
                      'PROJECTS',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    ...projects
                        .where(
                          (project) =>
                              project.name.isNotEmpty ||
                              project.description.isNotEmpty ||
                              project.technologies.isNotEmpty ||
                              (project.startDate?.isNotEmpty ?? false) ||
                              (project.endDate?.isNotEmpty ?? false) ||
                              (project.link?.isNotEmpty ?? false),
                        )
                        .map(
                          (project) => _buildMinimalistProjectItem(
                            project,
                            regularFont,
                            boldFont,
                            italicFont,
                          ),
                        ),
                  ],

                  // EDUCATION AND QUALIFICATIONS SECTION
                  if (education.any(
                    (edu) =>
                        edu.degree.isNotEmpty ||
                        edu.school.isNotEmpty ||
                        edu.graduationDate.isNotEmpty,
                  )) ...[
                    _buildMinimalistSectionTitle(
                      'EDUCATION AND QUALIFICATIONS',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    ...education
                        .where(
                          (edu) =>
                              edu.degree.isNotEmpty ||
                              edu.school.isNotEmpty ||
                              edu.graduationDate.isNotEmpty,
                        )
                        .map(
                          (edu) => _buildMinimalistEducationItem(
                            edu,
                            regularFont,
                            boldFont,
                            italicFont,
                          ),
                        ),
                  ],

                  // SKILLS & STRENGTHS SECTION
                  if (skills.any((skill) => skill.isNotEmpty)) ...[
                    _buildMinimalistSectionTitle(
                      'SKILLS & STRENGTHS',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    ...skills
                        .map(
                          (skill) => _buildMinimalistBulletPoint(
                            skill,
                            dotColor,
                            regularFont,
                          ),
                        )
                        .toList(),
                  ],

                  // HOBBIES SECTION
                  if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
                    pw.SizedBox(height: 20),
                    _buildMinimalistSectionTitle(
                      'HOBBIES',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    pw.Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      children: hobbies
                          .map(
                            (hobby) => pw.Row(
                              mainAxisSize: pw.MainAxisSize.min,
                              children: [
                                _buildMinimalistDot(3, dotColor),
                                pw.SizedBox(width: 2),
                                pw.Text(
                                  _truncateText(hobby, 30),
                                  style: pw.TextStyle(
                                    fontSize: 7,
                                    font: regularFont,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ],

                  // CERTIFICATIONS SECTION
                  if (certifications.any(
                    (cert) =>
                        cert.name.isNotEmpty || cert.organization.isNotEmpty,
                  )) ...[
                    pw.SizedBox(height: 20),
                    _buildMinimalistSectionTitle(
                      'CERTIFICATIONS',
                      dividerColor,
                      boldFont,
                    ),
                    pw.SizedBox(height: 15),
                    ...certifications.map(
                      (cert) => _buildMinimalistCertificationItem(
                        cert,
                        regularFont,
                        boldFont,
                        italicFont,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static String _truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  static pw.Widget _buildMinimalistContactChip(
    String text,
    PdfColor primaryColor,
    pw.Font? regularFont,
  ) {
    return pw.Row(
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        pw.Container(
          height: 5,
          width: 5,
          decoration: pw.BoxDecoration(
            color: primaryColor,
            shape: pw.BoxShape.circle,
          ),
        ),
        pw.SizedBox(width: 2),
        pw.Text(
          _truncateText(text, 50),
          style: pw.TextStyle(
            fontSize: 7,
            font: regularFont,
            fontWeight: pw.FontWeight.bold,
            color: primaryColor,
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildMinimalistSectionTitle(
    String title,
    PdfColor dividerColor,
    pw.Font? boldFont,
  ) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        pw.Text(
          '$title ',
          style: pw.TextStyle(
            fontSize: 10,
            font: boldFont,
            fontWeight: pw.FontWeight.bold,
            color: dividerColor,
          ),
        ),
        pw.Expanded(child: pw.Container(height: 1, color: dividerColor)),
      ],
    );
  }

  static pw.Widget _buildMinimalistExperienceItem(
    Experience exp,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
  ) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 15),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  _truncateText(exp.jobTitle, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.Text(
                '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                style: pw.TextStyle(
                  fontSize: 7,
                  font: regularFont,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 2),

          // Company and location on same line
          if (exp.company.isNotEmpty || exp.location.isNotEmpty)
            pw.Text(
              '${exp.company}${exp.company.isNotEmpty && exp.location.isNotEmpty ? ' - ' : ''}${exp.location}',
              style: pw.TextStyle(
                fontSize: 7,
                font: italicFont,
                fontWeight: pw.FontWeight.bold,
                fontStyle: pw.FontStyle.italic,
              ),
            ),

          // Website
          if (exp.website?.isNotEmpty ?? false) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(exp.website!, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ],

          pw.SizedBox(height: 2),

          // Description with bullet points
          if (exp.description.isNotEmpty)
            ...exp.description
                .split('\n')
                .where((point) => point.trim().isNotEmpty)
                .map(
                  (point) => _buildMinimalistBulletPoint(
                    point,
                    PdfColors.black,
                    regularFont,
                  ),
                ),
        ],
      ),
    );
  }

  static pw.Widget _buildMinimalistProjectItem(
    Project project,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
  ) {
    final techs = project.technologies.join(', ');
    final link = project.link ?? '';

    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 15),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Project name and dates
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  _truncateText(project.name, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if ((project.startDate ?? '').isNotEmpty ||
                  (project.endDate ?? '').isNotEmpty)
                pw.Text(
                  '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' - ${project.endDate}' : ''}',
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: regularFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
            ],
          ),

          // Technologies
          if (techs.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(techs, 100),
              style: pw.TextStyle(
                fontSize: 7,
                font: italicFont,
                fontStyle: pw.FontStyle.italic,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ],

          // Link
          if (link.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(link, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ],

          pw.SizedBox(height: 2),

          // Description
          if (project.description.isNotEmpty)
            pw.Text(
              _truncateText(project.description, 500),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }

  static pw.Widget _buildMinimalistEducationItem(
    Education edu,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
  ) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 15),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Degree
                pw.Text(
                  _truncateText(edu.degree, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                // School and location
                if (edu.school.isNotEmpty || edu.location.isNotEmpty)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 2),
                    child: pw.Text(
                      '${edu.school}${edu.school.isNotEmpty && edu.location.isNotEmpty ? ' - ' : ''}${edu.location}',
                      style: pw.TextStyle(
                        fontSize: 7,
                        font: italicFont,
                        fontWeight: pw.FontWeight.bold,
                        fontStyle: pw.FontStyle.italic,
                      ),
                    ),
                  ),

                // Field of study
                if (edu.fieldOfStudy.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    _truncateText(edu.fieldOfStudy, 50),
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],

                // GPA
                if (edu.gpa.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'GPA: ${edu.gpa}',
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],

                // Description
                if (edu.description.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    _truncateText(edu.description, 300),
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Graduation date
          if (edu.graduationDate.isNotEmpty)
            pw.Text(
              edu.graduationDate,
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }

  static pw.Widget _buildMinimalistCertificationItem(
    Certification cert,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
  ) {
    final certLink = cert.link ?? '';

    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Certification name and dates
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  _truncateText(cert.name, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: boldFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (cert.issueDate.isNotEmpty ||
                  (cert.expiryDate?.isNotEmpty ?? false))
                pw.Text(
                  '${cert.issueDate}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: regularFont,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
            ],
          ),

          // Organization
          if (cert.organization.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(cert.organization, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: italicFont,
                fontWeight: pw.FontWeight.bold,
                fontStyle: pw.FontStyle.italic,
              ),
            ),
          ],

          // Credential ID
          if ((cert.credentialId ?? '').isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              'Credential ID: ${_truncateText(cert.credentialId!, 50)}',
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ],

          // Link
          if (certLink.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(certLink, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildMinimalistBulletPoint(
    String text,
    PdfColor color,
    pw.Font? regularFont,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 4),
            child: pw.Container(
              height: 3,
              width: 3,
              decoration: pw.BoxDecoration(
                color: color,
                shape: pw.BoxShape.circle,
              ),
            ),
          ),
          pw.SizedBox(width: 2),
          pw.Expanded(
            child: pw.Text(
              _truncateText(text, 200),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildMinimalistDot(double size, PdfColor color) {
    return pw.Container(
      width: size,
      height: size,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }

  // ========== TECHNICAL DESIGN ==========
  // ========== TECHNICAL DESIGN PDF ==========
  static Future<void> _buildTechnicalDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Load fonts
    final pw.Font ttf = await PdfGoogleFonts.openSansRegular();
    final pw.Font ttfBold = await PdfGoogleFonts.openSansBold();

    final accentColor = PdfColor.fromHex('#A2383F');

    // Load profile image if available
    pw.MemoryImage? profileImage;
    if (personalInfo.profileImageBytes != null) {
      profileImage = pw.MemoryImage(personalInfo.profileImageBytes!);
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(30),
        build: (pw.Context context) {
          return [
            // Header Section
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Profile Image
                pw.Container(
                  width: 100,
                  height: 100,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.black,
                    borderRadius: pw.BorderRadius.circular(8),
                  ),
                  child: profileImage != null
                      ? pw.ClipRRect(
                          // borderRadius: pw.BorderRadius.circular(8),
                          child: pw.Image(profileImage, fit: pw.BoxFit.cover),
                        )
                      : pw.Center(
                          child: pw.Icon(
                            pw.IconData(
                              // codePoint: 0xe3c5,
                              // font: 'Material Icons',
                              0xe3c5,
                            ),
                            size: 40,
                            color: PdfColors.grey,
                          ),
                        ),
                ),
                pw.SizedBox(width: 20),

                // Header Info
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (personalInfo.fullName.isNotEmpty)
                        pw.Text(
                          personalInfo.fullName.length > 30
                              ? personalInfo.fullName.substring(0, 30)
                              : personalInfo.fullName,
                          style: pw.TextStyle(
                            fontSize: 24,
                            font: ttfBold,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      pw.SizedBox(height: 8),
                      if (personalInfo.info.isNotEmpty)
                        pw.Text(
                          personalInfo.info.length > 60
                              ? personalInfo.info.substring(0, 60)
                              : personalInfo.info,
                          style: pw.TextStyle(
                            fontSize: 14,
                            font: ttf,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.grey700,
                          ),
                        ),
                      pw.SizedBox(height: 12),
                      if (personalInfo.phone.isNotEmpty)
                        pw.Text(
                          personalInfo.phone.length > 15
                              ? personalInfo.phone.substring(0, 15)
                              : personalInfo.phone,
                          style: pw.TextStyle(fontSize: 10, font: ttf),
                        ),
                      if (personalInfo.email.isNotEmpty)
                        pw.Text(
                          personalInfo.email.length > 254
                              ? personalInfo.email.substring(0, 254)
                              : personalInfo.email,
                          style: pw.TextStyle(fontSize: 10, font: ttf),
                        ),
                      if (personalInfo.linkedIn.isNotEmpty)
                        pw.Text(
                          personalInfo.linkedIn.length > 50
                              ? personalInfo.linkedIn.substring(0, 50)
                              : personalInfo.linkedIn,
                          style: pw.TextStyle(fontSize: 10, font: ttf),
                        ),
                      if (personalInfo.location.isNotEmpty)
                        pw.Text(
                          personalInfo.location.length > 30
                              ? personalInfo.location.substring(0, 30)
                              : personalInfo.location,
                          style: pw.TextStyle(fontSize: 10, font: ttf),
                        ),
                      if (personalInfo.website.isNotEmpty)
                        pw.Text(
                          personalInfo.website.length > 50
                              ? personalInfo.website.substring(0, 50)
                              : personalInfo.website,
                          style: pw.TextStyle(fontSize: 10, font: ttf),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            pw.SizedBox(height: 30),

            // Professional Summary
            if (personalInfo.professionalSummary.isNotEmpty) ...[
              _buildTechnicalSectionRow(
                title: "PROFESSIONAL SUMMARY",
                content: pw.Text(
                  personalInfo.professionalSummary.length > 500
                      ? personalInfo.professionalSummary.substring(0, 500)
                      : personalInfo.professionalSummary,
                  style: pw.TextStyle(fontSize: 10, font: ttf, height: 1.5),
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 25),
            ],

            // Education
            if (education.any(
              (edu) =>
                  edu.degree.isNotEmpty ||
                  edu.school.isNotEmpty ||
                  edu.graduationDate.isNotEmpty,
            )) ...[
              _buildTechnicalSectionRow(
                title: "EDUCATION",
                content: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: education
                      .where(
                        (edu) =>
                            edu.degree.isNotEmpty ||
                            edu.school.isNotEmpty ||
                            edu.graduationDate.isNotEmpty,
                      )
                      .map((edu) {
                        String detail = edu.fieldOfStudy.isNotEmpty
                            ? edu.fieldOfStudy
                            : edu.description.isNotEmpty
                            ? edu.description
                            : '';
                        if (edu.gpa.isNotEmpty) {
                          detail = detail.isNotEmpty
                              ? '$detail - GPA: ${edu.gpa}'
                              : 'GPA: ${edu.gpa}';
                        }
                        return _buildTechnicalEduEntry(
                          school: edu.degree.isNotEmpty ? edu.degree : '',
                          location: edu.school.isNotEmpty ? edu.school : '',
                          date: edu.graduationDate,
                          detail: detail,
                          location2: edu.location.isNotEmpty
                              ? edu.location
                              : '',
                          font: ttf,
                          fontBold: ttfBold,
                        );
                      })
                      .toList(),
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 15),
            ],

            // Experience
            if (experiences.any(
              (exp) =>
                  exp.jobTitle.isNotEmpty ||
                  exp.company.isNotEmpty ||
                  exp.startDate.isNotEmpty,
            )) ...[
              _buildTechnicalSectionRow(
                title: "EXPERIENCE",
                content: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: experiences.map((exp) {
                    String location = exp.company.isNotEmpty ? exp.company : '';
                    if (exp.website?.isNotEmpty ?? false) {
                      location = location.isNotEmpty
                          ? '$location | ${exp.website}'
                          : (exp.website ?? '');
                    }
                    return _buildTechnicalJobEntry(
                      title: exp.jobTitle.isNotEmpty ? exp.jobTitle : '',
                      location: location,
                      date:
                          '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                      description: exp.description.isNotEmpty
                          ? exp.description
                          : '',
                      font: ttf,
                      fontBold: ttfBold,
                    );
                  }).toList(),
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 15),
            ],

            // Skills
            if (skills.any((skill) => skill.isNotEmpty)) ...[
              _buildTechnicalSectionRow(
                title: "SKILLS",
                content: _buildTechnicalSkillsContent(
                  skills: skills,
                  font: ttf,
                  fontBold: ttfBold,
                  accentColor: accentColor,
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 15),
            ],

            // Projects
            if (projects.any(
              (project) =>
                  project.name.isNotEmpty || project.description.isNotEmpty,
            )) ...[
              _buildTechnicalSectionRow(
                title: "PROJECTS",
                content: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: projects
                      .where(
                        (project) =>
                            project.name.isNotEmpty ||
                            project.description.isNotEmpty,
                      )
                      .map((project) {
                        final techs = (project.technologies ?? []).join(', ');
                        final type = techs.isNotEmpty
                            ? techs
                            : 'Mobile Application';
                        return _buildTechnicalProjectEntry(
                          title: project.name.isNotEmpty ? project.name : '',
                          type: type,
                          description: project.description.isNotEmpty
                              ? project.description
                              : '',
                          link: project.link ?? '',
                          date:
                              '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
                          font: ttf,
                          fontBold: ttfBold,
                        );
                      })
                      .toList(),
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 15),
            ],

            // Certifications
            if (certifications.any(
              (cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty,
            )) ...[
              _buildTechnicalSectionRow(
                title: "CERTIFICATIONS",
                content: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: certifications
                      .where(
                        (cert) =>
                            cert.name.isNotEmpty ||
                            cert.organization.isNotEmpty,
                      )
                      .map((cert) {
                        return pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(vertical: 6),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Expanded(
                                    child: pw.Text(
                                      cert.name.length > 40
                                          ? cert.name.substring(0, 40)
                                          : cert.name,
                                      style: pw.TextStyle(
                                        fontSize: 10,
                                        font: ttfBold,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (cert.issueDate.isNotEmpty ||
                                      (cert.expiryDate?.isNotEmpty ?? false))
                                    pw.Text(
                                      '${cert.issueDate}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                                      style: pw.TextStyle(
                                        fontSize: 10,
                                        font: ttf,
                                        color: PdfColors.grey,
                                      ),
                                    ),
                                ],
                              ),
                              pw.SizedBox(height: 2),
                              if (cert.organization.isNotEmpty)
                                pw.Text(
                                  cert.organization.length > 40
                                      ? cert.organization.substring(0, 40)
                                      : cert.organization,
                                  style: pw.TextStyle(
                                    fontSize: 11,
                                    font: ttf,
                                    color: PdfColors.grey600,
                                    fontStyle: pw.FontStyle.italic,
                                  ),
                                ),
                              if ((cert.credentialId ?? '').isNotEmpty) ...[
                                pw.SizedBox(height: 2),
                                pw.Text(
                                  'Credential ID: ${cert.credentialId}',
                                  style: pw.TextStyle(
                                    fontSize: 11,
                                    font: ttf,
                                    color: PdfColors.grey700,
                                  ),
                                ),
                              ],
                              if (cert.link != null &&
                                  cert.link!.isNotEmpty) ...[
                                pw.SizedBox(height: 2),
                                pw.Text(
                                  cert.link!,
                                  style: pw.TextStyle(
                                    fontSize: 11,
                                    font: ttf,
                                    color: PdfColors.grey700,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      })
                      .toList(),
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 15),
            ],

            // Hobbies/Interests
            if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
              _buildTechnicalSectionRow(
                title: "INTERESTS",
                content: pw.Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: hobbies.map((hobby) {
                    return pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.grey200,
                        borderRadius: pw.BorderRadius.circular(12),
                      ),
                      child: pw.Text(
                        hobby.length > 20 ? hobby.substring(0, 20) : hobby,
                        style: pw.TextStyle(fontSize: 10, font: ttf),
                      ),
                    );
                  }).toList(),
                ),
                accentColor: accentColor,
                font: ttf,
                fontBold: ttfBold,
              ),
              pw.SizedBox(height: 15),
            ],
          ];
        },
      ),
    );
  }

  // Helper method for section row with left heading
  static pw.Widget _buildTechnicalSectionRow({
    required String title,
    required pw.Widget content,
    required PdfColor accentColor,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Heading on left
        pw.SizedBox(
          width: 120,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                height: 1,
                width: double.infinity,
                color: accentColor,
              ),
              pw.SizedBox(height: 8),
              pw.Text(
                title,
                style: pw.TextStyle(
                  fontSize: 14,
                  font: fontBold,
                  fontWeight: pw.FontWeight.bold,
                  color: accentColor,
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(width: 20),

        // Content on right
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [pw.SizedBox(height: 8), content],
          ),
        ),
      ],
    );
  }

  // Helper method for skills content with categories
  static pw.Widget _buildTechnicalSkillsContent({
    required List<String> skills,
    required pw.Font font,
    required pw.Font fontBold,
    required PdfColor accentColor,
  }) {
    if (skills.isEmpty) return pw.SizedBox.shrink();

    // Create skill categories based on skill names
    final Map<String, List<String>> categorizedSkills = {};

    for (var skill in skills) {
      String category = _getTechnicalSkillCategory(skill);
      if (!categorizedSkills.containsKey(category)) {
        categorizedSkills[category] = [];
      }
      categorizedSkills[category]!.add(skill);
    }

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: categorizedSkills.entries.map((entry) {
        return _buildTechnicalSkillsCategory(
          category: entry.key,
          items: entry.value,
          font: font,
          fontBold: fontBold,
          accentColor: accentColor,
        );
      }).toList(),
    );
  }

  // Helper method to get skill category
  static String _getTechnicalSkillCategory(String skill) {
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

  // Helper method for skills category
  static pw.Widget _buildTechnicalSkillsCategory({
    required String category,
    required List<String> items,
    required pw.Font font,
    required pw.Font fontBold,
    required PdfColor accentColor,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            category,
            style: pw.TextStyle(
              fontSize: 14,
              font: fontBold,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Wrap(
            spacing: 8,
            runSpacing: 4,
            children: items.map((item) {
              return pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: pw.BoxDecoration(
                  // Use pre-blended solid colors (red over white) so PDF renderers
                  // that don't support alpha still show a light red background.
                  color: PdfColor.fromHex(
                    '#F6EBEC',
                  ), // ~10% of #A2383F over white
                  borderRadius: pw.BorderRadius.circular(12),
                  border: pw.Border.all(
                    color: PdfColor.fromHex(
                      '#E3C3C5',
                    ), // ~30% of #A2383F over white
                    width: 0.8,
                  ),
                ),
                child: pw.Text(
                  item.length > 30 ? item.substring(0, 30) : item,
                  style: pw.TextStyle(
                    fontSize: 11,
                    font: font,
                    color: accentColor,
                  ),
                ),
              );
            }).toList(),
          ),
          pw.SizedBox(height: 12),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for education entry
  static pw.Widget _buildTechnicalEduEntry({
    required String school,
    required String location,
    required String date,
    required String detail,
    String location2 = '',
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  school,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.Text(
                date,
                style: pw.TextStyle(
                  fontSize: 10,
                  font: font,
                  color: PdfColors.grey,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (location.isNotEmpty || location2.isNotEmpty)
            pw.Text(
              '$location${location.isNotEmpty && location2.isNotEmpty ? ' - ' : ''}$location2',
              style: pw.TextStyle(
                fontSize: 11,
                font: font,
                color: PdfColors.grey700,
              ),
            ),
          pw.SizedBox(height: 2),
          if (detail.isNotEmpty)
            pw.Text(detail, style: pw.TextStyle(fontSize: 11, font: font)),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for job entry
  static pw.Widget _buildTechnicalJobEntry({
    required String title,
    required String location,
    required String date,
    required String description,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.Text(
                date,
                style: pw.TextStyle(
                  fontSize: 10,
                  font: font,
                  color: PdfColors.grey,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (location.isNotEmpty)
            pw.Text(
              location,
              style: pw.TextStyle(
                fontSize: 11,
                font: font,
                color: PdfColors.grey700,
              ),
            ),
          pw.SizedBox(height: 4),
          if (description.isNotEmpty) ...[
            ...description.split('\n').map((point) {
              if (point.trim().isEmpty) return pw.SizedBox.shrink();
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 2),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      '• ',
                      style: pw.TextStyle(fontSize: 11, font: font),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        point.trim(),
                        style: pw.TextStyle(fontSize: 11, font: font),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for project entry
  static pw.Widget _buildTechnicalProjectEntry({
    required String title,
    required String type,
    required String description,
    required String link,
    required String date,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                pw.Text(
                  date,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: font,
                    color: PdfColors.grey,
                  ),
                ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (type.isNotEmpty)
            pw.Text(
              type,
              style: pw.TextStyle(
                fontSize: 10,
                font: font,
                color: PdfColors.grey,
                fontStyle: pw.FontStyle.italic,
              ),
            ),
          pw.SizedBox(height: 4),
          if (description.isNotEmpty)
            pw.Text(description, style: pw.TextStyle(fontSize: 11, font: font)),
          if (link.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(link, style: pw.TextStyle(fontSize: 11, font: font)),
          ],
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // ========== ACADEMIC DESIGN ==========
  static Future<void> _buildAcademicDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Prepare image bytes for PDF
    Uint8List? imageBytes;
    if (personalInfo.profileImageBytes != null) {
      imageBytes = personalInfo.profileImageBytes;
    } else if (!kIsWeb &&
        personalInfo.profileImage != null &&
        personalInfo.profileImage!.isNotEmpty) {
      try {
        imageBytes = await File(personalInfo.profileImage!).readAsBytes();
      } catch (_) {
        imageBytes = null;
      }
    }

    // Load fonts
    pw.Font? regularFont;
    pw.Font? boldFont;
    pw.Font? italicFont;

    try {
      final regularFontData = await rootBundle.load(
        'assets/fonts/open_sans/OpenSans-Regular.ttf',
      );
      regularFont = pw.Font.ttf(regularFontData);
    } catch (e) {
      regularFont = null;
    }

    try {
      final boldFontData = await rootBundle.load(
        'assets/fonts/open_sans/OpenSans-Bold.ttf',
      );
      boldFont = pw.Font.ttf(boldFontData);
    } catch (e) {
      boldFont = null;
    }

    try {
      final italicFontData = await rootBundle.load(
        'assets/fonts/open_sans/OpenSans-Italic.ttf',
      );
      italicFont = pw.Font.ttf(italicFontData);
    } catch (e) {
      italicFont = null;
    }

    final sidebarColor = PdfColor.fromHex(
      '0D2742',
    ); // Dark blue from AcademicTemplate
    final textColor = PdfColors.grey700;
    final dividerColor = PdfColors.grey400;

    final filteredExperiences = experiences.where((exp) {
      return exp.jobTitle.trim().isNotEmpty ||
          exp.company.trim().isNotEmpty ||
          exp.location.trim().isNotEmpty ||
          exp.startDate.trim().isNotEmpty ||
          exp.endDate.trim().isNotEmpty ||
          exp.description.trim().isNotEmpty ||
          (exp.website?.trim().isNotEmpty ?? false);
    }).toList();

    final filteredEducation = education.where((edu) {
      return edu.degree.trim().isNotEmpty ||
          edu.school.trim().isNotEmpty ||
          edu.location.trim().isNotEmpty ||
          edu.graduationDate.trim().isNotEmpty ||
          edu.gpa.trim().isNotEmpty ||
          edu.description.trim().isNotEmpty ||
          edu.fieldOfStudy.trim().isNotEmpty;
    }).toList();

    final filteredProjects = projects.where((project) {
      final hasTechnologies = project.technologies.any(
        (tech) => tech.trim().isNotEmpty,
      );
      return project.name.trim().isNotEmpty ||
          project.description.trim().isNotEmpty ||
          hasTechnologies ||
          (project.link?.trim().isNotEmpty ?? false) ||
          (project.startDate?.trim().isNotEmpty ?? false) ||
          (project.endDate?.trim().isNotEmpty ?? false);
    }).toList();

    final filteredCertifications = certifications.where((cert) {
      return cert.name.trim().isNotEmpty ||
          cert.organization.trim().isNotEmpty ||
          cert.issueDate.trim().isNotEmpty ||
          (cert.expiryDate?.trim().isNotEmpty ?? false) ||
          (cert.link?.trim().isNotEmpty ?? false) ||
          (cert.credentialId?.trim().isNotEmpty ?? false);
    }).toList();

    final filteredSkills = skills
        .where((skill) => skill.trim().isNotEmpty)
        .toList();
    final filteredHobbies = hobbies
        .where((hobby) => hobby.trim().isNotEmpty)
        .toList();

    final awardCertifications = filteredCertifications.where((cert) {
      final lowerName = cert.name.toLowerCase();
      return lowerName.contains('award') || lowerName.contains('prize');
    }).toList();

    final hasPersonalDetails =
        personalInfo.fullName.trim().isNotEmpty ||
        personalInfo.location.trim().isNotEmpty ||
        personalInfo.phone.trim().isNotEmpty ||
        personalInfo.email.trim().isNotEmpty ||
        personalInfo.linkedIn.trim().isNotEmpty ||
        personalInfo.website.trim().isNotEmpty;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.only(
          left: 10,
          top: 20,
          right: 30,
          bottom: 20,
        ),
        build: (pw.Context context) {
          return [
            // Name and job title (centered)
            if (personalInfo.fullName.isNotEmpty)
              pw.Center(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  children: [
                    pw.Text(
                      _truncateText(personalInfo.fullName, 50),
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        font: boldFont,
                        color: PdfColors.grey800,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    if (personalInfo.info.isNotEmpty)
                      pw.Text(
                        _truncateText(personalInfo.info, 60),
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                          font: boldFont,
                          color: PdfColors.grey700,
                        ),
                      ),
                  ],
                ),
              ),
            if (personalInfo.fullName.trim().isNotEmpty)
              pw.SizedBox(height: 15),

            // Personal Details Section
            if (hasPersonalDetails) ...[
              _buildAcademicSection(
                title: 'Personal Details',
                child: pw.Column(
                  children: [
                    if (personalInfo.fullName.trim().isNotEmpty)
                      _buildAcademicDetailRow(
                        'Name',
                        personalInfo.fullName,
                        regularFont,
                        boldFont,
                      ),
                    if (personalInfo.location.trim().isNotEmpty)
                      _buildAcademicDetailRow(
                        'Address',
                        personalInfo.location,
                        regularFont,
                        boldFont,
                      ),
                    if (personalInfo.phone.trim().isNotEmpty)
                      _buildAcademicDetailRow(
                        'Phone number',
                        personalInfo.phone,
                        regularFont,
                        boldFont,
                      ),
                    if (personalInfo.email.trim().isNotEmpty)
                      _buildAcademicDetailRow(
                        'Email address',
                        personalInfo.email,
                        regularFont,
                        boldFont,
                      ),
                    if (personalInfo.linkedIn.trim().isNotEmpty)
                      _buildAcademicDetailRow(
                        'LinkedIn',
                        personalInfo.linkedIn,
                        regularFont,
                        boldFont,
                      ),
                    if (personalInfo.website.trim().isNotEmpty)
                      _buildAcademicDetailRow(
                        'Website',
                        personalInfo.website,
                        regularFont,
                        boldFont,
                      ),
                  ],
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Profile Section
            if (personalInfo.professionalSummary.trim().isNotEmpty) ...[
              _buildAcademicSection(
                title: 'Profile',
                child: pw.Text(
                  _truncateText(personalInfo.professionalSummary, 500),
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: regularFont,
                    color: textColor,
                  ),
                  textAlign: pw.TextAlign.justify,
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Work Experience Section
            if (filteredExperiences.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'Work Experience',
                child: pw.Column(
                  children: filteredExperiences
                      .map(
                        (exp) => _buildAcademicExperienceItem(
                          exp,
                          regularFont,
                          boldFont,
                          italicFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Projects Section
            if (filteredProjects.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'Projects',
                child: pw.Column(
                  children: filteredProjects
                      .map(
                        (project) => _buildAcademicProjectItem(
                          project,
                          regularFont,
                          boldFont,
                          italicFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Education Section
            if (filteredEducation.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'Education and Qualifications',
                child: pw.Column(
                  children: filteredEducation
                      .map(
                        (edu) => _buildAcademicEducationItem(
                          edu,
                          regularFont,
                          boldFont,
                          italicFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Skills Section
            if (filteredSkills.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'Skills',
                child: pw.Column(
                  children: filteredSkills
                      .map(
                        (skill) => _buildAcademicSkillItem(
                          skill,
                          regularFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Hobbies Section
            if (filteredHobbies.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'HOBBIES',
                child: pw.Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  children: filteredHobbies
                      .take(3)
                      .map(
                        (hobby) => _buildAcademicHobbyItem(
                          hobby,
                          regularFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Certifications Section
            if (filteredCertifications.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'CERTIFICATIONS',
                child: pw.Column(
                  children: filteredCertifications
                      .map(
                        (cert) => _buildAcademicCertificationItem(
                          cert,
                          regularFont,
                          boldFont,
                          italicFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Awards Section (if any - from certifications that are awards)
            if (awardCertifications.isNotEmpty) ...[
              _buildAcademicSection(
                title: 'AWARDS',
                child: pw.Column(
                  children: awardCertifications
                      .map(
                        (cert) => _buildAcademicAwardItem(
                          cert,
                          regularFont,
                          textColor,
                        ),
                      )
                      .toList(),
                ),
                boldFont: boldFont,
                dividerColor: dividerColor,
              ),
              pw.SizedBox(height: 15),
            ],
          ];
        },
      ),
    );
  }

  // ================= HELPER FUNCTIONS =================

  static pw.Widget _buildAcademicSection({
    required String title,
    required pw.Widget child,
    required pw.Font? boldFont,
    required PdfColor dividerColor,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          children: [
            pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.bold,
                font: boldFont,
                color: PdfColors.grey800,
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 5),
        pw.Divider(color: dividerColor),
        pw.SizedBox(height: 5),
        child,
      ],
    );
  }

  static pw.Widget _buildAcademicDetailRow(
    String label,
    String value,
    pw.Font? regularFont,
    pw.Font? boldFont,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1.5),
      child: pw.Row(
        children: [
          // Fixed width for label
          pw.Container(
            width: 110,
            child: pw.Text(
              label,
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: PdfColors.grey700,
              ),
            ),
          ),
          // Value with bold style
          pw.Expanded(
            child: pw.Text(
              _truncateText(value, 50),
              style: pw.TextStyle(
                fontSize: 7,
                fontWeight: pw.FontWeight.bold,
                font: boldFont,
                color: PdfColors.grey700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicExperienceItem(
    Experience exp,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
    PdfColor textColor,
  ) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 15),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Title and dates
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  _truncateText(exp.jobTitle, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                    color: textColor,
                  ),
                ),
              ),
              if (exp.startDate.isNotEmpty || exp.endDate.isNotEmpty)
                pw.Text(
                  '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ''}',
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: regularFont,
                    color: textColor,
                  ),
                ),
            ],
          ),
          pw.SizedBox(height: 2),

          // Company
          if (exp.company.isNotEmpty)
            pw.Text(
              _truncateText(exp.company, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),

          // Location
          if (exp.location.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(exp.location, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],

          // Website
          if (exp.website?.isNotEmpty ?? false) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(exp.website!, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],

          pw.SizedBox(height: 2),

          // Description with bullet points
          if (exp.description.isNotEmpty)
            ...exp.description
                .split('\n')
                .where((point) => point.trim().isNotEmpty)
                .map(
                  (point) =>
                      _buildAcademicBulletPoint(point, regularFont, textColor),
                ),
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicProjectItem(
    Project project,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
    PdfColor textColor,
  ) {
    final techs = project.technologies.join(', ');
    final link = project.link ?? '';

    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 15),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Project name
          pw.Text(
            _truncateText(project.name, 50),
            style: pw.TextStyle(
              fontSize: 7,
              fontWeight: pw.FontWeight.bold,
              font: boldFont,
              color: textColor,
            ),
          ),
          pw.SizedBox(height: 2),

          // Type/Technologies
          if (techs.isNotEmpty)
            pw.Text(
              _truncateText(techs, 100),
              style: pw.TextStyle(
                fontSize: 7,
                fontStyle: pw.FontStyle.italic,
                font: italicFont,
                color: textColor,
              ),
            ),

          // Dates
          if ((project.startDate ?? '').isNotEmpty ||
              (project.endDate ?? '').isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? ' - ${project.endDate}' : ''}',
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],

          // Link
          if (link.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(link, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],

          // Description
          if (project.description.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(project.description, 500),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicEducationItem(
    Education edu,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
    PdfColor textColor,
  ) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 15),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Degree
                pw.Text(
                  _truncateText(edu.degree, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                    color: textColor,
                  ),
                ),
                pw.SizedBox(height: 2),

                // School
                if (edu.school.isNotEmpty)
                  pw.Text(
                    _truncateText(edu.school, 50),
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      color: textColor,
                    ),
                  ),

                // Location
                if (edu.location.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    _truncateText(edu.location, 50),
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      color: textColor,
                    ),
                  ),
                ],

                // Field of study
                if (edu.fieldOfStudy.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    _truncateText(edu.fieldOfStudy, 50),
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      color: textColor,
                    ),
                  ),
                ],

                // GPA
                if (edu.gpa.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'GPA: ${edu.gpa}',
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      color: textColor,
                    ),
                  ),
                ],

                // Description
                if (edu.description.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    _truncateText(edu.description, 300),
                    style: pw.TextStyle(
                      fontSize: 7,
                      font: regularFont,
                      color: textColor,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Graduation date
          if (edu.graduationDate.isNotEmpty)
            pw.Text(
              edu.graduationDate,
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicSkillItem(
    String skill,
    pw.Font? regularFont,
    PdfColor textColor,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            height: 3,
            width: 3,
            margin: const pw.EdgeInsets.only(top: 4, right: 5),
            decoration: pw.BoxDecoration(
              shape: pw.BoxShape.circle,
              color: textColor,
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              _truncateText(skill, 200),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicBulletPoint(
    String text,
    pw.Font? regularFont,
    PdfColor textColor,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            height: 3,
            width: 3,
            margin: const pw.EdgeInsets.only(top: 4, right: 5),
            decoration: pw.BoxDecoration(
              color: textColor,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              _truncateText(text, 200),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicHobbyItem(
    String hobby,
    pw.Font? regularFont,
    PdfColor textColor,
  ) {
    return pw.Row(
      children: [
        pw.Container(
          height: 3,
          width: 3,
          decoration: pw.BoxDecoration(
            shape: pw.BoxShape.circle,
            color: textColor,
          ),
        ),
        pw.SizedBox(width: 5),
        pw.Text(
          _truncateText(hobby, 30),
          style: pw.TextStyle(fontSize: 7, font: regularFont, color: textColor),
        ),
      ],
    );
  }

  static pw.Widget _buildAcademicCertificationItem(
    Certification cert,
    pw.Font? regularFont,
    pw.Font? boldFont,
    pw.Font? italicFont,
    PdfColor textColor,
  ) {
    final certLink = cert.link ?? '';

    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Certification name and dates
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  _truncateText(cert.name, 50),
                  style: pw.TextStyle(
                    fontSize: 7,
                    fontWeight: pw.FontWeight.bold,
                    font: boldFont,
                    color: textColor,
                  ),
                ),
              ),
              if (cert.issueDate.isNotEmpty ||
                  (cert.expiryDate?.isNotEmpty ?? false))
                pw.Text(
                  '${cert.issueDate}${(cert.expiryDate?.isNotEmpty ?? false) ? ' - ${cert.expiryDate}' : ''}',
                  style: pw.TextStyle(
                    fontSize: 7,
                    font: regularFont,
                    color: textColor,
                  ),
                ),
            ],
          ),

          // Organization
          if (cert.organization.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(cert.organization, 50),
              style: pw.TextStyle(
                fontSize: 7,
                fontStyle: pw.FontStyle.italic,
                font: italicFont,
                color: textColor,
              ),
            ),
          ],

          // Credential ID
          if ((cert.credentialId ?? '').isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              'Credential ID: ${_truncateText(cert.credentialId!, 50)}',
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],

          // Link
          if (certLink.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              _truncateText(certLink, 50),
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildAcademicAwardItem(
    Certification cert,
    pw.Font? regularFont,
    PdfColor textColor,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Row(
            children: [
              pw.Container(
                height: 3,
                width: 3,
                decoration: pw.BoxDecoration(
                  shape: pw.BoxShape.circle,
                  color: textColor,
                ),
              ),
              pw.SizedBox(width: 5),
              pw.Text(
                _truncateText(cert.name, 50),
                style: pw.TextStyle(
                  fontSize: 7,
                  font: regularFont,
                  color: textColor,
                ),
              ),
            ],
          ),
          if (cert.issueDate.isNotEmpty)
            pw.Text(
              ' - ${cert.issueDate}',
              style: pw.TextStyle(
                fontSize: 7,
                font: regularFont,
                color: textColor,
              ),
            ),
        ],
      ),
    );
  }

  // ========== PORTFOLIO DESIGN ==========
  // ========== PORTFOLIO DESIGN PDF ==========
  static Future<void> _buildPortfolioDesign(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    List<String> hobbies = const [],
  }) async {
    // Load fonts
    final pw.Font ttf = await PdfGoogleFonts.openSansRegular();
    final pw.Font ttfBold = await PdfGoogleFonts.openSansBold();

    final backgroundColor = PdfColor.fromHex('#EFEBF6');
    final accentColor = PdfColor.fromHex('#A2383F');

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.only(
          top: 50,
          left: 50,
          right: 50,
          bottom: 50,
        ),
        build: (pw.Context context) {
          return [
            // Header
            pw.Center(
              child: pw.Column(
                children: [
                  pw.Container(
                    height: 50,
                    width: double.infinity,
                    color: backgroundColor,
                    padding: const pw.EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 12,
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        personalInfo.fullName.isNotEmpty
                            ? (personalInfo.fullName.length > 30
                                  ? personalInfo.fullName.substring(0, 30)
                                  : personalInfo.fullName)
                            : '',
                        style: pw.TextStyle(
                          fontSize: 25,
                          font: pw.Font.courierBold(),
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                    ),
                  ),
                  pw.SizedBox(height: 9),
                  pw.Wrap(
                    alignment: pw.WrapAlignment.center,
                    crossAxisAlignment: pw.WrapCrossAlignment.center,
                    children: [
                      if (personalInfo.phone.isNotEmpty)
                        pw.Text(
                          personalInfo.phone.length > 15
                              ? personalInfo.phone.substring(0, 15)
                              : personalInfo.phone,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (personalInfo.phone.isNotEmpty &&
                          (personalInfo.email.isNotEmpty ||
                              personalInfo.linkedIn.isNotEmpty ||
                              personalInfo.location.isNotEmpty ||
                              personalInfo.website.isNotEmpty))
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6),
                          child: _buildContactDotPdf(
                            3,
                            PdfColor.fromHex('#384c41'),
                          ),
                        ),

                      if (personalInfo.email.isNotEmpty)
                        pw.Text(
                          personalInfo.email.length > 150
                              ? personalInfo.email.substring(0, 150)
                              : personalInfo.email,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (personalInfo.email.isNotEmpty &&
                          (personalInfo.linkedIn.isNotEmpty ||
                              personalInfo.location.isNotEmpty ||
                              personalInfo.website.isNotEmpty))
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6),
                          child: _buildContactDotPdf(
                            3,
                            PdfColor.fromHex('#384c41'),
                          ),
                        ),

                      if (personalInfo.linkedIn.isNotEmpty)
                        pw.Text(
                          personalInfo.linkedIn.length > 50
                              ? personalInfo.linkedIn.substring(0, 50)
                              : personalInfo.linkedIn,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (personalInfo.linkedIn.isNotEmpty &&
                          (personalInfo.location.isNotEmpty ||
                              personalInfo.website.isNotEmpty))
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6),
                          child: _buildContactDotPdf(
                            3,
                            PdfColor.fromHex('#384c41'),
                          ),
                        ),

                      if (personalInfo.location.isNotEmpty)
                        pw.Text(
                          personalInfo.location.length > 30
                              ? personalInfo.location.substring(0, 30)
                              : personalInfo.location,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                      if (personalInfo.location.isNotEmpty &&
                          personalInfo.website.isNotEmpty)
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6),
                          child: _buildContactDotPdf(
                            3,
                            PdfColor.fromHex('#384c41'),
                          ),
                        ),

                      if (personalInfo.website.isNotEmpty)
                        pw.Text(
                          personalInfo.website.length > 50
                              ? personalInfo.website.substring(0, 50)
                              : personalInfo.website,
                          style: const pw.TextStyle(fontSize: 10),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 30),

            // Professional Summary
            if (personalInfo.professionalSummary.isNotEmpty) ...[
              pw.Text(
                personalInfo.professionalSummary.length > 500
                    ? personalInfo.professionalSummary.substring(0, 500)
                    : personalInfo.professionalSummary,
                style: pw.TextStyle(fontSize: 12, font: ttf),
                textAlign: pw.TextAlign.justify,
              ),
              pw.SizedBox(height: 20),
            ],

            // Experience Section
            if (experiences.any(
              (exp) =>
                  exp.jobTitle.isNotEmpty ||
                  exp.company.isNotEmpty ||
                  exp.startDate.isNotEmpty,
            )) ...[
              _buildPortfolioSectionTitle("EXPERIENCE", backgroundColor),
              pw.SizedBox(height: 10),
              ...experiences.map((exp) {
                String location = exp.company.isNotEmpty ? exp.company : '';
                if (exp.website?.isNotEmpty ?? false) {
                  location = location.isNotEmpty
                      ? '$location | ${exp.website}'
                      : (exp.website ?? '');
                }
                return _buildPortfolioJobEntry(
                  title: exp.jobTitle.isNotEmpty ? exp.jobTitle : '',
                  location: location,
                  date:
                      '${exp.startDate}${exp.endDate.isNotEmpty ? '-${exp.endDate}' : ''}',
                  description: exp.description.isNotEmpty
                      ? exp.description
                      : '',
                  font: ttf,
                  fontBold: ttfBold,
                );
              }),
              pw.SizedBox(height: 15),
            ],

            // Core Skills
            if (skills.any((skill) => skill.isNotEmpty)) ...[
              _buildPortfolioSectionTitle("CORE SKILLS", backgroundColor),
              pw.SizedBox(height: 10),
              ..._buildPortfolioSkillsByCategory(
                skills: skills,
                font: ttf,
                fontBold: ttfBold,
                accentColor: accentColor,
              ),
              pw.SizedBox(height: 15),
            ],

            // Education
            if (education.any(
              (edu) =>
                  edu.degree.isNotEmpty ||
                  edu.school.isNotEmpty ||
                  edu.graduationDate.isNotEmpty,
            )) ...[
              _buildPortfolioSectionTitle("EDUCATION", backgroundColor),
              pw.SizedBox(height: 10),
              ...education
                  .where(
                    (edu) =>
                        edu.degree.isNotEmpty ||
                        edu.school.isNotEmpty ||
                        edu.graduationDate.isNotEmpty,
                  )
                  .map((edu) {
                    String detail = edu.description.isNotEmpty
                        ? edu.description
                        : edu.fieldOfStudy.isNotEmpty
                        ? edu.fieldOfStudy
                        : '';
                    if (edu.gpa.isNotEmpty) {
                      detail = detail.isNotEmpty
                          ? '$detail - GPA: ${edu.gpa}'
                          : 'GPA: ${edu.gpa}';
                    }
                    return _buildPortfolioEduEntry(
                      school: edu.degree.isNotEmpty ? edu.degree : '',
                      location: edu.school.isNotEmpty ? edu.school : '',
                      date: edu.graduationDate,
                      detail: detail,
                      location2: edu.location.isNotEmpty ? edu.location : '',
                      font: ttf,
                      fontBold: ttfBold,
                    );
                  }),
              pw.SizedBox(height: 15),
            ],

            // Projects
            if (projects.any(
              (project) =>
                  project.name.isNotEmpty || project.description.isNotEmpty,
            )) ...[
              _buildPortfolioSectionTitle("PROJECTS", backgroundColor),
              pw.SizedBox(height: 10),

              // Mobile Applications subheading
              pw.Text(
                "Mobile Applications",
                style: pw.TextStyle(
                  fontSize: 14,
                  font: ttfBold,
                  color: PdfColors.grey500,
                ),
              ),
              pw.SizedBox(height: 10),

              ...projects
                  .where(
                    (project) =>
                        project.name.isNotEmpty ||
                        project.description.isNotEmpty,
                  )
                  .map((project) {
                    final techs = (project.technologies ?? []).join(', ');
                    final type = techs.isNotEmpty
                        ? techs
                        : 'Mobile Application';
                    return _buildPortfolioProjectEntry(
                      title: project.name.isNotEmpty ? project.name : '',
                      type: type,
                      description: project.description.isNotEmpty
                          ? project.description
                          : '',
                      link: project.link ?? '',
                      date:
                          '${project.startDate ?? ''}${(project.endDate ?? '').isNotEmpty ? '-${project.endDate}' : ''}',
                      font: ttf,
                      fontBold: ttfBold,
                    );
                  }),
              pw.SizedBox(height: 15),
            ],

            // Certifications
            if (certifications.any(
              (cert) => cert.name.isNotEmpty || cert.organization.isNotEmpty,
            )) ...[
              _buildPortfolioSectionTitle("CERTIFICATIONS", backgroundColor),
              pw.SizedBox(height: 10),
              ...certifications
                  .where(
                    (cert) =>
                        cert.name.isNotEmpty || cert.organization.isNotEmpty,
                  )
                  .map((cert) {
                    return _buildPortfolioCertEntry(
                      name: cert.name.isNotEmpty ? cert.name : '',
                      organization: cert.organization.isNotEmpty
                          ? cert.organization
                          : '',
                      date: cert.issueDate,
                      expiryDate: cert.expiryDate ?? '',
                      credentialId: cert.credentialId ?? '',
                      link: cert.link ?? '',
                      font: ttf,
                      fontBold: ttfBold,
                    );
                  }),
              pw.SizedBox(height: 15),
            ],

            // Hobbies/Interests
            if (hobbies.any((hobby) => hobby.isNotEmpty)) ...[
              _buildPortfolioSectionTitle(
                "INTERESTS & HOBBIES",
                backgroundColor,
              ),
              pw.SizedBox(height: 10),
              pw.Wrap(
                spacing: 8,
                runSpacing: 4,
                children: hobbies.map((hobby) {
                  return pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: pw.BoxDecoration(
                      color: backgroundColor,
                      borderRadius: pw.BorderRadius.circular(12),
                    ),
                    child: pw.Text(
                      hobby.length > 20 ? hobby.substring(0, 20) : hobby,
                      style: pw.TextStyle(fontSize: 10, font: ttf),
                    ),
                  );
                }).toList(),
              ),
              pw.SizedBox(height: 15),
            ],
          ];
        },
      ),
    );
  }

  // Helper method to build contact string
  static String _buildPortfolioContactString(PersonalInfo personalInfo) {
    List<String> contacts = [];

    if (personalInfo.phone.isNotEmpty) {
      contacts.add(
        personalInfo.phone.substring(
          0,
          personalInfo.phone.length > 15 ? 15 : personalInfo.phone.length,
        ),
      );
    }
    if (personalInfo.email.isNotEmpty) {
      contacts.add(
        personalInfo.email.substring(
          0,
          personalInfo.email.length > 150 ? 150 : personalInfo.email.length,
        ),
      );
    }
    if (personalInfo.linkedIn.isNotEmpty) {
      contacts.add(
        personalInfo.linkedIn.substring(
          0,
          personalInfo.linkedIn.length > 50 ? 50 : personalInfo.linkedIn.length,
        ),
      );
    }
    if (personalInfo.location.isNotEmpty) {
      contacts.add(
        personalInfo.location.substring(
          0,
          personalInfo.location.length > 30 ? 30 : personalInfo.location.length,
        ),
      );
    }
    if (personalInfo.website.isNotEmpty) {
      contacts.add(
        personalInfo.website.substring(
          0,
          personalInfo.website.length > 50 ? 50 : personalInfo.website.length,
        ),
      );
    }

    return contacts.join(' • ');
  }

  // Helper method for section title
  static pw.Widget _buildPortfolioSectionTitle(
    String title,
    PdfColor backgroundColor,
  ) {
    return pw.Container(
      color: backgroundColor,
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 12,
          font: pw.Font.courierBold(),
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.black,
        ),
      ),
    );
  }

  // Helper method to build skills by category
  static List<pw.Widget> _buildPortfolioSkillsByCategory({
    required List<String> skills,
    required pw.Font font,
    required pw.Font fontBold,
    required PdfColor accentColor,
  }) {
    // Group skills by categories based on keywords
    final Map<String, List<String>> categorizedSkills = {};

    for (var skill in skills) {
      String category = _getPortfolioSkillCategory(skill);
      if (!categorizedSkills.containsKey(category)) {
        categorizedSkills[category] = [];
      }
      categorizedSkills[category]!.add(skill);
    }

    List<pw.Widget> result = [];
    categorizedSkills.forEach((category, items) {
      result.add(
        _buildPortfolioSkillsCategory(
          category: category,
          items: items,
          font: font,
          fontBold: fontBold,
          accentColor: accentColor,
        ),
      );
    });

    return result;
  }

  // Helper method to get skill category
  static String _getPortfolioSkillCategory(String skill) {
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

  // Helper method for skills category
  static pw.Widget _buildPortfolioSkillsCategory({
    required String category,
    required List<String> items,
    required pw.Font font,
    required pw.Font fontBold,
    required PdfColor accentColor,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            category,
            style: pw.TextStyle(
              fontSize: 14,
              font: fontBold,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Wrap(
            spacing: 8,
            runSpacing: 4,
            children: items.map((item) {
              return pw.Container(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: pw.BoxDecoration(
                  // Use pre-blended solid colors so PDF viewers that ignore alpha
                  // still show a light red background and a visible border.
                  color: PdfColor.fromHex(
                    '#F6EBEC',
                  ), // ~10% of #A2383F over white
                  borderRadius: pw.BorderRadius.circular(12),
                  border: pw.Border.all(
                    color: PdfColor.fromHex(
                      '#E3C3C5',
                    ), // ~30% of #A2383F over white
                    width: 1.0,
                  ),
                ),
                child: pw.Text(
                  item.length > 30 ? item.substring(0, 30) : item,
                  style: pw.TextStyle(
                    fontSize: 11,
                    font: font,
                    color: accentColor,
                  ),
                ),
              );
            }).toList(),
          ),
          pw.SizedBox(height: 12),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for job entry
  static pw.Widget _buildPortfolioJobEntry({
    required String title,
    required String location,
    required String date,
    required String description,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(height: 5),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                pw.Text(
                  date,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: font,
                    color: PdfColors.grey,
                  ),
                ),
            ],
          ),
          if (location.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(location, style: pw.TextStyle(fontSize: 11, font: font)),
          ],
          pw.SizedBox(height: 9),
          pw.Text(
            description,
            style: pw.TextStyle(fontSize: 10, font: font, lineSpacing: 2.5),
          ),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for education entry
  static pw.Widget _buildPortfolioEduEntry({
    required String school,
    required String location,
    required String date,
    required String detail,
    String location2 = '',
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(height: 5),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  school,
                  style: pw.TextStyle(
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                pw.Text(
                  date,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: font,
                    color: PdfColors.grey,
                  ),
                ),
            ],
          ),
          pw.SizedBox(height: 2),
          if (location.isNotEmpty || location2.isNotEmpty)
            pw.Text(
              '$location${location.isNotEmpty && location2.isNotEmpty ? ' - ' : ''}$location2',
              style: pw.TextStyle(
                fontSize: 11,
                font: font,
                color: PdfColors.grey700,
              ),
            ),
          pw.SizedBox(height: 3),
          if (detail.isNotEmpty)
            pw.Text(detail, style: pw.TextStyle(fontSize: 10, font: font)),
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for project entry
  static pw.Widget _buildPortfolioProjectEntry({
    required String title,
    required String type,
    required String description,
    required String link,
    required String date,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(height: 5),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                pw.Text(
                  date,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: font,
                    color: PdfColors.grey,
                  ),
                ),
            ],
          ),
          if (type.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              type,
              style: pw.TextStyle(
                fontSize: 10,
                font: font,
                color: PdfColors.grey,
                fontStyle: pw.FontStyle.italic,
              ),
            ),
          ],
          pw.SizedBox(height: 4),
          if (description.isNotEmpty)
            pw.Text(
              description,
              style: pw.TextStyle(fontSize: 10, font: font, lineSpacing: 2.5),
            ),
          if (link.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(link, style: pw.TextStyle(fontSize: 10, font: font)),
          ],
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // Helper method for certification entry
  static pw.Widget _buildPortfolioCertEntry({
    required String name,
    required String organization,
    required String date,
    required String expiryDate,
    required String credentialId,
    required String link,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  name,
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: fontBold,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              if (date.isNotEmpty)
                pw.Text(
                  '$date${expiryDate.isNotEmpty ? '-$expiryDate' : ''}',
                  style: pw.TextStyle(
                    fontSize: 10,
                    font: font,
                    color: PdfColors.grey,
                  ),
                ),
            ],
          ),
          if (organization.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              organization,
              style: pw.TextStyle(
                fontSize: 11,
                font: font,
                color: PdfColors.grey700,
              ),
            ),
          ],
          if (credentialId.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              'Credential ID: $credentialId',
              style: pw.TextStyle(fontSize: 11, font: font),
            ),
          ],
          if (link.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(link, style: pw.TextStyle(fontSize: 11, font: font)),
          ],
          pw.SizedBox(height: 8),
          pw.Divider(height: 1, color: PdfColors.grey300),
        ],
      ),
    );
  }

  // ========== CERTIFICATION PDF ENTRIES ==========
  static List<pw.Widget> _buildCertificationPdfEntries(
    List<Certification> certifications,
  ) {
    return certifications.map((cert) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (cert.name.isNotEmpty ||
              cert.organization.isNotEmpty ||
              (cert.issueDate.isNotEmpty ?? false))
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 0),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      '${cert.name.isNotEmpty ? cert.name : ''}${cert.name.isNotEmpty && cert.organization.isNotEmpty ? ', ' : ''}${cert.organization.isNotEmpty ? cert.organization : ''}',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.Flexible(
                    child: pw.Text(
                      cert.issueDate ?? '',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        fontWeight: pw.FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          if ((cert.expiryDate?.isNotEmpty ?? false) ||
              (cert.credentialId?.isNotEmpty ?? false))
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 3),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      '${(cert.expiryDate?.isNotEmpty ?? false) ? cert.expiryDate! : ''}${(cert.expiryDate?.isNotEmpty ?? false) && (cert.credentialId?.isNotEmpty ?? false) ? ', ' : ''}${(cert.credentialId?.isNotEmpty ?? false) ? cert.credentialId! : ''}',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.Flexible(
                    child: pw.Text(
                      "",
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        fontWeight: pw.FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          if (cert.link != null && cert.link!.isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 3),
              child: pw.Text(
                'Link: ${cert.link}',
                style: pw.TextStyle(
                  color: PdfColors.black,
                  fontSize: 7,
                  fontWeight: pw.FontWeight.normal,
                ),
              ),
            ),

          pw.SizedBox(height: 8),
        ],
      );
    }).toList();
  }

  // ========== HOBBIES PDF CONTENT ==========
  static pw.Widget _buildHobbiesPdfContent(List<String> hobbies) {
    final dotColor = PdfColor.fromHex('#384c41');
    if (hobbies.isEmpty) return pw.Container();

    // split into 3 columns like skills
    final int perCol = (hobbies.length / 3).ceil();
    final List<List<String>> cols = [[], [], []];
    for (var i = 0; i < hobbies.length; i++) {
      cols[(i / perCol).floor().clamp(0, 2)].add(hobbies[i]);
    }

    pw.Column makeColumn(List<String> items) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: items
            .map(
              (it) => pw.Padding(
                padding: const pw.EdgeInsets.only(top: 2),
                child: pw.Row(
                  children: [
                    pw.Container(
                      width: 3,
                      height: 3,
                      decoration: pw.BoxDecoration(
                        color: dotColor,
                        shape: pw.BoxShape.circle,
                      ),
                    ),
                    pw.SizedBox(width: 4),
                    pw.Text(it, style: const pw.TextStyle(fontSize: 7)),
                  ],
                ),
              ),
            )
            .toList(),
      );
    }

    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(child: makeColumn(cols[0])),
        pw.SizedBox(width: 8),
        pw.Expanded(child: makeColumn(cols[1])),
        pw.SizedBox(width: 8),
        pw.Expanded(child: makeColumn(cols[2])),
      ],
    );
  }

  // ========== PROJECTS PDF ENTRIES ==========
  static List<pw.Widget> _buildProjectsPdfEntries(List<Project> projects) {
    return projects.map((project) {
      return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (project.name.isNotEmpty ||
              (project.startDate?.isNotEmpty ?? false))
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 0),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      project.name,
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 6),
                  pw.Flexible(
                    child: pw.Text(
                      project.startDate ?? '',
                      style: pw.TextStyle(fontSize: 8),
                    ),
                  ),
                ],
              ),
            ),

          if (project.description.isNotEmpty ||
              (project.endDate?.isNotEmpty ?? false))
            pw.Padding(
              padding: pw.EdgeInsets.only(
                top:
                    project.name.isNotEmpty ||
                        (project.startDate?.isNotEmpty ?? false)
                    ? 3
                    : 12,
              ),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      project.description,
                      softWrap: true,
                      style: pw.TextStyle(color: PdfColors.black, fontSize: 8),
                    ),
                  ),
                  pw.SizedBox(width: 6),
                  pw.Flexible(
                    child: pw.Text(
                      project.endDate ?? '',
                      style: pw.TextStyle(fontSize: 8),
                    ),
                  ),
                ],
              ),
            ),

          if (project.technologies.isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 3),
              child: pw.Text(
                project.technologies.join(', '),
                style: pw.TextStyle(fontSize: 8),
              ),
            ),

          pw.SizedBox(height: 8),
        ],
      );
    }).toList();
  }
}
