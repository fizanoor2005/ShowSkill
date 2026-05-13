import 'package:flutter/material.dart';
import 'package:showskill/core/models/resume_model.dart';

/// Shared abstract base used by individual template implementations.
abstract class ResumeTemplate {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Certification> certifications;
  final List<Project> projects;
  final List<String> hobbies;
  final double scaleFactor;
  final bool isMobile;

  const ResumeTemplate({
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

  Widget build(BuildContext context);
}
