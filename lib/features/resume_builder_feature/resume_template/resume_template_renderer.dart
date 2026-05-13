import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:showskill/core/models/resume_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Character limit constants — matches CreativeTemplate exactly
// ─────────────────────────────────────────────────────────────────────────────
const int _kNameLen        = 30;
const int _kRoleLen        = 60;
const int _kSummaryLen     = 500;
const int _kJobTitleLen    = 50;
const int _kCompanyLen     = 50;
const int _kLocationLen    = 50;
const int _kDegreeLen      = 50;
const int _kSchoolLen      = 50;
const int _kDescLineLen    = 200;
const int _kProjectNameLen = 50;
const int _kCertNameLen    = 30;
const int _kCertOrgLen     = 30;
const int _kSkillItemLen   = 20;
const int _kTechsLen       = 100;
const int _kLinkLen        = 50;

String _cap(String s, int max) =>
    s.length <= max ? s : s.substring(0, max);

class ResumeTemplateMeta {
  final int id;
  final String name;
  final Color accentColor;

  const ResumeTemplateMeta({
    required this.id,
    required this.name,
    required this.accentColor,
  });
}

class ResumeTemplateRenderer {
  static const double pageWidth  = 595;
  static const double pageHeight = 842;

  static const Map<int, ResumeTemplateMeta> _templates = {
    1:  ResumeTemplateMeta(id: 1,  name: 'Executive Violet', accentColor: Color(0xff8055a2)),
    2:  ResumeTemplateMeta(id: 2,  name: 'Summit Blue',      accentColor: Color(0xff3f63ad)),
    3:  ResumeTemplateMeta(id: 3,  name: 'Metro Minimal',    accentColor: Color(0xff333333)),
    4:  ResumeTemplateMeta(id: 4,  name: 'Heritage Ledger',  accentColor: Color(0xff444444)),
    5:  ResumeTemplateMeta(id: 5,  name: 'Copper Horizon',   accentColor: Color(0xffba4b2f)),
    6:  ResumeTemplateMeta(id: 6,  name: 'Studio Azure',     accentColor: Color(0xff1d4ed8)),
    7:  ResumeTemplateMeta(id: 7,  name: 'Classic Serif',    accentColor: Color(0xff1f3f74)),
    8:  ResumeTemplateMeta(id: 8,  name: 'Finance Grid',     accentColor: Color(0xff1e3a8a)),
    9:  ResumeTemplateMeta(id: 9,  name: 'Research Line',    accentColor: Color(0xff278067)),
    10: ResumeTemplateMeta(id: 10, name: 'Monochrome Pro',   accentColor: Color(0xff111111)),
  };

  static ResumeTemplateMeta metaFor(int templateId) =>
      _templates[templateId] ?? _templates[1]!;

  static String templateName(int templateId) => metaFor(templateId).name;

  static Widget buildPreview({
    required int templateId,
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    required List<String> hobbies,
    bool fillWithSampleData = true,
  }) {
    final meta = metaFor(templateId);
    final vm = _ResumeTemplateVm.fromData(
      templateId:         templateId,
      personalInfo:       personalInfo,
      experiences:        experiences,
      education:          education,
      skills:             skills,
      projects:           projects,
      certifications:     certifications,
      hobbies:            hobbies,
      fillWithSampleData: fillWithSampleData,
      preserveFullText:   true,
    );

    switch (meta.id) {
      case 1:  return _buildTemplateOne(meta, vm);
      case 2:  return _buildTemplateTwo(meta, vm);
      case 3:  return _buildTemplateThree(meta, vm);
      case 4:  return _buildTemplateFour(meta, vm);
      case 5:  return _buildTemplateFive(meta, vm);
      case 6:  return _buildTemplateSix(meta, vm);
      case 7:  return _buildTemplateSeven(meta, vm);
      case 8:  return _buildTemplateEight(meta, vm);
      case 9:  return _buildTemplateNine(meta, vm);
      case 10: return _buildTemplateTen(meta, vm);
      default: return _buildTemplateOne(meta, vm);
    }
  }

  static Future<Uint8List> generatePdfBytes({
    required int templateId,
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    required List<String> hobbies,
  }) async {
    final meta = metaFor(templateId);
    final vm = _ResumeTemplateVm.fromData(
      templateId:         templateId,
      personalInfo:       personalInfo,
      experiences:        experiences,
      education:          education,
      skills:             skills,
      projects:           projects,
      certifications:     certifications,
      hobbies:            hobbies,
      fillWithSampleData: false,
      preserveFullText:   false,
    );
    final pdf = pw.Document();

    switch (meta.id) {
      case 1:  _addTemplateOnePdf(pdf, meta, vm);   break;
      case 2:  _addTemplateTwoPdf(pdf, meta, vm);   break;
      case 3:  _addTemplateThreePdf(pdf, meta, vm); break;
      case 4:  _addTemplateFourPdf(pdf, meta, vm);  break;
      case 5:  _addTemplateFivePdf(pdf, meta, vm);  break;
      case 6:  _addTemplateSixPdf(pdf, meta, vm);   break;
      case 7:  _addTemplateSevenPdf(pdf, meta, vm); break;
      case 8:  _addTemplateEightPdf(pdf, meta, vm); break;
      case 9:  _addTemplateNinePdf(pdf, meta, vm);  break;
      case 10: _addTemplateTenPdf(pdf, meta, vm);   break;
      default: _addTemplateOnePdf(pdf, meta, vm);   break;
    }

    return pdf.save();
  }

  // ── Shared Flutter helpers ─────────────────────────────────────────────────

  static Widget _page({required EdgeInsets padding, required Widget child}) {
    return Container(
      width: pageWidth,
      constraints: const BoxConstraints(minHeight: pageHeight),
      color: Colors.white,
      padding: padding,
      child: child,
    );
  }

  static Widget _sectionTitle(
    String title,
    Color color, {
    bool italic = false,
    double fontSize = 10,
    double bottomSpacing = 8,
    bool divider = false,
    Color? dividerColor,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              fontStyle: italic ? FontStyle.italic : FontStyle.normal,
              letterSpacing: 0.2,
            ),
          ),
          if (divider) ...[
            const SizedBox(height: 5),
            Divider(
              color: dividerColor ?? color.withOpacity(0.45),
              thickness: 0.8,
              height: 0,
            ),
          ],
        ],
      ),
    );
  }

  static Widget _bulletLine(
    String text, {
    Color color = Colors.black,
    double fontSize = 8,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    if (text.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 3.5,
            height: 3.5,
            margin: const EdgeInsets.only(top: 4.5, left: 2),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.black,
                fontSize: fontSize,
                height: 1.3,
                fontWeight: fontWeight,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _labeledRow(
    _ResumeLabeledValue item, {
    required double labelSize,
    required double valueSize,
    bool leadingBullet = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leadingBullet) ...[
            Container(
              width: 3,
              height: 3,
              margin: const EdgeInsets.only(top: 4),
              decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            '${item.label}: ',
            style: TextStyle(fontSize: labelSize, fontWeight: FontWeight.w700, color: Colors.black),
          ),
          Expanded(
            child: Text(
              item.value,
              style: TextStyle(fontSize: valueSize, color: Colors.black, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSummarySection(
    _ResumeTemplateVm vm, {
    required double fontSize,
    Color color = Colors.black,
    TextAlign textAlign = TextAlign.start,
    double height = 1.45,
  }) {
    if (vm.summary.isEmpty) return const SizedBox.shrink();

    if (vm.isSummaryBulletFormat) {
      final bullets = _extractBullets(vm.summary, maxItems: 999, preserveFullText: true);
      if (bullets.length <= 1) {
        return Text(vm.summary, textAlign: textAlign,
            style: TextStyle(color: color, fontSize: fontSize, height: height));
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: bullets.map((b) => _bulletLine(b, fontSize: fontSize, color: color)).toList(),
      );
    }
    return Text(vm.summary, textAlign: textAlign,
        style: TextStyle(color: color, fontSize: fontSize, height: height));
  }

  static Widget _entryWithBullets(
    _ResumeEntry entry, {
    required double titleSize,
    required double subtitleSize,
    required double bodySize,
    Color titleColor = Colors.black,
    Color subtitleColor = Colors.black,
    bool dateOnRight = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  entry.heading,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: titleSize,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
              ),
              if (dateOnRight && entry.date.isNotEmpty)
                Text(
                  entry.date,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: subtitleSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          if (entry.subheading.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(entry.subheading,
                style: TextStyle(color: subtitleColor, fontSize: subtitleSize, height: 1.25)),
          ],
          if (!dateOnRight && entry.date.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(entry.date,
                style: TextStyle(color: Colors.black, fontSize: subtitleSize, height: 1.25)),
          ],
          if (entry.body.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(entry.body,
                style: TextStyle(color: Colors.black, fontSize: bodySize, height: 1.35)),
          ],
          if (entry.bullets.isNotEmpty) ...[
            const SizedBox(height: 4),
            ...entry.bullets.map((b) => _bulletLine(b, fontSize: bodySize)),
          ],
        ],
      ),
    );
  }

  static Widget _inlineContacts(List<String> items, {double fontSize = 8}) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      runSpacing: 6,
      children: items.map((item) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 3, height: 3,
              decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(item, style: TextStyle(fontSize: fontSize, color: Colors.black, height: 1.2)),
        ],
      )).toList(),
    );
  }

  static Widget _skillCategory(
    String title,
    List<String> items, {
    required double titleSize,
    required double bodySize,
    bool bullet = true,
    Color titleColor = Colors.black,
  }) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(color: titleColor, fontSize: titleSize, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          if (bullet)
            ...items.map((item) => _bulletLine(item, fontSize: bodySize))
          else
            ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(item,
                  style: TextStyle(color: Colors.black, fontSize: bodySize, height: 1.3)),
            )),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // FLUTTER TEMPLATE BUILDERS — Templates 1-5
  // NO .take() on experiences, education, projects, certifications
  // ══════════════════════════════════════════════════════════════════════════

  static Widget _buildTemplateOne(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final addInfo = _additionalSkillsAndHobbies(vm);
    return _page(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Column(children: [
          Text(vm.fullName, textAlign: TextAlign.center,
              style: TextStyle(color: meta.accentColor, fontSize: 26, fontWeight: FontWeight.w700)),
          if (vm.role.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(vm.role, textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black, fontSize: 10)),
          ],
          const SizedBox(height: 10),
          _inlineContacts(vm.inlineContacts),
        ])),
        const SizedBox(height: 14),
        if (vm.summary.isNotEmpty) ...[
          const SizedBox(height: 14),
          _sectionTitle('SUMMARY', meta.accentColor, divider: true),
          _buildSummarySection(vm, fontSize: 8.2, height: 1.45),
        ],
        if (vm.experiences.isNotEmpty) ...[
          const SizedBox(height: 14),
          _sectionTitle('WORK EXPERIENCES', meta.accentColor, divider: true),
          ...vm.experiences.map((e) => _entryWithBullets(e, titleSize: 8.4, subtitleSize: 7.6, bodySize: 7.5)),
        ],
        if (vm.education.isNotEmpty) ...[
          const SizedBox(height: 14),
          _sectionTitle('EDUCATION', meta.accentColor, divider: true),
          ...vm.education.map((e) => _entryWithBullets(e, titleSize: 8.2, subtitleSize: 7.4, bodySize: 7.4)),
        ],
        if (vm.projects.isNotEmpty) ...[
          const SizedBox(height: 14),
          _sectionTitle('PROJECTS', meta.accentColor, divider: true),
          ...vm.projects.map((e) => _entryWithBullets(e, titleSize: 8.1, subtitleSize: 7.3, bodySize: 7.3)),
        ],
        if (vm.certifications.isNotEmpty) ...[
          const SizedBox(height: 14),
          _sectionTitle('CERTIFICATIONS', meta.accentColor, divider: true),
          ...vm.certifications.map((e) => _entryWithBullets(e, titleSize: 8.0, subtitleSize: 7.2, bodySize: 7.1)),
        ],
        if (addInfo.isNotEmpty) ...[
          _sectionTitle('ADDITIONAL INFORMATION', meta.accentColor, divider: true),
          ...addInfo.map((item) => _labeledRow(item, labelSize: 7.4, valueSize: 7.4, leadingBullet: true)),
        ],
      ]),
    );
  }

  static Widget _buildTemplateTwo(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    return _page(
      padding: const EdgeInsets.all(24),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          flex: 7,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(vm.fullName,
                style: TextStyle(color: meta.accentColor, fontSize: 24, fontWeight: FontWeight.w700)),
            if (vm.role.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(vm.role,
                  style: const TextStyle(color: Colors.black, fontSize: 9.2, fontWeight: FontWeight.w700)),
            ],
            const SizedBox(height: 6),
            _buildSummarySection(vm, fontSize: 7.6, height: 1.45),
            if (vm.experiences.isNotEmpty) ...[
              const SizedBox(height: 14),
              _sectionTitle('WORK EXPERIENCES', meta.accentColor),
              ...vm.experiences.map((e) => _entryWithBullets(e,
                  titleSize: 7.8, subtitleSize: 7.1, bodySize: 7.0, dateOnRight: false)),
            ],
            if (vm.education.isNotEmpty) ...[
              const SizedBox(height: 8),
              _sectionTitle('EDUCATION', meta.accentColor),
              ...vm.education.map((e) => _entryWithBullets(e,
                  titleSize: 7.8, subtitleSize: 7.1, bodySize: 7.0, dateOnRight: false)),
            ],
            if (vm.projects.isNotEmpty) ...[
              const SizedBox(height: 8),
              _sectionTitle('PROJECTS', meta.accentColor),
              ...vm.projects.map((e) => _entryWithBullets(e,
                  titleSize: 7.5, subtitleSize: 6.9, bodySize: 6.8, dateOnRight: false)),
            ],
          ]),
        ),
        const SizedBox(width: 22),
        SizedBox(
          width: 150,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _sectionTitle('CONTACT', meta.accentColor, fontSize: 10),
            ...vm.contactDetails.take(4).map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text(item.value,
                  style: const TextStyle(color: Colors.black, fontSize: 7.1, height: 1.3)),
            )),
            const SizedBox(height: 16),
            if (vm.skillPrimary.isNotEmpty)
              _skillCategory('SKILLS', vm.skillPrimary,
                  titleSize: 10, bodySize: 7.2, titleColor: meta.accentColor),
            if (vm.skillSecondary.isNotEmpty)
              _skillCategory('TOOLS', vm.skillSecondary,
                  titleSize: 10, bodySize: 7.2, titleColor: meta.accentColor),
            if (vm.certifications.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _sectionTitle('CERTIFICATIONS', meta.accentColor, fontSize: 10, bottomSpacing: 6),
                  ...vm.certifications.map((e) => _entryWithBullets(e,
                      titleSize: 7.0, subtitleSize: 6.6, bodySize: 6.4, dateOnRight: false)),
                ]),
              ),
            _skillCategory('HOBBIES', vm.hobbies,
                titleSize: 10, bodySize: 7.2, titleColor: meta.accentColor),
          ]),
        ),
      ]),
    );
  }

  static Widget _buildTemplateThree(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final allSkills = _allSkills(vm);
    return _page(
      padding: const EdgeInsets.all(28),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Column(children: [
          Text(vm.fullName.toUpperCase(), textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w700, letterSpacing: 0.3)),
          if (vm.role.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(vm.role,
                style: const TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: 8),
          Text(vm.inlineContacts.join('  |  '), textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black, fontSize: 7.5)),
        ])),
        const SizedBox(height: 10),
        Divider(color: Colors.grey.shade400, thickness: 1, height: 0),
        const SizedBox(height: 10),
        if (vm.summary.isNotEmpty) ...[
          _sectionTitle('PROFILE', Colors.black, fontSize: 10),
          _buildSummarySection(vm, fontSize: 7.1, height: 1.45),
          const SizedBox(height: 10),
          Divider(color: Colors.grey.shade400, thickness: 1, height: 0),
          const SizedBox(height: 10),
        ],
        if (vm.experiences.isNotEmpty) ...[
          _sectionTitle('WORK EXPERIENCES', Colors.black, fontSize: 10),
          ...vm.experiences.map((e) => _entryWithBullets(e,
              titleSize: 7.8, subtitleSize: 7.2, bodySize: 7.0, dateOnRight: false)),
          const SizedBox(height: 10),
          Divider(color: Colors.grey.shade400, thickness: 1, height: 0),
          const SizedBox(height: 10),
        ],
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.education.isNotEmpty) ...[
              _sectionTitle('EDUCATION', Colors.black, fontSize: 10),
              ...vm.education.map((e) => _entryWithBullets(e,
                  titleSize: 7.7, subtitleSize: 7.0, bodySize: 6.9, dateOnRight: false)),
              const SizedBox(height: 8),
            ],
            if (vm.projects.isNotEmpty) ...[
              _sectionTitle('PROJECTS', Colors.black, fontSize: 10),
              ...vm.projects.map((e) => _entryWithBullets(e,
                  titleSize: 7.0, subtitleSize: 6.7, bodySize: 6.6, dateOnRight: false)),
              const SizedBox(height: 8),
            ],
            if (vm.certifications.isNotEmpty) ...[
              _sectionTitle('CERTIFICATIONS', Colors.black, fontSize: 10),
              ...vm.certifications.map((e) => _entryWithBullets(e,
                  titleSize: 7.0, subtitleSize: 6.7, bodySize: 6.6, dateOnRight: false)),
            ],
          ])),
          const SizedBox(width: 20),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (allSkills.isNotEmpty)
              _skillCategory('SKILLS', allSkills, titleSize: 10, bodySize: 7.3),
            const SizedBox(height: 8),
            if (vm.hobbies.isNotEmpty)
              _skillCategory('HOBBIES', vm.hobbies, titleSize: 10, bodySize: 7.3),
          ])),
        ]),
      ]),
    );
  }

  static Widget _buildTemplateFour(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final allSkills = _allSkills(vm);
    return _page(
      padding: const EdgeInsets.all(28),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Column(children: [
          Text(vm.fullName, textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black, fontSize: 27, fontWeight: FontWeight.w700)),
          if (vm.role.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(vm.role, style: const TextStyle(color: Colors.black87, fontSize: 10)),
          ],
          const SizedBox(height: 8),
          Text(vm.inlineContacts.join('   |   '), textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black, fontSize: 7.6)),
        ])),
        const SizedBox(height: 6),
        Divider(color: Colors.grey.shade400, thickness: 1, height: 0),
        const SizedBox(height: 10),
        _sectionTitle('ABOUT ME', Colors.black, fontSize: 11),
        _buildSummarySection(vm, fontSize: 7.7, height: 1.45),
        const SizedBox(height: 10),
        Divider(color: Colors.grey.shade400, thickness: 1, height: 0),
        const SizedBox(height: 10),
        _sectionTitle('WORK EXPERIENCES', Colors.black, fontSize: 11),
        ...vm.experiences.map((e) => _entryWithBullets(e,
            titleSize: 7.9, subtitleSize: 7.3, bodySize: 7.2)),
        const SizedBox(height: 8),
        Divider(color: Colors.grey.shade400, thickness: 1, height: 0),
        const SizedBox(height: 10),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.education.isNotEmpty) ...[
              _sectionTitle('EDUCATION', Colors.black, fontSize: 11),
              ...vm.education.map((e) => _entryWithBullets(e,
                  titleSize: 7.9, subtitleSize: 7.3, bodySize: 7.2, dateOnRight: false)),
              const SizedBox(height: 10),
            ],
            if (vm.projects.isNotEmpty) ...[
              _sectionTitle('PROJECTS', Colors.black, fontSize: 11),
              ...vm.projects.map((e) => _entryWithBullets(e,
                  titleSize: 7.2, subtitleSize: 6.8, bodySize: 6.7, dateOnRight: false)),
              const SizedBox(height: 10),
            ],
          ])),
          const SizedBox(width: 20),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (allSkills.isNotEmpty)
              _skillCategory('Skills', allSkills, titleSize: 11, bodySize: 7.4),
            const SizedBox(height: 10),
            if (vm.certifications.isNotEmpty) ...[
              _sectionTitle('Certifications', Colors.black, fontSize: 11),
              ...vm.certifications.map((e) => _entryWithBullets(e,
                  titleSize: 7.1, subtitleSize: 6.8, bodySize: 6.6, dateOnRight: false)),
            ],
          ])),
        ]),
      ]),
    );
  }

  static Widget _buildTemplateFive(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final allSkills = _allSkills(vm);
    return _page(
      padding: const EdgeInsets.all(28),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(vm.fullName,
                style: TextStyle(color: meta.accentColor, fontSize: 22, fontWeight: FontWeight.w700)),
            if (vm.role.isNotEmpty)
              Text(vm.role, style: const TextStyle(color: Colors.black, fontSize: 9)),
          ])),
          SizedBox(
            width: 210,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: vm.contactDetails.take(4).map((item) =>
                    _labeledRow(item, labelSize: 6.8, valueSize: 6.8)).toList()),
          ),
        ]),
        const SizedBox(height: 12),
        _sectionTitle('Professional Summary', Colors.black,
            italic: true, divider: true, bottomSpacing: 0, dividerColor: meta.accentColor),
        const SizedBox(height: 8),
        _buildSummarySection(vm, fontSize: 7.0, height: 1.45),
        _sectionTitle('Academic History', Colors.black,
            italic: true, divider: true, bottomSpacing: 0, dividerColor: meta.accentColor),
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ...vm.education.map((e) => _entryWithBullets(e,
                titleSize: 7.8, subtitleSize: 7.1, bodySize: 7.0, dateOnRight: false)),
            if (vm.projects.isNotEmpty) ...[
              const SizedBox(height: 12),
              _sectionTitle('Projects', Colors.black,
                  italic: true, divider: true, bottomSpacing: 0, fontSize: 7.8,
                  dividerColor: meta.accentColor),
              const SizedBox(height: 6),
              ...vm.projects.map((e) => _entryWithBullets(e,
                  titleSize: 6.9, subtitleSize: 6.5, bodySize: 6.4, dateOnRight: false)),
            ],
          ])),
          const SizedBox(width: 24),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _sectionTitle('SKILLS', Colors.black,
                italic: true, divider: true, bottomSpacing: 0, dividerColor: meta.accentColor),
            const SizedBox(height: 6),
            _skillCategory('Technical Skills', allSkills, titleSize: 7.4, bodySize: 7.1),
            if (vm.certifications.isNotEmpty) ...[
              const SizedBox(height: 12),
              _sectionTitle('Certifications', Colors.black,
                  italic: true, divider: true, bottomSpacing: 0, fontSize: 7.8,
                  dividerColor: meta.accentColor),
              const SizedBox(height: 6),
              ...vm.certifications.map((e) => _entryWithBullets(e,
                  titleSize: 6.9, subtitleSize: 6.5, bodySize: 6.4, dateOnRight: false)),
            ],
          ])),
        ]),
        const SizedBox(height: 14),
        _sectionTitle('WORK EXPERIENCES', Colors.black,
            italic: true, divider: true, bottomSpacing: 0, dividerColor: meta.accentColor),
        const SizedBox(height: 8),
        ...vm.experiences.map((e) => _entryWithBullets(e,
            titleSize: 7.8, subtitleSize: 7.2, bodySize: 7.0, dateOnRight: false)),
        const SizedBox(height: 10),
        _skillCategory('Hobbies', vm.hobbies, titleSize: 7.4, bodySize: 7.1),
      ]),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // FLUTTER TEMPLATE BUILDERS — Templates 6-10
  // NO .take() on content lists
  // ══════════════════════════════════════════════════════════════════════════

  static Widget _buildTemplateSix(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = meta.accentColor;
    final skills = _allSkills(vm);
    final skillColumns = _chunkItems(skills, 3);
    final hobbyItems = vm.hobbies;
    final footerSections = <_ResumeLabeledValue>[
      if (hobbyItems.isNotEmpty) _ResumeLabeledValue('Hobbies', hobbyItems.join(', ')),
      if (_contactValue(vm, 'LinkedIn').isNotEmpty)
        _ResumeLabeledValue('LinkedIn', _contactValue(vm, 'LinkedIn')),
      if (_contactValue(vm, 'Website').isNotEmpty)
        _ResumeLabeledValue('Website', _contactValue(vm, 'Website')),
    ];

    return _page(
      padding: const EdgeInsets.fromLTRB(28, 26, 28, 22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(vm.fullName.toUpperCase(),
            style: TextStyle(color: accent, fontSize: 20, fontWeight: FontWeight.w700)),
        if (vm.role.isNotEmpty)
          Text(vm.role.toUpperCase(),
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(_headerContactLine(vm),
            style: const TextStyle(fontSize: 7, color: Colors.black)),
        const SizedBox(height: 12),
        if (vm.summary.isNotEmpty) ...[
          Divider(color: accent, thickness: 1, height: 0),
          const SizedBox(height: 6),
          _sectionTitle('SUMMARY', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          _buildSummarySection(vm, fontSize: 7, height: 1.4),
          const SizedBox(height: 12),
        ],
        if (skills.isNotEmpty) ...[
          Divider(color: accent, thickness: 1, height: 0),
          const SizedBox(height: 6),
          _sectionTitle('TECHNICAL SKILLS', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (var i = 0; i < skillColumns.length; i++) ...[
              if (i > 0) const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: skillColumns[i].map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(item, style: const TextStyle(fontSize: 7, height: 1.3)),
                  )).toList())),
            ],
          ]),
          const SizedBox(height: 12),
        ],
        if (vm.experiences.isNotEmpty) ...[
          Divider(color: accent, thickness: 1, height: 0),
          const SizedBox(height: 6),
          _sectionTitle('PROFESSIONAL EXPERIENCE', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          ...vm.experiences.map((e) => _entryWithBullets(e,
              titleSize: 7.8, subtitleSize: 7.2, bodySize: 6.9)),
        ],
        if (vm.education.isNotEmpty) ...[
          const SizedBox(height: 10),
          Divider(color: accent, thickness: 1, height: 0),
          const SizedBox(height: 6),
          _sectionTitle('EDUCATION', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          ...vm.education.map((e) => _entryWithBullets(e,
              titleSize: 7.7, subtitleSize: 7.1, bodySize: 6.8)),
        ],
        if (vm.projects.isNotEmpty || vm.certifications.isNotEmpty) ...[
          const SizedBox(height: 4),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.projects.isNotEmpty)
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Divider(color: accent, thickness: 1, height: 0),
                const SizedBox(height: 6),
                _buildEntrySection('PROJECTS', accent, vm.projects,
                    titleFontSize: 10, entryTitleSize: 7.1,
                    entrySubtitleSize: 6.5, entryBodySize: 6.3,
                    divider: true, dateOnRight: false),
              ])),
            if (vm.projects.isNotEmpty && vm.certifications.isNotEmpty)
              const SizedBox(width: 14),
            if (vm.certifications.isNotEmpty)
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Divider(color: accent, thickness: 1, height: 0),
                const SizedBox(height: 6),
                _buildEntrySection('CERTIFICATIONS', accent, vm.certifications,
                    titleFontSize: 10, entryTitleSize: 7.0,
                    entrySubtitleSize: 6.4, entryBodySize: 6.2,
                    divider: true, dateOnRight: false),
              ])),
          ]),
        ],
        if (footerSections.isNotEmpty) ...[
          const SizedBox(height: 6),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (var i = 0; i < footerSections.length; i++) ...[
              if (i > 0) const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(footerSections[i].label,
                    style: TextStyle(color: accent, fontSize: 7.3, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(footerSections[i].value,
                    style: const TextStyle(fontSize: 6.8, height: 1.35)),
              ])),
            ],
          ]),
        ],
      ]),
    );
  }

  static Widget _buildTemplateSeven(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = meta.accentColor;
    final skills = _allSkills(vm);
    final references = _referenceItems(vm);

    return _page(
      padding: const EdgeInsets.fromLTRB(30, 28, 30, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Column(children: [
          Text(
            vm.role.isNotEmpty ? '${vm.fullName}, ${vm.role}' : vm.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black),
          ),
          const SizedBox(height: 6),
          Text(_headerContactLine(vm), textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 6.8, height: 1.35)),
        ])),
        const SizedBox(height: 12),
        Divider(color: accent, thickness: 1.3, height: 0),
        const SizedBox(height: 12),
        if (vm.summary.isNotEmpty) ...[
          _buildLabelSectionRow(
            title: 'PROFILE',
            accent: Colors.black,
            labelWidth: 90,
            titleSize: 8.4,
            children: [_buildSummarySection(vm, fontSize: 7.8, height: 1.4)],
          ),
          Divider(color: Colors.black.withOpacity(0.25), height: 20),
        ],
        if (vm.experiences.isNotEmpty) ...[
          Text('EMPLOYMENT HISTORY',
              style: const TextStyle(fontSize: 8.4, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...vm.experiences.map((entry) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 92,
                  child: Text(entry.date, style: const TextStyle(fontSize: 6.5))),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(entry.heading,
                    style: const TextStyle(fontSize: 7.2, fontWeight: FontWeight.w700)),
                if (entry.subheading.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2, bottom: 3),
                    child: Text(entry.subheading,
                        style: const TextStyle(fontSize: 6.4)),
                  ),
                ...entry.bullets.map((b) => Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(b, style: const TextStyle(fontSize: 6.3, height: 1.35)),
                )),
              ])),
            ]),
          )),
          Divider(color: Colors.black.withOpacity(0.25), height: 20),
        ],
        if (vm.education.isNotEmpty) ...[
          Text('EDUCATION',
              style: const TextStyle(fontSize: 8.4, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...vm.education.map((entry) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 92,
                  child: Text(entry.date, style: const TextStyle(fontSize: 6.5))),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(entry.heading,
                    style: const TextStyle(fontSize: 7.1, fontWeight: FontWeight.w700)),
                if (entry.subheading.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(entry.subheading, style: const TextStyle(fontSize: 6.4)),
                  ),
                ...entry.bullets.map((b) => Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(b, style: const TextStyle(fontSize: 6.2)),
                )),
              ])),
            ]),
          )),
          Divider(color: Colors.black.withOpacity(0.25), height: 20),
        ],
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (skills.isNotEmpty) ...[
              const Text('SKILLS',
                  style: TextStyle(fontSize: 8.4, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              _buildSkillLevelRows(skills, accent, fontSize: 6.8),
            ],
          ])),
          const SizedBox(width: 24),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.projects.isNotEmpty)
              _buildEntrySection('PROJECTS', Colors.black, vm.projects,
                  titleFontSize: 8.4, entryTitleSize: 7.0,
                  entrySubtitleSize: 6.4, entryBodySize: 6.2, dateOnRight: false)
            else if (vm.certifications.isNotEmpty)
              _buildEntrySection('CERTIFICATIONS', Colors.black, vm.certifications,
                  titleFontSize: 8.4, entryTitleSize: 6.9,
                  entrySubtitleSize: 6.3, entryBodySize: 6.1, dateOnRight: false)
            else if (references.isNotEmpty) ...[
              const Text('REFERENCES',
                  style: TextStyle(fontSize: 8.4, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              ...references.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(item, style: const TextStyle(fontSize: 6.8, height: 1.35)),
              )),
            ],
            if (vm.projects.isNotEmpty && vm.certifications.isNotEmpty) ...[
              const SizedBox(height: 8),
              _buildEntrySection('CERTIFICATIONS', Colors.black, vm.certifications,
                  titleFontSize: 8.0, entryTitleSize: 6.8,
                  entrySubtitleSize: 6.2, entryBodySize: 6.0, dateOnRight: false),
            ] else if (vm.hobbies.isNotEmpty) ...[
              const SizedBox(height: 8),
              _buildBulletSection('HOBBIES', Colors.black, vm.hobbies,
                  titleFontSize: 8.0, itemFontSize: 6.6),
            ],
          ])),
        ]),
      ]),
    );
  }

  static Widget _buildTemplateEight(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = meta.accentColor;

    return _page(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(vm.fullName.toUpperCase(),
            style: TextStyle(color: accent, fontSize: 25, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(_headerContactLine(vm), style: const TextStyle(fontSize: 7, height: 1.35)),
        const SizedBox(height: 10),
        Divider(color: accent, thickness: 2, height: 0),
        const SizedBox(height: 10),
        if (vm.summary.isNotEmpty) ...[
          _buildLabelSectionRow(
            title: 'SUMMARY',
            accent: accent,
            children: [_buildSummarySection(vm, fontSize: 7.8, height: 1.45)],
          ),
          Divider(color: accent, height: 18),
        ],
        if (vm.experiences.isNotEmpty) ...[
          _buildLabelSectionRow(
            title: 'WORK EXPERIENCE',
            accent: accent,
            children: vm.experiences.map((entry) => _entryWithBullets(entry,
                titleSize: 7.2, subtitleSize: 6.6, bodySize: 6.4)).toList(),
          ),
          Divider(color: accent, height: 18),
        ],
        if (vm.education.isNotEmpty) ...[
          _buildLabelSectionRow(
            title: 'EDUCATION',
            accent: accent,
            children: vm.education.map((entry) => _entryWithBullets(entry,
                titleSize: 7.1, subtitleSize: 6.5, bodySize: 6.3)).toList(),
          ),
          Divider(color: accent, height: 18),
        ],
        if (_allSkills(vm).isNotEmpty)
          _buildLabelSectionRow(
            title: 'SKILLS',
            accent: accent,
            children: [_buildTagWrap(_allSkills(vm), accent, fontSize: 6.6)],
          ),
        if (vm.projects.isNotEmpty || vm.certifications.isNotEmpty || vm.hobbies.isNotEmpty) ...[
          Divider(color: accent, height: 18),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.projects.isNotEmpty)
              Expanded(child: _buildEntrySection('PROJECTS', accent, vm.projects,
                  titleFontSize: 8.8, entryTitleSize: 6.9,
                  entrySubtitleSize: 6.3, entryBodySize: 6.1, dateOnRight: false)),
            if (vm.projects.isNotEmpty && (vm.certifications.isNotEmpty || vm.hobbies.isNotEmpty))
              const SizedBox(width: 18),
            if (vm.certifications.isNotEmpty || vm.hobbies.isNotEmpty)
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (vm.certifications.isNotEmpty)
                  _buildEntrySection('CERTIFICATIONS', accent, vm.certifications,
                      titleFontSize: 8.8, entryTitleSize: 6.8,
                      entrySubtitleSize: 6.2, entryBodySize: 6.0, dateOnRight: false),
                if (vm.certifications.isNotEmpty && vm.hobbies.isNotEmpty)
                  const SizedBox(height: 8),
                if (vm.hobbies.isNotEmpty)
                  _buildBulletSection('HOBBIES', accent, vm.hobbies,
                      titleFontSize: 8.6, itemFontSize: 6.4),
              ])),
          ]),
        ],
      ]),
    );
  }

  static Widget _buildTemplateNine(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = meta.accentColor;
    final researchItems = _researchEntries(vm);
    final skillItems = _allSkills(vm);
    final contactCells = <_ResumeLabeledValue>[
      if (_contactValue(vm, 'Phone').isNotEmpty)
        _ResumeLabeledValue('Phone:', _contactValue(vm, 'Phone')),
      if (_contactValue(vm, 'Email').isNotEmpty)
        _ResumeLabeledValue('Email:', _contactValue(vm, 'Email')),
      if (_contactValue(vm, 'Address').isNotEmpty)
        _ResumeLabeledValue('Address:', _contactValue(vm, 'Address'))
      else if (_contactValue(vm, 'Website').isNotEmpty)
        _ResumeLabeledValue('Website:', _contactValue(vm, 'Website')),
    ];

    return _page(
      padding: const EdgeInsets.fromLTRB(30, 28, 30, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Column(children: [
          Text(vm.fullName, style: const TextStyle(fontSize: 22, color: Colors.black)),
          if (vm.role.isNotEmpty)
            Text(vm.role.toUpperCase(),
                style: const TextStyle(fontSize: 12, color: Colors.black, letterSpacing: 1.2)),
        ])),
        const SizedBox(height: 8),
        Container(height: 1, color: accent),
        const SizedBox(height: 10),
        if (vm.summary.isNotEmpty) ...[
          const Center(child: Text('PROFESSIONAL SUMMARY',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700))),
          const SizedBox(height: 6),
          _buildSummarySection(vm, fontSize: 7.2, height: 1.45, textAlign: TextAlign.center),
        ],
        if (skillItems.isNotEmpty) ...[
          const SizedBox(height: 12),
          _sectionTitle('TECHNICAL SKILLS', accent, fontSize: 10, bottomSpacing: 6),
          _buildTagWrap(skillItems, accent, fontSize: 6.5),
        ],
        if (contactCells.isNotEmpty) ...[
          const SizedBox(height: 16),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (var i = 0; i < contactCells.length; i++) ...[
              if (i > 0) const SizedBox(width: 16),
              Expanded(child: _buildAccentInfoCell(
                  contactCells[i].label, contactCells[i].value, accent)),
            ],
          ]),
        ],
        if (vm.education.isNotEmpty) ...[
          const SizedBox(height: 16),
          _sectionTitle('EDUCATION', accent, fontSize: 10, bottomSpacing: 6),
          ...vm.education.map((e) => _entryWithBullets(e,
              titleSize: 7.4, subtitleSize: 6.8, bodySize: 6.6)),
        ],
        if (researchItems.isNotEmpty) ...[
          const SizedBox(height: 8),
          _sectionTitle('RESEARCH EXPERIENCE', accent, fontSize: 10, bottomSpacing: 6),
          ...researchItems.map((e) => _entryWithBullets(e,
              titleSize: 7.4, subtitleSize: 6.8, bodySize: 6.6, dateOnRight: false)),
        ],
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.projects.isNotEmpty)
              _buildEntrySection('PROJECTS', accent, vm.projects,
                  titleFontSize: 10, entryTitleSize: 7.2,
                  entrySubtitleSize: 6.6, entryBodySize: 6.4, dateOnRight: false),
          ])),
          const SizedBox(width: 18),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (vm.certifications.isNotEmpty)
              _buildEntrySection('CERTIFICATIONS', accent, vm.certifications,
                  titleFontSize: 10, entryTitleSize: 7.0,
                  entrySubtitleSize: 6.4, entryBodySize: 6.2, dateOnRight: false),
            if (vm.certifications.isNotEmpty && vm.hobbies.isNotEmpty)
              const SizedBox(height: 8),
            if (vm.hobbies.isNotEmpty)
              _buildBulletSection('HOBBIES', accent, vm.hobbies,
                  titleFontSize: 10, itemFontSize: 6.8),
          ])),
        ]),
      ]),
    );
  }

  static Widget _buildTemplateTen(ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = meta.accentColor;
    final skills = _allSkills(vm);

    return _page(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(vm.fullName.toUpperCase(),
            style: TextStyle(fontSize: 24, color: accent, fontWeight: FontWeight.w700)),
        if (vm.role.isNotEmpty)
          Text(vm.role.toUpperCase(),
              style: const TextStyle(fontSize: 12, color: Colors.black, letterSpacing: 1.1)),
        const SizedBox(height: 10),
        Container(height: 1.4, color: Colors.black),
        const SizedBox(height: 14),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            width: 165,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (vm.contactDetails.isNotEmpty) ...[
                _sectionTitle('CONTACT', Colors.black, fontSize: 10, bottomSpacing: 6),
                ...vm.contactDetails.take(4).map((item) =>
                    _labeledRow(item, labelSize: 6.8, valueSize: 6.8)),
              ],
              if (skills.isNotEmpty) ...[
                if (vm.contactDetails.isNotEmpty) const SizedBox(height: 12),
                _sectionTitle('CORE SKILLS', Colors.black, fontSize: 10, bottomSpacing: 6),
                _buildTagWrap(skills, accent, fontSize: 6.4),
              ],
              if (vm.hobbies.isNotEmpty) ...[
                const SizedBox(height: 12),
                _buildBulletSection('HOBBIES', Colors.black, vm.hobbies,
                    titleFontSize: 9.2, itemFontSize: 6.4),
              ],
            ]),
          ),
          const SizedBox(width: 22),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (vm.summary.isNotEmpty) ...[
                  _sectionTitle('PROFESSIONAL SUMMARY', Colors.black, fontSize: 10, bottomSpacing: 6),
                  _buildSummarySection(vm, fontSize: 7, height: 1.45),
                  const SizedBox(height: 10),
                ],
                if (vm.experiences.isNotEmpty) ...[
                  _sectionTitle('WORK EXPERIENCE', Colors.black, fontSize: 10, bottomSpacing: 6),
                  ...vm.experiences.map((e) => _entryWithBullets(e,
                      titleSize: 7.5, subtitleSize: 6.8, bodySize: 6.6, dateOnRight: false)),
                  const SizedBox(height: 10),
                ],
                if (vm.education.isNotEmpty || vm.certifications.isNotEmpty)
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (vm.education.isNotEmpty) ...[
                        _sectionTitle('ACADEMIC HISTORY', Colors.black, fontSize: 9.5, bottomSpacing: 6),
                        ...vm.education.map((e) => _entryWithBullets(e,
                            titleSize: 7.2, subtitleSize: 6.6, bodySize: 6.4, dateOnRight: false)),
                      ],
                    ])),
                    const SizedBox(width: 16),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (vm.certifications.isNotEmpty) ...[
                        _sectionTitle('CERTIFICATIONS', Colors.black, fontSize: 9.5, bottomSpacing: 6),
                        ...vm.certifications.map((e) => _entryWithBullets(e,
                            titleSize: 7.0, subtitleSize: 6.4, bodySize: 6.2, dateOnRight: false)),
                      ],
                    ])),
                  ]),
                if (vm.projects.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _buildEntrySection('PROJECT HIGHLIGHTS', Colors.black, vm.projects,
                      titleFontSize: 9.5, entryTitleSize: 7.0,
                      entrySubtitleSize: 6.4, entryBodySize: 6.2, dateOnRight: false),
                ],
              ]),
            ),
          ),
        ]),
      ]),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // PDF HELPERS
  // ══════════════════════════════════════════════════════════════════════════

  static pw.Widget _pdfSectionTitle(
    String title,
    PdfColor color, {
    bool italic = false,
    double fontSize = 10,
    double bottomSpacing = 8,
    bool divider = false,
    PdfColor? dividerColor,
  }) {
    return pw.Padding(
      padding: pw.EdgeInsets.only(bottom: bottomSpacing),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text(title, style: pw.TextStyle(
          color: color, fontSize: fontSize, fontWeight: pw.FontWeight.bold,
          fontStyle: italic ? pw.FontStyle.italic : pw.FontStyle.normal,
        )),
        if (divider) ...[
          pw.SizedBox(height: 5),
          pw.Divider(color: dividerColor ?? color, thickness: 0.6),
        ],
      ]),
    );
  }

  static pw.Widget _pdfBulletLine(String text, {double fontSize = 8}) {
    if (text.trim().isEmpty) return pw.SizedBox();
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 2.5),
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Container(
          width: 3, height: 3,
          margin: const pw.EdgeInsets.only(top: 3.5, left: 1),
          decoration: const pw.BoxDecoration(color: PdfColors.black, shape: pw.BoxShape.circle),
        ),
        pw.SizedBox(width: 7),
        pw.Expanded(child: pw.Text(text, style: pw.TextStyle(fontSize: fontSize, lineSpacing: 1.2))),
      ]),
    );
  }

  static pw.Widget _buildPdfSummarySection(
    _ResumeTemplateVm vm, {
    required double fontSize,
    pw.TextAlign textAlign = pw.TextAlign.left,
    double lineSpacing = 2,
  }) {
    if (vm.summary.isEmpty) return pw.SizedBox();
    if (vm.isSummaryBulletFormat) {
      final bullets = _extractBullets(vm.summary, maxItems: 999, preserveFullText: true);
      if (bullets.length <= 1) {
        return pw.Text(vm.summary, textAlign: textAlign,
            style: pw.TextStyle(fontSize: fontSize, lineSpacing: lineSpacing));
      }
      return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: bullets.map((b) => _pdfBulletLine(b, fontSize: fontSize)).toList());
    }
    return pw.Text(vm.summary, textAlign: textAlign,
        style: pw.TextStyle(fontSize: fontSize, lineSpacing: lineSpacing));
  }

  static pw.Widget _pdfEntry(
    _ResumeEntry entry, {
    required double titleSize,
    required double subtitleSize,
    required double bodySize,
    bool dateOnRight = true,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Expanded(child: pw.Text(entry.heading,
              style: pw.TextStyle(fontSize: titleSize, fontWeight: pw.FontWeight.bold))),
          if (dateOnRight && entry.date.isNotEmpty)
            pw.Text(entry.date,
                style: pw.TextStyle(fontSize: subtitleSize, fontWeight: pw.FontWeight.bold)),
        ]),
        if (entry.subheading.isNotEmpty) ...[
          pw.SizedBox(height: 2),
          pw.Text(entry.subheading, style: pw.TextStyle(fontSize: subtitleSize)),
        ],
        if (!dateOnRight && entry.date.isNotEmpty) ...[
          pw.SizedBox(height: 2),
          pw.Text(entry.date, style: pw.TextStyle(fontSize: subtitleSize)),
        ],
        if (entry.body.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          pw.Text(entry.body, style: pw.TextStyle(fontSize: bodySize, lineSpacing: 2)),
        ],
        if (entry.bullets.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          ...entry.bullets.map((b) => _pdfBulletLine(b, fontSize: bodySize)),
        ],
      ]),
    );
  }

  static pw.Widget _pdfLabeledRow(
    _ResumeLabeledValue item, {
    required double labelSize,
    required double valueSize,
    bool leadingBullet = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 5),
      child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        if (leadingBullet) ...[
          pw.Container(width: 3, height: 3,
              margin: const pw.EdgeInsets.only(top: 4),
              decoration: const pw.BoxDecoration(color: PdfColors.black, shape: pw.BoxShape.circle)),
          pw.SizedBox(width: 6),
        ],
        pw.Text('${item.label}: ',
            style: pw.TextStyle(fontSize: labelSize, fontWeight: pw.FontWeight.bold)),
        pw.Expanded(child: pw.Text(item.value,
            style: pw.TextStyle(fontSize: valueSize, lineSpacing: 1.8))),
      ]),
    );
  }

  static pw.Widget _pdfInlineContacts(List<String> items) {
    if (items.isEmpty) return pw.SizedBox();
    return pw.Wrap(
      alignment: pw.WrapAlignment.center,
      spacing: 10, runSpacing: 6,
      children: items.map((item) => pw.Row(mainAxisSize: pw.MainAxisSize.min, children: [
        pw.Container(width: 3, height: 3,
            decoration: const pw.BoxDecoration(color: PdfColors.black, shape: pw.BoxShape.circle)),
        pw.SizedBox(width: 6),
        pw.Text(item, style: const pw.TextStyle(fontSize: 8)),
      ])).toList(),
    );
  }

  static pw.Widget _pdfSkillCategory(
    String title,
    List<String> items, {
    required double titleSize,
    required double bodySize,
    bool bullet = true,
    PdfColor titleColor = PdfColors.black,
  }) {
    if (items.isEmpty) return pw.SizedBox();
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 10),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text(title,
            style: pw.TextStyle(fontSize: titleSize, fontWeight: pw.FontWeight.bold, color: titleColor)),
        pw.SizedBox(height: 6),
        if (bullet)
          ...items.map((item) => _pdfBulletLine(item, fontSize: bodySize))
        else
          ...items.map((item) => pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 4),
            child: pw.Text(item, style: pw.TextStyle(fontSize: bodySize, lineSpacing: 1.8)),
          )),
      ]),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // PDF TEMPLATE BUILDERS — Templates 1-10
  // NO .take() on content lists
  // ══════════════════════════════════════════════════════════════════════════

  static void _addTemplateOnePdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent  = PdfColor.fromInt(meta.accentColor.value);
    final addInfo = _additionalSkillsAndHobbies(vm);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.all(24),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Center(child: pw.Column(children: [
            pw.Text(vm.fullName, textAlign: pw.TextAlign.center,
                style: pw.TextStyle(color: accent, fontSize: 26, fontWeight: pw.FontWeight.bold)),
            if (vm.role.isNotEmpty) ...[pw.SizedBox(height: 4), pw.Text(vm.role, style: const pw.TextStyle(fontSize: 10))],
            pw.SizedBox(height: 10),
            _pdfInlineContacts(vm.inlineContacts),
          ])),
          pw.SizedBox(height: 14),
          if (vm.summary.isNotEmpty) ...[
            _pdfSectionTitle('SUMMARY', accent, divider: true),
            _buildPdfSummarySection(vm, fontSize: 8.2, lineSpacing: 2),
            pw.SizedBox(height: 14),
          ],
          if (vm.experiences.isNotEmpty) ...[
            _pdfSectionTitle('WORK EXPERIENCES', accent, divider: true),
            ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 8.4, subtitleSize: 7.6, bodySize: 7.4)),
            pw.SizedBox(height: 14),
          ],
          if (vm.education.isNotEmpty) ...[
            _pdfSectionTitle('EDUCATION', accent, divider: true),
            ...vm.education.map((e) => _pdfEntry(e, titleSize: 8.2, subtitleSize: 7.4, bodySize: 7.2)),
            pw.SizedBox(height: 14),
          ],
          if (vm.projects.isNotEmpty) ...[
            _pdfSectionTitle('PROJECTS', accent, divider: true),
            ...vm.projects.map((e) => _pdfEntry(e, titleSize: 8.0, subtitleSize: 7.2, bodySize: 7.1)),
          ],
          if (vm.certifications.isNotEmpty) ...[
            _pdfSectionTitle('CERTIFICATIONS', accent, divider: true),
            ...vm.certifications.map((e) => _pdfEntry(e, titleSize: 8.0, subtitleSize: 7.1, bodySize: 7.0)),
          ],
          if (addInfo.isNotEmpty) ...[
            _pdfSectionTitle('ADDITIONAL INFORMATION', accent, divider: true),
            ...addInfo.map((item) => _pdfLabeledRow(item, labelSize: 7.3, valueSize: 7.3, leadingBullet: true)),
          ],
        ]),
      ),
    ));
  }

  static void _addTemplateTwoPdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = PdfColor.fromInt(meta.accentColor.value);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.all(24),
        child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Expanded(flex: 7, child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(vm.fullName, style: pw.TextStyle(color: accent, fontSize: 24, fontWeight: pw.FontWeight.bold)),
            if (vm.role.isNotEmpty) ...[pw.SizedBox(height: 4), pw.Text(vm.role, style: pw.TextStyle(fontSize: 9.2, fontWeight: pw.FontWeight.bold))],
            pw.SizedBox(height: 6),
            _buildPdfSummarySection(vm, fontSize: 7.6),
            pw.SizedBox(height: 14),
            _pdfSectionTitle('WORK EXPERIENCES', accent),
            ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.8, subtitleSize: 7.1, bodySize: 7.0, dateOnRight: false)),
            pw.SizedBox(height: 8),
            _pdfSectionTitle('EDUCATION', accent),
            ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.8, subtitleSize: 7.1, bodySize: 7.0, dateOnRight: false)),
            if (vm.projects.isNotEmpty) ...[
              pw.SizedBox(height: 8),
              _pdfSectionTitle('PROJECTS', accent),
              ...vm.projects.map((e) => _pdfEntry(e, titleSize: 7.5, subtitleSize: 6.9, bodySize: 6.8, dateOnRight: false)),
            ],
          ])),
          pw.SizedBox(width: 22),
          pw.SizedBox(width: 150, child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            _pdfSectionTitle('CONTACT', accent, fontSize: 10),
            ...vm.contactDetails.take(4).map((item) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 5),
              child: pw.Text(item.value, style: const pw.TextStyle(fontSize: 7.1, lineSpacing: 2)),
            )),
            pw.SizedBox(height: 16),
            if (vm.skillPrimary.isNotEmpty) _pdfSkillCategory('SKILLS', vm.skillPrimary, titleSize: 10, bodySize: 7.2, titleColor: accent),
            if (vm.skillSecondary.isNotEmpty) _pdfSkillCategory('TOOLS', vm.skillSecondary, titleSize: 10, bodySize: 7.2, titleColor: accent),
            if (vm.certifications.isNotEmpty)
              pw.Padding(padding: const pw.EdgeInsets.only(bottom: 10), child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                _pdfSectionTitle('CERTIFICATIONS', accent, fontSize: 10, bottomSpacing: 6),
                ...vm.certifications.map((e) => _pdfEntry(e, titleSize: 7.0, subtitleSize: 6.6, bodySize: 6.4, dateOnRight: false)),
              ])),
            _pdfSkillCategory('HOBBIES', vm.hobbies, titleSize: 10, bodySize: 7.2, titleColor: accent),
          ])),
        ]),
      ),
    ));
  }

  static void _addTemplateThreePdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final allSkills = _allSkills(vm);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.all(28),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Center(child: pw.Column(children: [
            pw.Text(vm.fullName.toUpperCase(), textAlign: pw.TextAlign.center,
                style: pw.TextStyle(fontSize: 25, fontWeight: pw.FontWeight.bold)),
            if (vm.role.isNotEmpty) ...[pw.SizedBox(height: 4), pw.Text(vm.role, style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold))],
            pw.SizedBox(height: 8),
            pw.Text(vm.inlineContacts.join('  |  '), textAlign: pw.TextAlign.center,
                style: const pw.TextStyle(fontSize: 7.5)),
          ])),
          if (vm.summary.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            _pdfSectionTitle('PROFILE', PdfColors.black),
            _buildPdfSummarySection(vm, fontSize: 7.1),
            pw.SizedBox(height: 10),
            pw.Divider(color: PdfColor.fromInt(0xffc3c1c0), thickness: 1),
          ],
          if (vm.experiences.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            _pdfSectionTitle('WORK EXPERIENCES', PdfColors.black),
            ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.8, subtitleSize: 7.2, bodySize: 7.0, dateOnRight: false)),
            pw.SizedBox(height: 10),
            pw.Divider(color: PdfColor.fromInt(0xffc3c1c0), thickness: 1),
          ],
          pw.SizedBox(height: 10),
          pw.Expanded(child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              _pdfSectionTitle('EDUCATION', PdfColors.black),
              ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.7, subtitleSize: 7.0, bodySize: 6.9, dateOnRight: false)),
              if (vm.certifications.isNotEmpty) ...[
                pw.SizedBox(height: 8),
                _pdfSectionTitle('CERTIFICATIONS', PdfColors.black),
                ...vm.certifications.map((e) => _pdfEntry(e, titleSize: 7.0, subtitleSize: 6.7, bodySize: 6.6, dateOnRight: false)),
              ],
            ])),
            pw.SizedBox(width: 20),
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              _pdfSkillCategory('SKILLS', allSkills, titleSize: 10, bodySize: 7.3),
              if (vm.projects.isNotEmpty)
                pw.Padding(padding: const pw.EdgeInsets.only(bottom: 10), child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Text('PROJECTS', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 6),
                  ...vm.projects.map((e) => _pdfEntry(e, titleSize: 7.0, subtitleSize: 6.7, bodySize: 6.6, dateOnRight: false)),
                ])),
              _pdfSkillCategory('HOBBIES', vm.hobbies, titleSize: 10, bodySize: 7.3),
            ])),
          ])),
        ]),
      ),
    ));
  }

  static void _addTemplateFourPdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final allSkills = _allSkills(vm);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.all(28),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Center(child: pw.Column(children: [
            pw.Text(vm.fullName, textAlign: pw.TextAlign.center,
                style: pw.TextStyle(fontSize: 27, fontWeight: pw.FontWeight.bold)),
            if (vm.role.isNotEmpty) ...[pw.SizedBox(height: 3), pw.Text(vm.role, style: const pw.TextStyle(fontSize: 10))],
            pw.SizedBox(height: 8),
            pw.Text(vm.inlineContacts.join('   |   '), textAlign: pw.TextAlign.center,
                style: const pw.TextStyle(fontSize: 7.6)),
          ])),
          if (vm.summary.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            _pdfSectionTitle('ABOUT ME', PdfColors.black, fontSize: 11),
            _buildPdfSummarySection(vm, fontSize: 7.7),
            pw.SizedBox(height: 10),
            pw.Divider(color: PdfColor.fromInt(0xffc3c1c0), thickness: 1),
          ],
          if (vm.experiences.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            _pdfSectionTitle('WORK EXPERIENCES', PdfColors.black, fontSize: 11),
            ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.9, subtitleSize: 7.3, bodySize: 7.2)),
            pw.SizedBox(height: 8),
            pw.Divider(color: PdfColor.fromInt(0xffc3c1c0), thickness: 1),
            pw.SizedBox(height: 10),
          ],
          pw.Expanded(child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.education.isNotEmpty) ...[
                _pdfSectionTitle('EDUCATION', PdfColors.black, fontSize: 11),
                ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.9, subtitleSize: 7.3, bodySize: 7.2, dateOnRight: false)),
              ],
              if (vm.projects.isNotEmpty) ...[
                pw.SizedBox(height: 8),
                pw.Text('Projects', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 6),
                ...vm.projects.map((e) => _pdfEntry(e, titleSize: 7.2, subtitleSize: 6.8, bodySize: 6.7, dateOnRight: false)),
              ],
            ])),
            pw.SizedBox(width: 20),
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (allSkills.isNotEmpty) _pdfSkillCategory('Skills', allSkills, titleSize: 11, bodySize: 7.4),
              if (vm.certifications.isNotEmpty) ...[
                pw.SizedBox(height: 10),
                pw.Text('Certifications', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 6),
                ...vm.certifications.map((e) => _pdfEntry(e, titleSize: 7.1, subtitleSize: 6.8, bodySize: 6.6, dateOnRight: false)),
              ],
            ])),
          ])),
        ]),
      ),
    ));
  }

  static void _addTemplateFivePdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent    = PdfColor.fromInt(meta.accentColor.value);
    final allSkills = _allSkills(vm);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.all(28),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text(vm.fullName, style: pw.TextStyle(color: accent, fontSize: 22, fontWeight: pw.FontWeight.bold)),
              if (vm.role.isNotEmpty) pw.Text(vm.role, style: const pw.TextStyle(fontSize: 9)),
            ])),
            pw.SizedBox(width: 210, child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: vm.contactDetails.take(4).map((item) =>
                    _pdfLabeledRow(item, labelSize: 6.8, valueSize: 6.8)).toList())),
          ]),
          if (vm.summary.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            _pdfSectionTitle('Professional Summary', PdfColors.black, italic: true, divider: true, bottomSpacing: 0, dividerColor: accent),
            pw.SizedBox(height: 8),
            _buildPdfSummarySection(vm, fontSize: 7.0),
          ],
          if (vm.experiences.isNotEmpty) ...[
            pw.SizedBox(height: 14),
            _pdfSectionTitle('WORK EXPERIENCES', PdfColors.black, italic: true, divider: true, bottomSpacing: 0, dividerColor: accent),
            pw.SizedBox(height: 8),
            ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.8, subtitleSize: 7.2, bodySize: 7.0, dateOnRight: false)),
          ],
          pw.SizedBox(height: 10),
          _pdfSectionTitle('Academic History', PdfColors.black, italic: true, divider: true, bottomSpacing: 0, dividerColor: accent),
          pw.SizedBox(height: 8),
          pw.Expanded(child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.8, subtitleSize: 7.1, bodySize: 7.0, dateOnRight: false)),
            ])),
            pw.SizedBox(width: 24),
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              _pdfSectionTitle('SKILLS', PdfColors.black, italic: true, divider: true, bottomSpacing: 0, dividerColor: accent),
              pw.SizedBox(height: 6),
              _pdfSkillCategory('Technical Skills', allSkills, titleSize: 7.4, bodySize: 7.1),
              if (vm.projects.isNotEmpty) ...[
                _pdfSectionTitle('Projects', PdfColors.black, italic: true, divider: true, bottomSpacing: 0, fontSize: 7.8, dividerColor: accent),
                pw.SizedBox(height: 6),
                ...vm.projects.map((e) => _pdfEntry(e, titleSize: 6.9, subtitleSize: 6.5, bodySize: 6.4, dateOnRight: false)),
              ],
              if (vm.certifications.isNotEmpty) ...[
                _pdfSectionTitle('Certifications', PdfColors.black, italic: true, divider: true, bottomSpacing: 0, fontSize: 7.8, dividerColor: accent),
                pw.SizedBox(height: 6),
                ...vm.certifications.map((e) => _pdfEntry(e, titleSize: 6.9, subtitleSize: 6.5, bodySize: 6.4, dateOnRight: false)),
              ],
              _pdfSkillCategory('Hobbies', vm.hobbies, titleSize: 7.4, bodySize: 7.1),
            ])),
          ])),
        ]),
      ),
    ));
  }

  static void _addTemplateSixPdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = PdfColor.fromInt(meta.accentColor.value);
    final skills = _allSkills(vm);
    final skillColumns = _chunkItems(skills, 3);
    final hobbyItems = vm.hobbies;
    final footerSections = <_ResumeLabeledValue>[
      if (hobbyItems.isNotEmpty) _ResumeLabeledValue('Hobbies', hobbyItems.join(', ')),
      if (_contactValue(vm, 'LinkedIn').isNotEmpty) _ResumeLabeledValue('LinkedIn', _contactValue(vm, 'LinkedIn')),
      if (_contactValue(vm, 'Website').isNotEmpty) _ResumeLabeledValue('Website', _contactValue(vm, 'Website')),
    ];

    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.fromLTRB(36, 36, 36, 30),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text(vm.fullName.toUpperCase(), style: pw.TextStyle(color: accent, fontSize: 20, fontWeight: pw.FontWeight.bold)),
          if (vm.role.isNotEmpty) pw.Text(vm.role.toUpperCase(), style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          pw.Text(_headerContactLine(vm), style: const pw.TextStyle(fontSize: 7)),
          pw.SizedBox(height: 12),
          pw.Divider(color: accent, thickness: 1),
          pw.SizedBox(height: 6),
          _pdfSectionTitle('SUMMARY', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          _buildPdfSummarySection(vm, fontSize: 7),
          pw.SizedBox(height: 12),
          pw.Divider(color: accent, thickness: 1),
          pw.SizedBox(height: 6),
          _pdfSectionTitle('TECHNICAL SKILLS', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            for (var i = 0; i < skillColumns.length; i++) ...[
              if (i > 0) pw.SizedBox(width: 16),
              pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: skillColumns[i].map((item) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Text(item, style: const pw.TextStyle(fontSize: 7)),
                  )).toList())),
            ],
          ]),
          pw.SizedBox(height: 12),
          pw.Divider(color: accent, thickness: 1),
          pw.SizedBox(height: 6),
          _pdfSectionTitle('PROFESSIONAL EXPERIENCE', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.8, subtitleSize: 7.2, bodySize: 6.9)),
          pw.SizedBox(height: 10),
          pw.Divider(color: accent, thickness: 1),
          pw.SizedBox(height: 6),
          _pdfSectionTitle('EDUCATION', accent, divider: true, fontSize: 11, bottomSpacing: 6),
          ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.7, subtitleSize: 7.1, bodySize: 6.8)),
          if (vm.projects.isNotEmpty || vm.certifications.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.projects.isNotEmpty)
                pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Divider(color: accent, thickness: 1),
                  pw.SizedBox(height: 6),
                  _buildPdfEntrySection('PROJECTS', accent, vm.projects,
                      titleFontSize: 10, entryTitleSize: 7.1,
                      entrySubtitleSize: 6.5, entryBodySize: 6.3,
                      divider: true, dateOnRight: false),
                ])),
              if (vm.projects.isNotEmpty && vm.certifications.isNotEmpty) pw.SizedBox(width: 14),
              if (vm.certifications.isNotEmpty)
                pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Divider(color: accent, thickness: 1),
                  pw.SizedBox(height: 6),
                  _buildPdfEntrySection('CERTIFICATIONS', accent, vm.certifications,
                      titleFontSize: 10, entryTitleSize: 7.0,
                      entrySubtitleSize: 6.4, entryBodySize: 6.2,
                      divider: true, dateOnRight: false),
                ])),
            ]),
          ],
          if (footerSections.isNotEmpty) ...[
            pw.SizedBox(height: 6),
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              for (var i = 0; i < footerSections.length; i++) ...[
                if (i > 0) pw.SizedBox(width: 12),
                pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Text(footerSections[i].label,
                      style: pw.TextStyle(color: accent, fontSize: 7.3, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 4),
                  pw.Text(footerSections[i].value,
                      style: const pw.TextStyle(fontSize: 6.8, lineSpacing: 1.8)),
                ])),
              ],
            ]),
          ],
        ]),
      ),
    ));
  }

  static void _addTemplateSevenPdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent       = PdfColor.fromInt(meta.accentColor.value);
    final dividerColor = PdfColor.fromInt(0xffd4d4d4);
    final skills       = _allSkills(vm);
    final references   = _referenceItems(vm);

    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.fromLTRB(30, 28, 30, 24),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Center(child: pw.Column(children: [
            pw.Text(vm.role.isNotEmpty ? '${vm.fullName}, ${vm.role}' : vm.fullName,
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            pw.Text(_headerContactLine(vm), textAlign: pw.TextAlign.center,
                style: const pw.TextStyle(fontSize: 6.8)),
          ])),
          pw.SizedBox(height: 12),
          pw.Divider(color: accent, thickness: 1.3),
          pw.SizedBox(height: 12),
          _buildPdfLabelSectionRow(
            title: 'PROFILE', accent: PdfColors.black, labelWidth: 90, titleSize: 8.4,
            children: [_buildPdfSummarySection(vm, fontSize: 6.9)],
          ),
          pw.Divider(color: dividerColor),
          pw.Text('EMPLOYMENT HISTORY', style: pw.TextStyle(fontSize: 8.4, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 8),
          ...vm.experiences.map((entry) => pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 10),
            child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.SizedBox(width: 92, child: pw.Text(entry.date, style: const pw.TextStyle(fontSize: 6.5))),
              pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(entry.heading, style: pw.TextStyle(fontSize: 7.2, fontWeight: pw.FontWeight.bold)),
                if (entry.subheading.isNotEmpty)
                  pw.Padding(padding: const pw.EdgeInsets.only(top: 2, bottom: 3),
                      child: pw.Text(entry.subheading, style: const pw.TextStyle(fontSize: 6.4))),
                ...entry.bullets.map((b) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 2),
                  child: pw.Text(b, style: const pw.TextStyle(fontSize: 6.3, lineSpacing: 1.8)),
                )),
              ])),
            ]),
          )),
          pw.Divider(color: dividerColor),
          pw.Text('EDUCATION', style: pw.TextStyle(fontSize: 8.4, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 8),
          ...vm.education.map((entry) => pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 10),
            child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.SizedBox(width: 92, child: pw.Text(entry.date, style: const pw.TextStyle(fontSize: 6.5))),
              pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                pw.Text(entry.heading, style: pw.TextStyle(fontSize: 7.1, fontWeight: pw.FontWeight.bold)),
                if (entry.subheading.isNotEmpty)
                  pw.Padding(padding: const pw.EdgeInsets.only(top: 2),
                      child: pw.Text(entry.subheading, style: const pw.TextStyle(fontSize: 6.4))),
                ...entry.bullets.map((b) => pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 2),
                  child: pw.Text(b, style: const pw.TextStyle(fontSize: 6.2)),
                )),
              ])),
            ]),
          )),
          pw.Divider(color: dividerColor),
          pw.SizedBox(height: 10),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text('SKILLS', style: pw.TextStyle(fontSize: 8.4, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 8),
              _buildPdfSkillLevelRows(skills, accent, fontSize: 6.8),
            ])),
            pw.SizedBox(width: 24),
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.projects.isNotEmpty)
                _buildPdfEntrySection('PROJECTS', PdfColors.black, vm.projects,
                    titleFontSize: 8.4, entryTitleSize: 7.0,
                    entrySubtitleSize: 6.4, entryBodySize: 6.2, dateOnRight: false)
              else if (vm.certifications.isNotEmpty)
                _buildPdfEntrySection('CERTIFICATIONS', PdfColors.black, vm.certifications,
                    titleFontSize: 8.4, entryTitleSize: 6.9,
                    entrySubtitleSize: 6.3, entryBodySize: 6.1, dateOnRight: false)
              else ...[
                pw.Text('REFERENCES', style: pw.TextStyle(fontSize: 8.4, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 8),
                ...references.map((item) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 6),
                  child: pw.Text(item, style: const pw.TextStyle(fontSize: 6.8, lineSpacing: 1.8)),
                )),
              ],
              if (vm.projects.isNotEmpty && vm.certifications.isNotEmpty) ...[
                pw.SizedBox(height: 8),
                _buildPdfEntrySection('CERTIFICATIONS', PdfColors.black, vm.certifications,
                    titleFontSize: 8.0, entryTitleSize: 6.8,
                    entrySubtitleSize: 6.2, entryBodySize: 6.0, dateOnRight: false),
              ] else if (vm.hobbies.isNotEmpty) ...[
                pw.SizedBox(height: 8),
                _buildPdfBulletSection('HOBBIES', PdfColors.black, vm.hobbies,
                    titleFontSize: 8.0, itemFontSize: 6.6),
              ],
            ])),
          ]),
        ]),
      ),
    ));
  }

  static void _addTemplateEightPdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = PdfColor.fromInt(meta.accentColor.value);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.fromLTRB(28, 28, 28, 24),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text(vm.fullName.toUpperCase(), style: pw.TextStyle(color: accent, fontSize: 25, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.Text(_headerContactLine(vm), style: const pw.TextStyle(fontSize: 7)),
          pw.SizedBox(height: 10),
          pw.Divider(color: accent, thickness: 2),
          pw.SizedBox(height: 10),
          _buildPdfLabelSectionRow(title: 'SUMMARY', accent: accent,
              children: [_buildPdfSummarySection(vm, fontSize: 6.9)]),
          pw.Divider(color: accent),
          _buildPdfLabelSectionRow(title: 'WORK EXPERIENCE', accent: accent,
              children: vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.2, subtitleSize: 6.6, bodySize: 6.4)).toList()),
          pw.Divider(color: accent),
          _buildPdfLabelSectionRow(title: 'EDUCATION', accent: accent,
              children: vm.education.map((e) => _pdfEntry(e, titleSize: 7.1, subtitleSize: 6.5, bodySize: 6.3)).toList()),
          pw.Divider(color: accent),
          _buildPdfLabelSectionRow(title: 'SKILLS', accent: accent,
              children: [_buildPdfTagWrap(_allSkills(vm), accent, fontSize: 6.6)]),
          if (vm.projects.isNotEmpty || vm.certifications.isNotEmpty || vm.hobbies.isNotEmpty) ...[
            pw.Divider(color: accent),
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.projects.isNotEmpty)
                pw.Expanded(child: _buildPdfEntrySection('PROJECTS', accent, vm.projects,
                    titleFontSize: 8.8, entryTitleSize: 6.9,
                    entrySubtitleSize: 6.3, entryBodySize: 6.1, dateOnRight: false)),
              if (vm.projects.isNotEmpty && (vm.certifications.isNotEmpty || vm.hobbies.isNotEmpty))
                pw.SizedBox(width: 18),
              if (vm.certifications.isNotEmpty || vm.hobbies.isNotEmpty)
                pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  if (vm.certifications.isNotEmpty)
                    _buildPdfEntrySection('CERTIFICATIONS', accent, vm.certifications,
                        titleFontSize: 8.8, entryTitleSize: 6.8,
                        entrySubtitleSize: 6.2, entryBodySize: 6.0, dateOnRight: false),
                  if (vm.certifications.isNotEmpty && vm.hobbies.isNotEmpty) pw.SizedBox(height: 8),
                  if (vm.hobbies.isNotEmpty)
                    _buildPdfBulletSection('HOBBIES', accent, vm.hobbies,
                        titleFontSize: 8.6, itemFontSize: 6.4),
                ])),
            ]),
          ],
        ]),
      ),
    ));
  }

  static void _addTemplateNinePdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent       = PdfColor.fromInt(meta.accentColor.value);
    final researchItems = _researchEntries(vm);
    final skillItems   = _allSkills(vm);
    final contactCells = <_ResumeLabeledValue>[
      if (_contactValue(vm, 'Phone').isNotEmpty) _ResumeLabeledValue('Phone:', _contactValue(vm, 'Phone')),
      if (_contactValue(vm, 'Email').isNotEmpty) _ResumeLabeledValue('Email:', _contactValue(vm, 'Email')),
      if (_contactValue(vm, 'Address').isNotEmpty)
        _ResumeLabeledValue('Address:', _contactValue(vm, 'Address'))
      else if (_contactValue(vm, 'Website').isNotEmpty)
        _ResumeLabeledValue('Website:', _contactValue(vm, 'Website')),
    ];

    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.fromLTRB(30, 28, 30, 24),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Center(child: pw.Column(children: [
            pw.Text(vm.fullName, style: const pw.TextStyle(fontSize: 22)),
            if (vm.role.isNotEmpty) pw.Text(vm.role.toUpperCase(), style: const pw.TextStyle(fontSize: 12)),
          ])),
          pw.SizedBox(height: 8),
          pw.Container(height: 1, color: accent),
          pw.SizedBox(height: 10),
          if (vm.summary.isNotEmpty) ...[
            pw.Center(child: pw.Text('PROFESSIONAL SUMMARY',
                style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold))),
            pw.SizedBox(height: 6),
            _buildPdfSummarySection(vm, fontSize: 7.2, textAlign: pw.TextAlign.center),
          ],
          if (skillItems.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            _pdfSectionTitle('TECHNICAL SKILLS', accent, fontSize: 10, bottomSpacing: 6),
            _buildPdfTagWrap(skillItems, accent, fontSize: 6.5),
          ],
          if (contactCells.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              for (var i = 0; i < contactCells.length; i++) ...[
                if (i > 0) pw.SizedBox(width: 16),
                pw.Expanded(child: _buildPdfAccentInfoCell(contactCells[i].label, contactCells[i].value, accent)),
              ],
            ]),
          ],
          if (vm.education.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            _pdfSectionTitle('EDUCATION', accent, fontSize: 10, bottomSpacing: 6),
            ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.4, subtitleSize: 6.8, bodySize: 6.6)),
          ],
          if (researchItems.isNotEmpty) ...[
            pw.SizedBox(height: 8),
            _pdfSectionTitle('RESEARCH EXPERIENCE', accent, fontSize: 10, bottomSpacing: 6),
            ...researchItems.map((e) => _pdfEntry(e, titleSize: 7.4, subtitleSize: 6.8, bodySize: 6.6, dateOnRight: false)),
          ],
          pw.SizedBox(height: 8),
          pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.projects.isNotEmpty)
                _buildPdfEntrySection('PROJECTS', accent, vm.projects,
                    titleFontSize: 10, entryTitleSize: 7.2,
                    entrySubtitleSize: 6.6, entryBodySize: 6.4, dateOnRight: false),
            ])),
            pw.SizedBox(width: 18),
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.certifications.isNotEmpty)
                _buildPdfEntrySection('CERTIFICATIONS', accent, vm.certifications,
                    titleFontSize: 10, entryTitleSize: 7.0,
                    entrySubtitleSize: 6.4, entryBodySize: 6.2, dateOnRight: false),
              if (vm.certifications.isNotEmpty && vm.hobbies.isNotEmpty) pw.SizedBox(height: 8),
              if (vm.hobbies.isNotEmpty)
                _buildPdfBulletSection('HOBBIES', accent, vm.hobbies,
                    titleFontSize: 10, itemFontSize: 6.8),
            ])),
          ]),
        ]),
      ),
    ));
  }

  static void _addTemplateTenPdf(pw.Document pdf, ResumeTemplateMeta meta, _ResumeTemplateVm vm) {
    final accent = PdfColor.fromInt(meta.accentColor.value);
    final skills = _allSkills(vm);
    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
      build: (_) => pw.Container(
        width: PdfPageFormat.a4.width, height: PdfPageFormat.a4.height,
        color: PdfColors.white, padding: const pw.EdgeInsets.fromLTRB(28, 28, 28, 24),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text(vm.fullName.toUpperCase(), style: pw.TextStyle(fontSize: 24, color: accent, fontWeight: pw.FontWeight.bold)),
          if (vm.role.isNotEmpty) pw.Text(vm.role.toUpperCase(), style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 10),
          pw.Container(height: 1.4, color: PdfColors.black),
          pw.SizedBox(height: 14),
          pw.Expanded(child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Container(
              width: 165,
              padding: const pw.EdgeInsets.fromLTRB(12, 12, 12, 14),
              decoration: pw.BoxDecoration(
                border: pw.Border(
                  top: pw.BorderSide(color: accent, width: 2),
                  left: pw.BorderSide(color: PdfColor.fromInt(0xffd8d8d8), width: 0.8),
                ),
              ),
              child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                if (vm.contactDetails.isNotEmpty) ...[
                  _pdfSectionTitle('CONTACT', PdfColors.black, fontSize: 10, bottomSpacing: 6),
                  ...vm.contactDetails.take(4).map((item) => _pdfLabeledRow(item, labelSize: 6.8, valueSize: 6.8)),
                ],
                if (skills.isNotEmpty) ...[
                  if (vm.contactDetails.isNotEmpty) pw.SizedBox(height: 12),
                  _pdfSectionTitle('CORE SKILLS', PdfColors.black, fontSize: 10, bottomSpacing: 6),
                  _buildPdfTagWrap(skills, accent, fontSize: 6.4),
                ],
                if (vm.hobbies.isNotEmpty) ...[
                  pw.SizedBox(height: 12),
                  _buildPdfBulletSection('HOBBIES', PdfColors.black, vm.hobbies,
                      titleFontSize: 9.2, itemFontSize: 6.4),
                ],
              ]),
            ),
            pw.SizedBox(width: 22),
            pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              if (vm.summary.isNotEmpty) ...[
                _pdfSectionTitle('PROFESSIONAL SUMMARY', PdfColors.black, fontSize: 10, bottomSpacing: 6),
                _buildPdfSummarySection(vm, fontSize: 7),
                pw.SizedBox(height: 10),
              ],
              if (vm.experiences.isNotEmpty) ...[
                _pdfSectionTitle('WORK EXPERIENCE', PdfColors.black, fontSize: 10, bottomSpacing: 6),
                ...vm.experiences.map((e) => _pdfEntry(e, titleSize: 7.5, subtitleSize: 6.8, bodySize: 6.6, dateOnRight: false)),
                pw.SizedBox(height: 10),
              ],
              if (vm.education.isNotEmpty || vm.certifications.isNotEmpty)
                pw.Expanded(child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                    if (vm.education.isNotEmpty) ...[
                      _pdfSectionTitle('ACADEMIC HISTORY', PdfColors.black, fontSize: 9.5, bottomSpacing: 6),
                      ...vm.education.map((e) => _pdfEntry(e, titleSize: 7.2, subtitleSize: 6.6, bodySize: 6.4, dateOnRight: false)),
                    ],
                  ])),
                  pw.SizedBox(width: 16),
                  pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                    if (vm.certifications.isNotEmpty) ...[
                      _pdfSectionTitle('CERTIFICATIONS', PdfColors.black, fontSize: 9.5, bottomSpacing: 6),
                      ...vm.certifications.map((e) => _pdfEntry(e, titleSize: 7.0, subtitleSize: 6.4, bodySize: 6.2, dateOnRight: false)),
                    ],
                  ])),
                ])),
              if (vm.projects.isNotEmpty) ...[
                pw.SizedBox(height: 10),
                _buildPdfEntrySection('PROJECT HIGHLIGHTS', PdfColors.black, vm.projects,
                    titleFontSize: 9.5, entryTitleSize: 7.0,
                    entrySubtitleSize: 6.4, entryBodySize: 6.2, dateOnRight: false),
              ],
            ])),
          ])),
        ]),
      ),
    ));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Utility helpers
// ─────────────────────────────────────────────────────────────────────────────

List<List<T>> _chunkItems<T>(List<T> items, int columns) {
  if (columns <= 1) return [items];
  if (items.isEmpty) return List.generate(columns, (_) => <T>[]);
  final chunkSize = (items.length / columns).ceil();
  return List.generate(columns, (index) {
    final start = index * chunkSize;
    if (start >= items.length) return <T>[];
    final end = (start + chunkSize).clamp(0, items.length);
    return items.sublist(start, end);
  });
}

List<String> _allSkills(_ResumeTemplateVm vm) =>
    [...vm.skillPrimary, ...vm.skillSecondary].where((s) => s.trim().isNotEmpty).toList();

List<_ResumeLabeledValue> _additionalSkillsAndHobbies(_ResumeTemplateVm vm) {
  final skills = _allSkills(vm);
  return [
    if (skills.isNotEmpty) _ResumeLabeledValue('Skills', skills.join(', ')),
    if (vm.hobbies.isNotEmpty) _ResumeLabeledValue('Hobbies', vm.hobbies.join(', ')),
  ];
}

String _headerContactLine(_ResumeTemplateVm vm) {
  final vals = vm.inlineContacts.isNotEmpty
      ? vm.inlineContacts
      : vm.contactDetails.map((i) => i.value).toList();
  return vals.where((s) => s.trim().isNotEmpty).join(' | ');
}

String _contactValue(_ResumeTemplateVm vm, String label) {
  for (final item in vm.contactDetails) {
    if (item.label.toLowerCase() == label.toLowerCase()) return item.value;
  }
  return '';
}

String _skillLevelFor(int index) {
  const levels = ['Expert', 'Advanced', 'Advanced', 'Proficient', 'Proficient', 'Intermediate'];
  return levels[index < levels.length ? index : levels.length - 1];
}

List<String> _referenceItems(_ResumeTemplateVm vm) {
  if (vm.certificationNames.isNotEmpty) return vm.certificationNames.take(3).toList();
  if (vm.projectNames.isNotEmpty) return vm.projectNames.take(3).toList();
  if (vm.hobbies.isNotEmpty) return vm.hobbies.take(3).toList();
  return const [];
}

List<_ResumeEntry> _researchEntries(_ResumeTemplateVm vm) {
  if (vm.projects.isNotEmpty) return vm.projects.toList();
  return vm.experiences.toList();
}

// Shared widget helpers used across templates 6-10
Widget _buildEntrySection(
  String title, Color accent, List<_ResumeEntry> entries, {
  double titleFontSize = 10, double titleBottomSpacing = 6,
  double entryTitleSize = 7.2, double entrySubtitleSize = 6.6,
  double entryBodySize = 6.4, bool divider = false, bool dateOnRight = false,
}) {
  if (entries.isEmpty) return const SizedBox.shrink();
  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    ResumeTemplateRenderer._sectionTitle(title, accent,
        fontSize: titleFontSize, bottomSpacing: titleBottomSpacing, divider: divider),
    ...entries.map((e) => ResumeTemplateRenderer._entryWithBullets(e,
        titleSize: entryTitleSize, subtitleSize: entrySubtitleSize,
        bodySize: entryBodySize, dateOnRight: dateOnRight)),
  ]);
}

pw.Widget _buildPdfEntrySection(
  String title, PdfColor accent, List<_ResumeEntry> entries, {
  double titleFontSize = 10, double titleBottomSpacing = 6,
  double entryTitleSize = 7.2, double entrySubtitleSize = 6.6,
  double entryBodySize = 6.4, bool divider = false, bool dateOnRight = false,
}) {
  if (entries.isEmpty) return pw.SizedBox();
  return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
    ResumeTemplateRenderer._pdfSectionTitle(title, accent,
        fontSize: titleFontSize, bottomSpacing: titleBottomSpacing, divider: divider),
    ...entries.map((e) => ResumeTemplateRenderer._pdfEntry(e,
        titleSize: entryTitleSize, subtitleSize: entrySubtitleSize,
        bodySize: entryBodySize, dateOnRight: dateOnRight)),
  ]);
}

Widget _buildBulletSection(
  String title, Color accent, List<String> items, {
  double titleFontSize = 10, double titleBottomSpacing = 6, double itemFontSize = 6.8,
}) {
  if (items.isEmpty) return const SizedBox.shrink();
  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    ResumeTemplateRenderer._sectionTitle(title, accent,
        fontSize: titleFontSize, bottomSpacing: titleBottomSpacing),
    ...items.map((item) => ResumeTemplateRenderer._bulletLine(item, fontSize: itemFontSize)),
  ]);
}

pw.Widget _buildPdfBulletSection(
  String title, PdfColor accent, List<String> items, {
  double titleFontSize = 10, double titleBottomSpacing = 6, double itemFontSize = 6.8,
}) {
  if (items.isEmpty) return pw.SizedBox();
  return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
    ResumeTemplateRenderer._pdfSectionTitle(title, accent,
        fontSize: titleFontSize, bottomSpacing: titleBottomSpacing),
    ...items.map((item) => ResumeTemplateRenderer._pdfBulletLine(item, fontSize: itemFontSize)),
  ]);
}

Widget _buildTagWrap(List<String> items, Color accent, {double fontSize = 6.8}) {
  if (items.isEmpty) return const SizedBox.shrink();
  return Text(items.join(', '),
      style: TextStyle(color: Colors.black, fontSize: fontSize, height: 1.35));
}

pw.Widget _buildPdfTagWrap(List<String> items, PdfColor accent, {double fontSize = 6.8}) {
  if (items.isEmpty) return pw.SizedBox();
  return pw.Text(items.join(', '),
      style: pw.TextStyle(fontSize: fontSize, lineSpacing: 1.7));
}

Widget _buildSkillLevelRows(List<String> items, Color accent, {double fontSize = 7}) {
  if (items.isEmpty) return const SizedBox.shrink();
  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    for (var i = 0; i < items.length; i++)
      Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(items[i], style: TextStyle(fontSize: fontSize, color: Colors.black))),
          Text(_skillLevelFor(i),
              style: TextStyle(fontSize: fontSize - 0.2, color: Colors.black87, fontWeight: FontWeight.w600)),
        ]),
      ),
  ]);
}

pw.Widget _buildPdfSkillLevelRows(List<String> items, PdfColor accent, {double fontSize = 7}) {
  if (items.isEmpty) return pw.SizedBox();
  return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
    for (var i = 0; i < items.length; i++)
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 4),
        child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Expanded(child: pw.Text(items[i], style: pw.TextStyle(fontSize: fontSize))),
          pw.Text(_skillLevelFor(i), style: pw.TextStyle(fontSize: fontSize - 0.2, fontWeight: pw.FontWeight.bold)),
        ]),
      ),
  ]);
}

Widget _buildAccentInfoCell(String label, String value, Color accent) {
  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label.replaceAll(':', ''),
        style: TextStyle(fontSize: 7.0, color: accent, fontWeight: FontWeight.w700)),
    const SizedBox(height: 3),
    Text(value, style: const TextStyle(fontSize: 7, color: Colors.black, height: 1.35)),
  ]);
}

pw.Widget _buildPdfAccentInfoCell(String label, String value, PdfColor accent) {
  return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
    pw.Text(label.replaceAll(':', ''),
        style: pw.TextStyle(fontSize: 7.0, color: accent, fontWeight: pw.FontWeight.bold)),
    pw.SizedBox(height: 3),
    pw.Text(value, style: const pw.TextStyle(fontSize: 7, lineSpacing: 1.8)),
  ]);
}

Widget _buildLabelSectionRow({
  required String title, required Color accent, required List<Widget> children,
  double labelWidth = 110, double titleSize = 10,
}) {
  if (children.isEmpty) return const SizedBox.shrink();
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: labelWidth, child: Text(title,
          style: TextStyle(fontSize: titleSize, color: accent, fontWeight: FontWeight.w700))),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children)),
    ]),
  );
}

pw.Widget _buildPdfLabelSectionRow({
  required String title, required PdfColor accent, required List<pw.Widget> children,
  double labelWidth = 110, double titleSize = 10,
}) {
  if (children.isEmpty) return pw.SizedBox();
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 8),
    child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.SizedBox(width: labelWidth, child: pw.Text(title,
          style: pw.TextStyle(fontSize: titleSize, color: accent, fontWeight: pw.FontWeight.bold))),
      pw.Expanded(child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: children)),
    ]),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Data classes
// ─────────────────────────────────────────────────────────────────────────────

class _ResumeLabeledValue {
  final String label;
  final String value;
  const _ResumeLabeledValue(this.label, this.value);
}

class _ResumeEntry {
  final String heading;
  final String subheading;
  final String date;
  final String body;
  final List<String> bullets;
  const _ResumeEntry({
    required this.heading,
    this.subheading = '',
    this.date = '',
    this.body = '',
    this.bullets = const [],
  });
}

class _ResumeTemplateVm {
  final String fullName;
  final String role;
  final String summary;
  final bool isSummaryBulletFormat;
  final List<String> inlineContacts;
  final List<_ResumeLabeledValue> contactDetails;
  final List<_ResumeEntry> experiences;
  final List<_ResumeEntry> education;
  final List<_ResumeEntry> projects;
  final List<_ResumeEntry> certifications;
  final List<_ResumeLabeledValue> additionalInfo;
  final List<String> hobbies;
  final List<String> skillPrimary;
  final List<String> skillSecondary;
  final List<String> certificationNames;
  final List<String> projectNames;

  const _ResumeTemplateVm({
    required this.fullName,
    required this.role,
    required this.summary,
    this.isSummaryBulletFormat = false,
    required this.inlineContacts,
    required this.contactDetails,
    required this.experiences,
    required this.education,
    required this.projects,
    required this.certifications,
    required this.additionalInfo,
    required this.hobbies,
    required this.skillPrimary,
    required this.skillSecondary,
    required this.certificationNames,
    required this.projectNames,
  });

  factory _ResumeTemplateVm.fromData({
    required int templateId,
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    required List<String> hobbies,
    required bool fillWithSampleData,
    bool preserveFullText = false,
  }) {
    final hasAnyData =
        personalInfo.fullName.trim().isNotEmpty ||
        personalInfo.info.trim().isNotEmpty ||
        personalInfo.email.trim().isNotEmpty ||
        personalInfo.phone.trim().isNotEmpty ||
        personalInfo.location.trim().isNotEmpty ||
        personalInfo.website.trim().isNotEmpty ||
        personalInfo.linkedIn.trim().isNotEmpty ||
        personalInfo.professionalSummary.trim().isNotEmpty ||
        experiences.any(_hasExperienceContent) ||
        education.any(_hasEducationContent) ||
        skills.any((s) => s.trim().isNotEmpty) ||
        projects.any(_hasProjectContent) ||
        certifications.any(_hasCertificationContent) ||
        hobbies.any((h) => h.trim().isNotEmpty);

    if (fillWithSampleData && !hasAnyData) return _sample(templateId);

    // Character limits matching CreativeTemplate
    String lim(String s, int max) => preserveFullText ? s : _cap(s, max);

    // ALL lists — no take() — show everything the user entered
    final filteredExp   = experiences.where(_hasExperienceContent).toList();
    final filteredEdu   = education.where(_hasEducationContent).toList();
    final filteredProj  = projects.where(_hasProjectContent).toList();
    final filteredCerts = certifications.where(_hasCertificationContent).toList();

    final cleanSkills  = skills.map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
    final cleanHobbies = hobbies.map((h) => h.trim()).where((h) => h.isNotEmpty).toList();

    final projectNames = filteredProj
        .map((e) => _cap(_projectDisplayTitle(e), 34))
        .where((s) => s.trim().isNotEmpty)
        .toList();
    final certNames = filteredCerts
        .map((e) => _cap(_certificationDisplayTitle(e), 34))
        .where((s) => s.trim().isNotEmpty)
        .toList();

    final additionalInfo = <_ResumeLabeledValue>[
      if (cleanSkills.isNotEmpty) _ResumeLabeledValue('Skills', cleanSkills.join(', ')),
      if (cleanHobbies.isNotEmpty) _ResumeLabeledValue('Hobbies', cleanHobbies.join(', ')),
    ];

    final contactDetails = <_ResumeLabeledValue>[
      if (personalInfo.phone.trim().isNotEmpty)   _ResumeLabeledValue('Phone',   personalInfo.phone.trim()),
      if (personalInfo.email.trim().isNotEmpty)   _ResumeLabeledValue('Email',   personalInfo.email.trim()),
      if (personalInfo.location.trim().isNotEmpty) _ResumeLabeledValue('Address', personalInfo.location.trim()),
      if (personalInfo.linkedIn.trim().isNotEmpty) _ResumeLabeledValue('LinkedIn', personalInfo.linkedIn.trim()),
      if (personalInfo.website.trim().isNotEmpty)  _ResumeLabeledValue('Website', personalInfo.website.trim()),
    ];

    final inlineContacts = <String>[
      if (personalInfo.phone.trim().isNotEmpty)    personalInfo.phone.trim(),
      if (personalInfo.email.trim().isNotEmpty)    personalInfo.email.trim(),
      if (personalInfo.linkedIn.trim().isNotEmpty) personalInfo.linkedIn.trim(),
      if (personalInfo.website.trim().isNotEmpty)  personalInfo.website.trim(),
      if (personalInfo.location.trim().isNotEmpty) personalInfo.location.trim(),
    ];

    final summary = lim(
      _firstNonEmpty([
        personalInfo.professionalSummary.trim(),
        if (filteredExp.isNotEmpty) filteredExp.first.description.trim(),
      ]) ?? '',
      _kSummaryLen,
    );

    return _ResumeTemplateVm(
      fullName: _cap(personalInfo.fullName.trim().isNotEmpty
          ? personalInfo.fullName.trim() : 'Your Name', _kNameLen),
      role: lim(_firstNonEmpty([
        personalInfo.info.trim(),
        if (filteredExp.isNotEmpty) filteredExp.first.jobTitle.trim(),
      ]) ?? '', _kRoleLen),
      summary: summary,
      isSummaryBulletFormat:
          personalInfo.isBulletFormat && _extractBullets(summary).length > 1,
      inlineContacts: inlineContacts,
      contactDetails: contactDetails,
      experiences: filteredExp.map((entry) {
        final heading = _firstNonEmpty([
          _joinNonEmpty([
            _cap(entry.jobTitle.trim(), _kJobTitleLen),
            _cap(entry.company.trim(), _kCompanyLen),
          ], separator: ' , '),
          _cap(entry.jobTitle.trim(), _kJobTitleLen),
          _cap(entry.company.trim(), _kCompanyLen),
          _cap(entry.location.trim(), _kLocationLen),
          'Experience',
        ])!;
        final description = entry.description.trim();
        final descBullets = _extractBullets(description, maxItems: 999, preserveFullText: preserveFullText);
        final bullets = heading == description
            ? const <String>[]
            : (entry.isBulletFormat && descBullets.length > 1 ? descBullets : const <String>[]);
        return _ResumeEntry(
          heading: heading,
          subheading: _joinNonEmpty([
            if (heading != entry.location.trim()) _cap(entry.location.trim(), _kLocationLen),
            if (heading != (entry.website?.trim() ?? '')) _cap(entry.website?.trim() ?? '', _kLinkLen),
          ]),
          date: _joinNonEmpty([entry.startDate.trim(), entry.endDate.trim()], separator: ' - '),
          body: (description.isNotEmpty && heading != description) &&
              (!entry.isBulletFormat || descBullets.length <= 1)
              ? lim(description, _kDescLineLen) : '',
          bullets: bullets,
        );
      }).toList(),
      education: filteredEdu.map((entry) {
        final heading = _firstNonEmpty([
          _cap(entry.degree.trim(), _kDegreeLen),
          _cap(entry.school.trim(), _kSchoolLen),
          entry.fieldOfStudy.trim(),
          entry.location.trim(),
          'Education',
        ])!;
        final descBullets = _extractBullets(entry.description, maxItems: 999, preserveFullText: preserveFullText);
        return _ResumeEntry(
          heading: heading,
          subheading: _joinNonEmpty([
            if (heading != entry.school.trim()) _cap(entry.school.trim(), _kSchoolLen),
            if (heading != entry.location.trim()) _cap(entry.location.trim(), _kLocationLen),
          ]),
          date: entry.graduationDate.trim(),
          body: !entry.isBulletFormat || descBullets.length <= 1
              ? _educationDisplayBody(entry, preserveFullText: preserveFullText) : '',
          bullets: [
            ..._educationBullets(entry, preserveFullText: preserveFullText),
            if (entry.isBulletFormat && descBullets.length > 1) ...descBullets,
          ],
        );
      }).toList(),
      projects: filteredProj.map((entry) {
        final heading      = _cap(_projectDisplayTitle(entry), _kProjectNameLen);
        final technologies = _cap(_joinNonEmpty(entry.technologies), _kTechsLen);
        final link         = _cap(entry.link?.trim() ?? '', _kLinkLen);
        final description  = entry.description.trim();
        final descBullets  = _extractBullets(description, maxItems: 999, preserveFullText: preserveFullText);
        final bullets = heading == description
            ? const <String>[]
            : (entry.isBulletFormat && descBullets.length > 1 ? descBullets : const <String>[]);
        return _ResumeEntry(
          heading: heading,
          subheading: _joinNonEmpty([
            if (heading != technologies) technologies,
            if (heading != link) link,
          ]),
          date: _joinNonEmpty([entry.startDate?.trim() ?? '', entry.endDate?.trim() ?? ''], separator: ' - '),
          body: (description.isNotEmpty && heading != description) &&
              (!entry.isBulletFormat || descBullets.length <= 1)
              ? lim(description, _kDescLineLen) : '',
          bullets: bullets,
        );
      }).toList(),
      certifications: filteredCerts.map((entry) {
        final heading  = _cap(_certificationDisplayTitle(entry), _kCertNameLen);
        final org      = _cap(entry.organization.trim(), _kCertOrgLen);
        final credId   = entry.credentialId?.trim() ?? '';
        final link     = _cap(entry.link?.trim() ?? '', _kLinkLen);
        return _ResumeEntry(
          heading: heading,
          subheading: _joinNonEmpty([
            if (heading != org) org,
            if (credId.isNotEmpty) 'Credential ID: $credId',
          ]),
          date: _joinNonEmpty([entry.issueDate.trim(), entry.expiryDate?.trim() ?? ''], separator: ' - '),
          body: link.isNotEmpty && heading != link ? 'Credential URL: $link' : '',
        );
      }).toList(),
      additionalInfo: additionalInfo,
      hobbies: cleanHobbies,
      // sidebar in template 2 uses first 5 as primary, rest as secondary
      skillPrimary:   cleanSkills.take(5).map((s) => _cap(s, _kSkillItemLen)).toList(),
      skillSecondary: cleanSkills.skip(5).map((s) => _cap(s, _kSkillItemLen)).toList(),
      certificationNames: certNames,
      projectNames: projectNames,
    );
  }

  static _ResumeTemplateVm _sample(int templateId) {
    switch (templateId) {
      case 6:
        return const _ResumeTemplateVm(
          fullName: 'Estelle Darcy', role: 'UX Designer',
          summary: 'UX designer focused on research-led product decisions, intuitive interaction flows, and polished cross-platform experiences for digital teams.',
          inlineContacts: ['123 Anywhere St, Any City', 'hello@reallygreatsite.com', 'www.reallygreatsite.com'],
          contactDetails: [_ResumeLabeledValue('Address', '123 Anywhere St, Any City'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Website', 'www.reallygreatsite.com'), _ResumeLabeledValue('Phone', '+1 (555) 210-3040')],
          experiences: [_ResumeEntry(heading: 'Senior UX Designer , Morcelle Studio', date: 'Jan 2023 - Present', bullets: ['Led mobile design improvements that reduced onboarding drop-off.', 'Translated user research into wireframes, prototypes, and testing plans.']), _ResumeEntry(heading: 'Product Designer , Instant Chartz App', date: 'Aug 2020 - Dec 2022', bullets: ['Built reusable design patterns with engineering for faster releases.', 'Facilitated usability reviews across product and growth teams.'])],
          education: [_ResumeEntry(heading: 'B.Des. in Interaction Design', subheading: 'National School of Design', date: '2016 - 2020', bullets: ['Focus on accessibility, interface systems, and prototyping.'])],
          projects: [_ResumeEntry(heading: 'E-commerce Checkout Redesign'), _ResumeEntry(heading: 'Healthcare Scheduling App')],
          certifications: [_ResumeEntry(heading: 'Google UX Design Certificate')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Prototyping, User Research, Information Architecture')],
          hobbies: ['English', 'Urdu', 'Workshop Hosting'],
          skillPrimary: ['Prototyping Tools', 'User Research', 'Information Architecture', 'Interaction Design', 'Visual Design'],
          skillSecondary: ['Usability Heuristics', 'Accessibility', 'Responsive Design', 'User Testing Tools'],
          certificationNames: ['Google UX Design Certificate'],
          projectNames: ['E-commerce Checkout Redesign', 'Healthcare Scheduling App'],
        );
      case 7:
        return const _ResumeTemplateVm(
          fullName: 'Tim Stewart', role: 'Accountant',
          summary: 'Certified accountant with experience in reconciliations, financial planning, reporting accuracy, and coaching junior accounting staff.',
          inlineContacts: ['123 Anywhere St, Any City', 'hello@reallygreatsite.com', 'www.reallygreatsite.com'],
          contactDetails: [_ResumeLabeledValue('Address', '123 Anywhere St, Any City'), _ResumeLabeledValue('Phone', '+1 (555) 345-6789'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Website', 'www.reallygreatsite.com')],
          experiences: [_ResumeEntry(heading: 'Staff Accountant , Dubone Partnership', subheading: 'New York', date: 'Nov 2019 - Present', bullets: ['Managed expense reporting and prepared month-end close support.', 'Worked closely with auditors across internal review cycles.', 'Performed financial risk analysis for future business projects.']), _ResumeEntry(heading: 'Accounting Associate , Huntington Associates', subheading: 'Philadelphia', date: 'Jun 2016 - Oct 2019', bullets: ['Oversaw ledgers, payroll inputs, and cash-flow reporting tasks.', 'Supported junior staff with documentation and quality checks.'])],
          education: [_ResumeEntry(heading: 'B.S. in Accounting', subheading: 'University of Pennsylvania', date: '2012 - 2016')],
          projects: [_ResumeEntry(heading: 'Quarterly Audit Readiness Program')],
          certifications: [_ResumeEntry(heading: 'Certified Public Accountant Track'), _ResumeEntry(heading: 'Advanced Financial Reporting')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Financial Reporting, Reconciliation, Budget Tracking')],
          hobbies: ['Reading', 'Travel'],
          skillPrimary: ['Financial Reporting', 'Tax Preparation', 'Budget Analysis'],
          skillSecondary: ['Ledger Review', 'Audit Support', 'Payroll Controls'],
          certificationNames: ['Certified Public Accountant Track', 'Advanced Financial Reporting'],
          projectNames: ['Quarterly Audit Readiness Program'],
        );
      case 8:
        return const _ResumeTemplateVm(
          fullName: 'Olivia Wilson', role: 'Senior Accountant',
          summary: 'Analytical accounting professional known for clean reporting, audit support, and operational improvements across fast-moving finance teams.',
          inlineContacts: ['hello@reallygreatsite.com', 'www.reallygreatsite.com', '123-456-7890', '123 Anywhere St, Any City'],
          contactDetails: [_ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Website', 'www.reallygreatsite.com'), _ResumeLabeledValue('Phone', '123-456-7890'), _ResumeLabeledValue('Address', '123 Anywhere St, Any City')],
          experiences: [_ResumeEntry(heading: 'Staff Accountant , Dubone Partnership', date: 'Oct 2023 - Present', bullets: ['Led audit preparation and documentation reviews for key accounts.', 'Delivered risk assessments for new business opportunities.']), _ResumeEntry(heading: 'Accounts Executive , Salford & Co.', date: 'May 2020 - Sep 2023', bullets: ['Improved reconciliations and monthly close turnaround times.', 'Worked with stakeholders to resolve invoice and payment issues.'])],
          education: [_ResumeEntry(heading: 'Bachelor of Commerce', subheading: 'City Business University', date: '2015 - 2019')],
          projects: [_ResumeEntry(heading: 'Ledger Automation Rollout')],
          certifications: [_ResumeEntry(heading: 'Certified Management Accountant')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Audit Support, Reporting, Compliance')],
          hobbies: ['Mentoring', 'Research'],
          skillPrimary: ['Account Reconciliation', 'Financial Planning', 'Compliance Reviews', 'Stakeholder Reporting'],
          skillSecondary: ['Excel Modeling', 'ERP Systems', 'Internal Controls'],
          certificationNames: ['Certified Management Accountant'],
          projectNames: ['Ledger Automation Rollout'],
        );
      case 9:
        return const _ResumeTemplateVm(
          fullName: 'Emma Ahearn', role: 'Chemist',
          summary: 'Chemistry graduate with strong laboratory practice, research support experience, and a clear interest in analytical testing and product development.',
          inlineContacts: ['+1 (555) 103-4567', 'hello@reallygreatsite.com', '103 Anywhere St., Any City'],
          contactDetails: [_ResumeLabeledValue('Phone', '+1 (555) 103-4567'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Address', '103 Anywhere St., Any City')],
          experiences: [_ResumeEntry(heading: 'Research Assistant , East State Laboratory', date: '2029 - Present', bullets: ['Supported sample preparation, testing protocols, and result logging.', 'Maintained lab safety procedures and experiment documentation.'])],
          education: [_ResumeEntry(heading: 'Bachelor of Science in Chemistry', subheading: 'East State University, Valley City', date: '2026 - 2030', bullets: ['Specialized in analytical chemistry and material testing.'])],
          projects: [_ResumeEntry(heading: 'Polymer Stability Study', body: 'Collected data, prepared samples, and summarized findings for faculty review.'), _ResumeEntry(heading: 'Water Quality Analysis', body: 'Conducted structured testing with repeatable measurement procedures.')],
          certifications: [_ResumeEntry(heading: 'Laboratory Safety Certificate')],
          additionalInfo: [_ResumeLabeledValue('Awards', 'Dean List, Research Showcase Finalist')],
          hobbies: ['Research Posters', 'Data Analysis'],
          skillPrimary: ['Laboratory Safety', 'Sample Preparation', 'Analytical Testing'],
          skillSecondary: ['Documentation', 'Quality Control'],
          certificationNames: ['Laboratory Safety Certificate'],
          projectNames: ['Polymer Stability Study', 'Water Quality Analysis'],
        );
      case 10:
        return const _ResumeTemplateVm(
          fullName: 'Laurice Moretti', role: 'System Designer',
          summary: 'Innovative systems design professional with 10 years of experience building scalable architecture, leading engineers, and aligning technical delivery with business goals.',
          inlineContacts: ['+1 (555) 143-4567', 'hello@reallygreatsite.com', '143 Anywhere St., Any City', 'www.reallygreatsite.com'],
          contactDetails: [_ResumeLabeledValue('Phone', '+1 (555) 143-4567'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Address', '143 Anywhere St., Any City'), _ResumeLabeledValue('Website', 'www.reallygreatsite.com')],
          experiences: [_ResumeEntry(heading: 'Senior System Designer', subheading: 'The IT Company', date: '2030 - 2035', bullets: ['Designed system architectures that improved operational efficiency by 30%.', 'Led a 10-person engineering team delivering scalable platform upgrades.']), _ResumeEntry(heading: 'Systems Analyst', subheading: 'Digital Core Labs', date: '2025 - 2030', bullets: ['Mapped requirements into implementation-ready technical solutions.', 'Supported governance, documentation, and performance monitoring.'])],
          education: [_ResumeEntry(heading: 'Bachelor of Systems Engineering', subheading: 'National Technology University', date: '2011 - 2015')],
          projects: [_ResumeEntry(heading: 'Platform Redesign Initiative')],
          certifications: [_ResumeEntry(heading: 'System Architecture Professional'), _ResumeEntry(heading: 'Cloud Design Certification')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Architecture, Systems Thinking, Team Leadership')],
          hobbies: ['Writing', 'Mentoring'],
          skillPrimary: ['Systems Architecture', 'Process Mapping', 'Scalable Infrastructure', 'Team Leadership'],
          skillSecondary: ['Documentation', 'Cloud Design', 'Stakeholder Alignment'],
          certificationNames: ['System Architecture Professional', 'Cloud Design Certification'],
          projectNames: ['Platform Redesign Initiative'],
        );
      case 2:
        return const _ResumeTemplateVm(
          fullName: 'Rachelle Beaudry', role: 'Finance Specialist',
          summary: 'Results-oriented finance professional with strong analytical thinking, reporting accuracy, and stakeholder communication skills.',
          inlineContacts: ['+1 (555) 123-4567', 'hello@reallygreatsite.com', 'linkedin.com/in/rachelle', 'Any City, USA'],
          contactDetails: [_ResumeLabeledValue('Address', '123 Anywhere St., Any City'), _ResumeLabeledValue('Phone', '+1 (555) 123-4567'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Website', 'www.reallygreatsite.com')],
          experiences: [_ResumeEntry(heading: 'Finance Executive , Borcelle Technologies', date: 'Jan 2023 - Present', bullets: ['Reduced reporting delays by improving monthly close workflows.', 'Built structured dashboards for management and audit reviews.']), _ResumeEntry(heading: 'Accounts Officer , Salford & Co.', date: 'Jan 2021 - Dec 2022', bullets: ['Prepared account reconciliations and vendor settlements.', 'Supported budgeting with clean operational data.'])],
          education: [_ResumeEntry(heading: 'Master of Science in Accounting', subheading: 'University of Engineering and Technology', date: 'Sep 2019 - Oct 2020', bullets: ['Specialization in accounting analytics.', 'Focus on compliance and financial planning.'])],
          projects: [],
          certifications: [_ResumeEntry(heading: 'Certified Financial Analyst'), _ResumeEntry(heading: 'Accounting & Finance Certification')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Budgeting, Risk Management, Taxation'), _ResumeLabeledValue('Certifications', 'Certified Financial Analyst, Finance Certification')],
          hobbies: ['Reading', 'Travel'],
          skillPrimary: ['Budgeting', 'Risk Management', 'Invoicing System', 'Taxation'],
          skillSecondary: ['Accounting Software', 'Finance Software', 'Data Tools'],
          certificationNames: ['Certified Financial Analyst', 'Accounting & Finance Certification'],
          projectNames: [],
        );
      case 3:
        return const _ResumeTemplateVm(
          fullName: 'Connor Hamilton', role: 'Real Estate Agent',
          summary: 'Experienced real estate professional with a strong record of building client trust, closing deals, and marketing properties effectively.',
          inlineContacts: ['123-456-7890', 'hello@reallygreatsite.com', 'reallygreatsite.com'],
          contactDetails: [_ResumeLabeledValue('Phone', '123-456-7890'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Website', 'reallygreatsite.com')],
          experiences: [_ResumeEntry(heading: 'Real Estate Agent', subheading: 'Really Great Company', date: 'June 2015 - Present', bullets: ['Negotiated complex real estate transactions.', 'Created marketing campaigns for listed properties.'])],
          education: [_ResumeEntry(heading: 'B.A. in Business Administration', subheading: 'University', date: '2010 - 2014')],
          projects: [_ResumeEntry(heading: 'Property Listing Campaigns')],
          certifications: [_ResumeEntry(heading: 'Licensed Real Estate Agent')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Negotiation, Client Service, Lead Generation')],
          hobbies: ['Travel', 'Photography'],
          skillPrimary: ['Budgeting', 'Risk Management', 'Client Relations', 'Taxation'],
          skillSecondary: ['CRM Tools', 'Marketing Platforms', 'Listing Software'],
          certificationNames: ['Licensed Real Estate Agent'],
          projectNames: ['Property Listing Campaigns'],
        );
      case 4:
        return const _ResumeTemplateVm(
          fullName: 'Sebastian Bennett', role: 'Professional Accountant',
          summary: 'Detail-driven accountant with experience in reconciliation, compliance, internal controls, and concise financial communication.',
          inlineContacts: ['123-456-7890', 'hello@reallygreatsite.com', 'reallygreatsite.com'],
          contactDetails: [_ResumeLabeledValue('Phone', '123-456-7890'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Website', 'reallygreatsite.com')],
          experiences: [_ResumeEntry(heading: 'Salford & Co. | 2033 - 2035', subheading: 'Senior Accountant', body: 'Managed audit preparation, ledger reviews, and balance accuracy across multiple reporting cycles.'), _ResumeEntry(heading: 'Borcelle Technologies | 2030 - 2033', subheading: 'Accounts Executive', body: 'Supported month-end close, payment tracking, and vendor reconciliations.')],
          education: [_ResumeEntry(heading: 'Master of Science in Accounting', subheading: 'University of Business', date: '2028 - 2030')],
          projects: [_ResumeEntry(heading: 'Reporting Automation Upgrade')],
          certifications: [_ResumeEntry(heading: 'CPA Track Certification')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Reconciliation, Compliance, Audit Support'), _ResumeLabeledValue('Certifications', 'CPA Track Certification')],
          hobbies: ['Reading', 'Research'],
          skillPrimary: ['Budgeting', 'Risk Management', 'Invoicing System'],
          skillSecondary: ['Excel', 'ERP Tools'],
          certificationNames: ['CPA Track Certification'],
          projectNames: ['Reporting Automation Upgrade'],
        );
      case 5:
        return const _ResumeTemplateVm(
          fullName: 'Zola Bekker', role: 'Marketing Strategist',
          summary: 'Creative marketing strategist with strong campaign planning, brand storytelling, and measurable digital execution experience.',
          inlineContacts: ['+123-456-7890', 'hello@reallygreatsite.com', 'Any City, ST 12345'],
          contactDetails: [_ResumeLabeledValue('Phone', '+123-456-7890'), _ResumeLabeledValue('Email', 'hello@reallygreatsite.com'), _ResumeLabeledValue('Address', '123 Anywhere St., Any City'), _ResumeLabeledValue('LinkedIn', 'www.reallygreatsite.com')],
          experiences: [_ResumeEntry(heading: 'Salford & Co. | 2033 - 2035', subheading: 'Senior Marketing Strategist', body: 'Led brand campaigns, content strategy, and performance optimization for digital channels.'), _ResumeEntry(heading: 'Borcelle Studio | 2030 - 2033', subheading: 'Campaign Executive', body: 'Built launch campaigns with audience targeting and measurable engagement goals.')],
          education: [_ResumeEntry(heading: 'Bachelor of Media & Communication', subheading: 'National Business University', date: '2016 - 2020')],
          projects: [_ResumeEntry(heading: 'Multi-channel Product Launch'), _ResumeEntry(heading: 'Brand Refresh Campaign')],
          certifications: [_ResumeEntry(heading: 'Digital Marketing Specialist')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Campaign Planning, Content Strategy, Analytics'), _ResumeLabeledValue('Projects', 'Multi-channel Product Launch, Brand Refresh Campaign')],
          hobbies: ['Writing', 'Travel'],
          skillPrimary: ['Campaign Planning', 'Brand Messaging', 'Analytics', 'SEO'],
          skillSecondary: ['CRM Tools', 'Content Systems', 'Design Collaboration'],
          certificationNames: ['Digital Marketing Specialist'],
          projectNames: ['Multi-channel Product Launch', 'Brand Refresh Campaign'],
        );
      case 1:
      default:
        return const _ResumeTemplateVm(
          fullName: 'Jacqueline Thompson', role: 'Engineering Executive',
          summary: 'Results-oriented engineering leader with experience in project delivery, process improvement, and cross-functional team execution.',
          inlineContacts: ['+1 (555) 123-4567', 'linkedin.com/in/johndoe', 'johndoe@example.com', '123 Main Street, Springfield, USA'],
          contactDetails: [_ResumeLabeledValue('Phone', '+1 (555) 123-4567'), _ResumeLabeledValue('LinkedIn', 'linkedin.com/in/johndoe'), _ResumeLabeledValue('Email', 'johndoe@example.com'), _ResumeLabeledValue('Address', '123 Main Street, Springfield, USA')],
          experiences: [_ResumeEntry(heading: 'Engineering Executive , Borcelle Technologies', date: 'Jan 2023 - Present', bullets: ['Implemented cost-effective solutions to reduce project expenses.', 'Improved delivery efficiency by streamlining team workflows.']), _ResumeEntry(heading: 'Project Engineer , Salford & Co.', date: 'Jan 2020 - Dec 2022', bullets: ['Delivered technical initiatives with clear milestone tracking.', 'Coordinated with vendors and operations teams.'])],
          education: [_ResumeEntry(heading: 'Master of Science in Mechanical Engineering', subheading: 'University of Engineering and Technology', date: 'Sep 2019 - Oct 2020', bullets: ['Specialization in advanced manufacturing.', 'Focus on sustainable engineering practices.'])],
          projects: [_ResumeEntry(heading: 'Automation Cost Optimization')],
          certifications: [_ResumeEntry(heading: 'Project Management Professional')],
          additionalInfo: [_ResumeLabeledValue('Technical Skills', 'Project Management, Structural Analysis, Robotics, CAD'), _ResumeLabeledValue('Certifications', 'Project Management Professional'), _ResumeLabeledValue('Hobbies', 'Reading, Travel, Mentoring')],
          hobbies: ['Reading', 'Travel', 'Mentoring'],
          skillPrimary: ['Project Management', 'Structural Analysis', 'Robotics', 'CAD'],
          skillSecondary: ['Process Design', 'Planning'],
          certificationNames: ['Project Management Professional'],
          projectNames: ['Automation Cost Optimization'],
        );
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Helper functions
// ─────────────────────────────────────────────────────────────────────────────

String? _firstNonEmpty(List<String> values) {
  for (final v in values) {
    final t = v.trim();
    if (t.isNotEmpty) return t;
  }
  return null;
}

String _joinNonEmpty(List<String> values, {String separator = ' | '}) =>
    values.map((s) => s.trim()).where((s) => s.isNotEmpty).join(separator);

bool _hasExperienceContent(Experience e) =>
    e.jobTitle.trim().isNotEmpty || e.company.trim().isNotEmpty ||
    e.location.trim().isNotEmpty || e.startDate.trim().isNotEmpty ||
    e.endDate.trim().isNotEmpty || e.description.trim().isNotEmpty ||
    (e.website?.trim().isNotEmpty ?? false);

bool _hasEducationContent(Education e) =>
    e.degree.trim().isNotEmpty || e.school.trim().isNotEmpty ||
    e.location.trim().isNotEmpty || e.graduationDate.trim().isNotEmpty ||
    e.gpa.trim().isNotEmpty || e.description.trim().isNotEmpty ||
    e.fieldOfStudy.trim().isNotEmpty;

bool _hasProjectContent(Project e) =>
    e.name.trim().isNotEmpty || e.description.trim().isNotEmpty ||
    e.technologies.any((t) => t.trim().isNotEmpty) ||
    (e.link?.trim().isNotEmpty ?? false) ||
    (e.startDate?.trim().isNotEmpty ?? false) ||
    (e.endDate?.trim().isNotEmpty ?? false);

bool _hasCertificationContent(Certification e) =>
    e.name.trim().isNotEmpty || e.organization.trim().isNotEmpty ||
    e.issueDate.trim().isNotEmpty || (e.expiryDate?.trim().isNotEmpty ?? false) ||
    (e.link?.trim().isNotEmpty ?? false) || (e.credentialId?.trim().isNotEmpty ?? false);

String _projectDisplayTitle(Project e) =>
    _firstNonEmpty([
      e.name.trim(),
      _joinNonEmpty(e.technologies, separator: ', '),
      e.description.trim(),
      e.link?.trim() ?? '',
      'Project',
    ]) ?? 'Project';

String _certificationDisplayTitle(Certification e) =>
    _firstNonEmpty([
      e.name.trim(),
      e.organization.trim(),
      e.credentialId?.trim() ?? '',
      e.link?.trim() ?? '',
      'Certification',
    ]) ?? 'Certification';

String _educationDisplayBody(Education education, {bool preserveFullText = false}) {
  final d = education.description.trim();
  if (d.isEmpty) return '';
  final n = d.replaceAll('\r', '\n').replaceAll('\n', ' ');
  return preserveFullText ? n : _cap(n, _kDescLineLen);
}

List<String> _extractBullets(String value, {int maxItems = 2, bool preserveFullText = false}) {
  final cleaned = value.replaceAll('\r', '\n').trim();
  if (cleaned.isEmpty) return const [];

  final parts = cleaned
      .split(RegExp(r'\n+'))
      .map((s) => s.trim().replaceFirst(
            RegExp(r'^[\u2022\u2023\u25E6\u2043\u2219\*\-\d\.]+\s*'), ''))
      .where((s) => s.isNotEmpty)
      .toList();

  if (parts.isNotEmpty) {
    final vis = preserveFullText ? parts : parts.take(maxItems).toList();
    return vis.map((s) => preserveFullText ? s : _cap(s, _kDescLineLen)).toList();
  }

  final sentences = cleaned
      .split(RegExp(r'(?<=[.!?])\s+'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
  final vis = preserveFullText ? sentences : sentences.take(maxItems).toList();
  return vis.map((s) => preserveFullText ? s : _cap(s, _kDescLineLen)).toList();
}

List<String> _educationBullets(Education education, {bool preserveFullText = false}) {
  final bullets = <String>[
    if (education.fieldOfStudy.trim().isNotEmpty) 'Field of Study: ${education.fieldOfStudy.trim()}',
    if (education.gpa.trim().isNotEmpty) 'GPA: ${education.gpa.trim()}',
  ];
  return preserveFullText
      ? bullets
      : bullets.take(2).map((s) => _cap(s, _kDescLineLen)).toList();
}