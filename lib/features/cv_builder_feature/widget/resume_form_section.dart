import 'package:flutter/material.dart';
import 'package:showskill/core/models/resume_model.dart';

class ResumeFormSection extends StatelessWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<String> hobbies;

  final Function(PersonalInfo) onPersonalInfoUpdated;
  final Function(Experience) onExperienceAdded;
  final Function(int, Experience) onExperienceUpdated;
  final Function(int) onExperienceRemoved;
  final Function(Education) onEducationAdded;
  final Function(int, Education) onEducationUpdated;
  final Function(int) onEducationRemoved;
  final Function(String) onSkillAdded;
  final Function(int, String) onSkillUpdated;
  final Function(int) onSkillRemoved;
  final Function(Project) onProjectAdded;
  final Function(int, Project) onProjectUpdated;
  final Function(int) onProjectRemoved;
  final Function(Certification) onCertificationAdded;
  final Function(int, Certification) onCertificationUpdated;
  final Function(int) onCertificationRemoved;
  final Function(String) onHobbyAdded;
  final Function(int, String) onHobbyUpdated;
  final Function(int) onHobbyRemoved;

  const ResumeFormSection({
    super.key,
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.projects,
    required this.certifications,
    required this.hobbies,
    required this.onPersonalInfoUpdated,
    required this.onExperienceAdded,
    required this.onExperienceUpdated,
    required this.onExperienceRemoved,
    required this.onEducationAdded,
    required this.onEducationUpdated,
    required this.onEducationRemoved,
    required this.onSkillAdded,
    required this.onSkillUpdated,
    required this.onSkillRemoved,
    required this.onProjectAdded,
    required this.onProjectUpdated,
    required this.onProjectRemoved,
    required this.onCertificationAdded,
    required this.onCertificationUpdated,
    required this.onCertificationRemoved,
    required this.onHobbyAdded,
    required this.onHobbyUpdated,
    required this.onHobbyRemoved,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: Implement the form UI for editing resume sections
    return Container();
  }
}
