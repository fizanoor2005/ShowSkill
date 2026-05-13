import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/controller/resume_controller.dart';
import 'package:showskill/core/models/resume_model.dart';
import 'package:showskill/features/resume_builder_feature/resume_template/resume_template_renderer.dart';

class Template10 extends StatelessWidget {
  final PersonalInfo? personalInfo;
  final List<Experience>? experiences;
  final List<Education>? education;
  final List<String>? skills;
  final List<Project>? projects;
  final List<Certification>? certifications;
  final List<String>? hobbies;
  final bool fillWithSampleData;

  const Template10({
    super.key,
    this.personalInfo,
    this.experiences,
    this.education,
    this.skills,
    this.projects,
    this.certifications,
    this.hobbies,
    this.fillWithSampleData = true,
  });

  @override
  Widget build(BuildContext context) {
    final resume = _resolveResume(context);
    return ResumeTemplateRenderer.buildPreview(
      templateId: 5,
      personalInfo: personalInfo ?? resume.personalInfo,
      experiences: experiences ?? resume.experiences,
      education: education ?? resume.education,
      skills: skills ?? resume.skills,
      projects: projects ?? resume.projects,
      certifications: certifications ?? resume.certifications,
      hobbies: hobbies ?? resume.hobbies,
      fillWithSampleData: fillWithSampleData,
    );
  }

  ResumeModel _resolveResume(BuildContext context) {
    try {
      return Provider.of<ResumeController>(context, listen: true).resume;
    } catch (_) {
      return ResumeModel.empty();
    }
  }
}
