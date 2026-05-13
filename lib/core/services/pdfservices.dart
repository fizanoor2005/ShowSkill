
import 'package:showskill/core/models/resume_model.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfService {
  // Generate PDF with exact template design
  static Future<List<int>> generateResumePDF({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required int selectedTemplateIndex,
  }) async {
    final pdf = pw.Document();

    // Add page based on template index
    if (selectedTemplateIndex == 0) {
      // Card 1 - Creative Design
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return _buildCard1ExactDesign(
              personalInfo: personalInfo,
              experiences: experiences,
              education: education,
              skills: skills,
            );
          },
        ),
      );
    } else if (selectedTemplateIndex == 4) {
      // Card 5 - Simple Format
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return _buildCard5ExactDesign(
              personalInfo: personalInfo,
              experiences: experiences,
              education: education,
              skills: skills,
            );
          },
        ),
      );
    } else {
      // Default to Simple format for other templates
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return _buildCard5ExactDesign(
              personalInfo: personalInfo,
              experiences: experiences,
              education: education,
              skills: skills,
            );
          },
        ),
      );
    }

    return await pdf.save();
  }

  // ========== CARD 1 EXACT DESIGN (CREATIVE) ==========
  static pw.Widget _buildCard1ExactDesign({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
  }) {
    return pw.Container(
      width: double.infinity,
      padding: pw.EdgeInsets.all(20),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Header Section - EXACT COPY OF CARD 1
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // Left side - Text content
              pw.Expanded(
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Name
                    pw.Text(
                      personalInfo.fullName.isNotEmpty
                          ? personalInfo.fullName.toUpperCase()
                          : 'YOUR NAME',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 22,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 2),

                    // Job Title
                    pw.Text(
                      personalInfo.professionalSummary.isNotEmpty
                          ? personalInfo.professionalSummary
                          : 'Your Professional Title',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontSize: 8,
                        fontStyle: pw.FontStyle.italic,
                      ),
                    ),
                    pw.SizedBox(height: 6),

                    // Contact Info
                    pw.Row(
                      children: [
                        _buildSmallBullet(PdfColors.black),
                        pw.Text(
                          ' ${personalInfo.phone.isNotEmpty ? personalInfo.phone : '+92 XXX XXXXXXX'}',
                          style: pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 8,
                          ),
                        ),
                        pw.SizedBox(width: 8),
                        _buildSmallBullet(PdfColors.black),
                        pw.Text(
                          ' ${personalInfo.email.isNotEmpty ? personalInfo.email : 'your.email@example.com'}',
                          style: pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 8,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 6),
                    pw.Row(
                      children: [
                        pw.SizedBox(width: 8),
                        _buildSmallBullet(PdfColors.black),
                        pw.Text(
                          ' ${personalInfo.linkedIn.isNotEmpty ? personalInfo.linkedIn : 'LinkedIn/your-profile'}',
                          style: pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 8,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Right side - Profile Image (Circle)
              pw.Container(
                width: 80,
                height: 80,
                decoration: pw.BoxDecoration(
                  color: PdfColors.black,
                  shape: pw.BoxShape.circle,
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 20),

          // OBJECTIVE SECTION
          _buildCard1SectionTitle('OBJECTIVE'),
          pw.SizedBox(height: 8),
          pw.Text(
            personalInfo.professionalSummary.isNotEmpty
                ? personalInfo.professionalSummary
                : 'Your professional summary goes here...',
            style: pw.TextStyle(fontSize: 8, height: 1.4),
          ),

          pw.SizedBox(height: 16),

          // WORK EXPERIENCE SECTION
          if (experiences.isNotEmpty) ...[
            _buildCard1SectionTitle('WORK EXPERIENCE'),
            pw.SizedBox(height: 8),
            for (final exp in experiences) _buildCard1ExperienceItem(exp),
            pw.SizedBox(height: 16),
          ],

          // EDUCATION SECTION
          if (education.isNotEmpty) ...[
            _buildCard1SectionTitle('EDUCATION'),
            pw.SizedBox(height: 8),
            for (final edu in education) _buildCard1EducationItem(edu),
            pw.SizedBox(height: 16),
          ],

          // SKILLS SECTION
          if (skills.isNotEmpty) ...[
            _buildCard1SectionTitle('SKILLS'),
            pw.SizedBox(height: 8),
            _buildCard1SkillsSection(skills),
          ],
        ],
      ),
    );
  }

  // Card 1 Section Title
  static pw.Widget _buildCard1SectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            color: PdfColor.fromHex('#384c41'),
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 3),
        pw.Divider(color: PdfColor.fromHex('#384c41'), thickness: 1, height: 0),
      ],
    );
  }

  // Card 1 Experience Item
  static pw.Widget _buildCard1ExperienceItem(Experience exp) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                '${exp.jobTitle.isNotEmpty ? exp.jobTitle : 'Job Title'},',
                style: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(width: 100),
              pw.Text(
                '${exp.startDate.isNotEmpty ? exp.startDate : 'Start'} - ${exp.endDate.isNotEmpty ? exp.endDate : 'Present'}',
                style: pw.TextStyle(fontSize: 8),
              ),
            ],
          ),
          pw.Text(
            exp.company.isNotEmpty ? exp.company : 'Company Name',
            style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic),
          ),
          if (exp.description.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              exp.description,
              style: pw.TextStyle(fontSize: 8, height: 1.3),
            ),
          ],
        ],
      ),
    );
  }

  // Card 1 Education Item
  static pw.Widget _buildCard1EducationItem(Education edu) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                '${edu.degree.isNotEmpty ? edu.degree : 'Degree'},',
                style: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                edu.graduationDate.isNotEmpty
                    ? edu.graduationDate
                    : 'Graduation Date',
                style: pw.TextStyle(fontSize: 8),
              ),
            ],
          ),
          pw.Text(
            edu.school.isNotEmpty ? edu.school : 'School Name',
            style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic),
          ),
        ],
      ),
    );
  }

  // Card 1 Skills Section
  static pw.Widget _buildCard1SkillsSection(List<String> skills) {
    final validSkills = skills
        .where((skill) => skill.trim().isNotEmpty)
        .toList();
    if (validSkills.isEmpty) return pw.SizedBox();

    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < validSkills.length; i += 3)
                if (i < validSkills.length)
                  _buildCard1SkillItem(validSkills[i]),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              for (int i = 1; i < validSkills.length; i += 3)
                if (i < validSkills.length)
                  _buildCard1SkillItem(validSkills[i]),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              for (int i = 2; i < validSkills.length; i += 3)
                if (i < validSkills.length)
                  _buildCard1SkillItem(validSkills[i]),
            ],
          ),
        ),
      ],
    );
  }

  // Card 1 Skill Item
  static pw.Widget _buildCard1SkillItem(String skill) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _buildSmallBullet(PdfColor.fromHex('#384c41')),
          pw.SizedBox(width: 6),
          pw.Text(skill, style: pw.TextStyle(fontSize: 7)),
        ],
      ),
    );
  }

  // ========== CARD 5 EXACT DESIGN (SIMPLE) ==========
  static pw.Widget _buildCard5ExactDesign({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
  }) {
    return pw.Container(
      width: double.infinity,
      child: pw.Column(
        children: [
          // Header Section - EXACT COPY OF CARD 5
          pw.Container(
            height: 150,
            width: double.infinity,
            color: PdfColor.fromHex('#A52C4A'),
            child: pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                // Profile Circle
                pw.Container(
                  width: 50,
                  height: 50,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    shape: pw.BoxShape.circle,
                  ),
                ),
                pw.SizedBox(height: 4),

                // Name
                pw.Text(
                  personalInfo.fullName.isNotEmpty
                      ? personalInfo.fullName.toUpperCase()
                      : 'YOUR NAME',
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),

                // Job Title
                pw.Text(
                  personalInfo.professionalSummary.isNotEmpty
                      ? personalInfo.professionalSummary
                      : 'Your Professional Title',
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 10,
                    fontStyle: pw.FontStyle.italic,
                  ),
                ),
                pw.SizedBox(height: 4),

                // Contact Info
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    _buildSmallBullet(PdfColors.white),
                    pw.Text(
                      ' ${personalInfo.phone.isNotEmpty ? personalInfo.phone : '+92 XXX XXXXXXX'}',
                      style: pw.TextStyle(color: PdfColors.white, fontSize: 8),
                    ),
                    pw.SizedBox(width: 10),
                    _buildSmallBullet(PdfColors.white),
                    pw.Text(
                      ' ${personalInfo.linkedIn.isNotEmpty ? personalInfo.linkedIn : 'LinkedIn/your-profile'}',
                      style: pw.TextStyle(color: PdfColors.white, fontSize: 8),
                    ),
                  ],
                ),
                pw.SizedBox(height: 2),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    _buildSmallBullet(PdfColors.white),
                    pw.Text(
                      ' ${personalInfo.email.isNotEmpty ? personalInfo.email : 'your.email@example.com'}',
                      style: pw.TextStyle(color: PdfColors.white, fontSize: 8),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Content Section
          pw.Padding(
            padding: pw.EdgeInsets.all(12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // OBJECTIVE SECTION
                _buildCard5SectionTitle('OBJECTIVE'),
                pw.SizedBox(height: 8),
                pw.Text(
                  personalInfo.professionalSummary.isNotEmpty
                      ? personalInfo.professionalSummary
                      : 'Your professional summary goes here...',
                  style: pw.TextStyle(fontSize: 8, height: 1.4),
                ),

                pw.SizedBox(height: 16),

                // WORK EXPERIENCE SECTION
                if (experiences.isNotEmpty) ...[
                  _buildCard5SectionTitle('WORK EXPERIENCE'),
                  pw.SizedBox(height: 8),
                  for (final exp in experiences) _buildCard5ExperienceItem(exp),
                  pw.SizedBox(height: 16),
                ],

                // EDUCATION SECTION
                if (education.isNotEmpty) ...[
                  _buildCard5SectionTitle('EDUCATION'),
                  pw.SizedBox(height: 8),
                  for (final edu in education) _buildCard5EducationItem(edu),
                  pw.SizedBox(height: 16),
                ],

                // SKILLS SECTION
                if (skills.isNotEmpty) ...[
                  _buildCard5SectionTitle('SKILLS'),
                  pw.SizedBox(height: 8),
                  _buildCard5SkillsSection(skills),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Card 5 Section Title
  static pw.Widget _buildCard5SectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            color: PdfColor.fromHex('#A52C4A'),
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 3),
        pw.Divider(color: PdfColor.fromHex('#A52C4A'), thickness: 1, height: 0),
      ],
    );
  }

  // Card 5 Experience Item
  static pw.Widget _buildCard5ExperienceItem(Experience exp) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                '${exp.jobTitle.isNotEmpty ? exp.jobTitle : 'Job Title'},',
                style: pw.TextStyle(
                  fontSize: 9,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(width: 80),
              pw.Text(
                '${exp.startDate.isNotEmpty ? exp.startDate : 'Start'} - ${exp.endDate.isNotEmpty ? exp.endDate : 'Present'}',
                style: pw.TextStyle(fontSize: 8),
              ),
            ],
          ),
          pw.Text(
            exp.company.isNotEmpty ? exp.company : 'Company Name',
            style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic),
          ),
          if (exp.description.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              exp.description,
              style: pw.TextStyle(fontSize: 7, height: 1.3),
            ),
          ],
        ],
      ),
    );
  }

  // Card 5 Education Item
  static pw.Widget _buildCard5EducationItem(Education edu) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                '${edu.degree.isNotEmpty ? edu.degree : 'Degree'},',
                style: pw.TextStyle(
                  fontSize: 9,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                edu.graduationDate.isNotEmpty
                    ? edu.graduationDate
                    : 'Graduation Date',
                style: pw.TextStyle(fontSize: 9),
              ),
            ],
          ),
          pw.Text(
            edu.school.isNotEmpty ? edu.school : 'School Name',
            style: pw.TextStyle(fontSize: 8, fontStyle: pw.FontStyle.italic),
          ),
        ],
      ),
    );
  }

  // Card 5 Skills Section
  static pw.Widget _buildCard5SkillsSection(List<String> skills) {
    final validSkills = skills
        .where((skill) => skill.trim().isNotEmpty)
        .toList();
    if (validSkills.isEmpty) return pw.SizedBox();

    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < validSkills.length; i += 3)
                if (i < validSkills.length)
                  _buildCard5SkillItem(validSkills[i]),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              for (int i = 1; i < validSkills.length; i += 3)
                if (i < validSkills.length)
                  _buildCard5SkillItem(validSkills[i]),
            ],
          ),
        ),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              for (int i = 2; i < validSkills.length; i += 3)
                if (i < validSkills.length)
                  _buildCard5SkillItem(validSkills[i]),
            ],
          ),
        ),
      ],
    );
  }

  // Card 5 Skill Item
  static pw.Widget _buildCard5SkillItem(String skill) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 4),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _buildSmallBullet(PdfColor.fromHex('#A52C4A')),
          pw.SizedBox(width: 6),
          pw.Text(skill, style: pw.TextStyle(fontSize: 8)),
        ],
      ),
    );
  }

  // Helper method for bullet points
  static pw.Widget _buildSmallBullet(PdfColor color) {
    return pw.Container(
      width: 3,
      height: 3,
      decoration: pw.BoxDecoration(color: color, shape: pw.BoxShape.circle),
    );
  }
}
