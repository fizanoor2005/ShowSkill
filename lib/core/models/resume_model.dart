import 'package:flutter/foundation.dart';
import 'dart:convert';

// DATA MODELS ==========
class ResumeModel {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects;
  final List<Certification> certifications;
  final List<String> hobbies;

  final String fileName;
  final int selectedTemplateIndex;

  const ResumeModel({
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.projects,
    required this.certifications,
    required this.hobbies,

    this.fileName = '',
    this.selectedTemplateIndex = 4,
  });

  factory ResumeModel.empty() {
    return ResumeModel(
      personalInfo: PersonalInfo(),
      experiences: [],
      education: [],
      skills: [],
      projects: [],
      certifications: [],
      hobbies: [],

      fileName: '',
      selectedTemplateIndex: 4,
    );
  }

  ResumeModel copyWith({
    PersonalInfo? personalInfo,
    List<Experience>? experiences,
    List<Education>? education,
    List<String>? skills,
    List<Project>? projects,
    List<Certification>? certifications,
    List<String>? hobbies,
    String? fileName,
    int? selectedTemplateIndex,
  }) {
    return ResumeModel(
      personalInfo: personalInfo ?? this.personalInfo,
      experiences: experiences ?? this.experiences,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      certifications: certifications ?? this.certifications,
      hobbies: hobbies ?? this.hobbies,

      fileName: fileName ?? this.fileName,
      selectedTemplateIndex:
          selectedTemplateIndex ?? this.selectedTemplateIndex,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personalInfo': personalInfo.toJson(),
      'experiences': experiences.map((e) => e.toJson()).toList(),
      'education': education.map((e) => e.toJson()).toList(),
      'skills': skills,
      'projects': projects.map((e) => e.toJson()).toList(),
      'certifications': certifications.map((e) => e.toJson()).toList(),
      'hobbies': hobbies,

      'fileName': fileName,
      'selectedTemplateIndex': selectedTemplateIndex,
    };
  }

  factory ResumeModel.fromJson(Map<String, dynamic> json) {
    return ResumeModel(
      personalInfo: PersonalInfo.fromJson(json['personalInfo'] ?? {}),
      experiences:
          (json['experiences'] as List?)
              ?.map((e) => Experience.fromJson(e))
              .toList() ??
          [],
      education:
          (json['education'] as List?)
              ?.map((e) => Education.fromJson(e))
              .toList() ??
          [],
      skills: (json['skills'] as List?)?.cast<String>() ?? [],
      projects:
          (json['projects'] as List?)
              ?.map((e) => Project.fromJson(e))
              .toList() ??
          [],
      certifications:
          (json['certifications'] as List?)
              ?.map((e) => Certification.fromJson(e))
              .toList() ??
          [],
      hobbies: (json['hobbies'] as List?)?.cast<String>() ?? [],
      fileName: json['fileName'] ?? '',
      selectedTemplateIndex: json['selectedTemplateIndex'] ?? 4,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResumeModel &&
        other.personalInfo == personalInfo &&
        listEquals(other.experiences, experiences) &&
        listEquals(other.education, education) &&
        listEquals(other.skills, skills) &&
        listEquals(other.projects, projects) &&
        listEquals(other.certifications, certifications) &&
        listEquals(other.hobbies, hobbies) &&
        other.fileName == fileName &&
        other.selectedTemplateIndex == selectedTemplateIndex;
  }

  @override
  int get hashCode {
    return Object.hash(
      personalInfo,
      Object.hashAll(experiences),
      Object.hashAll(education),
      Object.hashAll(skills),
      Object.hashAll(projects),
      Object.hashAll(certifications),
      Object.hashAll(hobbies),

      fileName,
      selectedTemplateIndex,
    );
  }
}

class PersonalInfo {
  final String fullName;
  final String info;
  final String email;
  final String phone;
  final String location;
  final String website;
  final String linkedIn;
  final String professionalSummary;
  // final String? profileImage;
  // final Uint8List? profileImageBytes;
  final String? profileImage; // ⭐ ADDED (path - optional)
  final Uint8List? profileImageBytes; // ⭐ ADDED (MAIN THING)
  final bool isBulletFormat;
  final List<String>? hobbies;

  const PersonalInfo({
    this.info = '',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.website = '',
    this.linkedIn = '',
    this.professionalSummary = '',
    this.profileImage,
    this.profileImageBytes,
    this.hobbies,
    this.isBulletFormat = false,
  });

  PersonalInfo copyWith({
    String? fullName,
    String? info,
    String? email,
    String? phone,
    String? location,
    String? website,
    String? linkedIn,
    String? professionalSummary,
    String? profileImage,
    Uint8List? profileImageBytes,
    List<String>? hobbies,
    bool? isBulletFormat,
  }) {
    return PersonalInfo(
      fullName: fullName ?? this.fullName,
      info: info ?? this.info,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      website: website ?? this.website,
      linkedIn: linkedIn ?? this.linkedIn,
      professionalSummary: professionalSummary ?? this.professionalSummary,
      profileImage: profileImage ?? this.profileImage,
      profileImageBytes: profileImageBytes ?? this.profileImageBytes, // ⭐ ADDED
      hobbies: hobbies ?? this.hobbies,
      isBulletFormat: isBulletFormat ?? this.isBulletFormat,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'info': info,
      'email': email,
      'phone': phone,
      'location': location,
      'website': website,
      'linkedIn': linkedIn,
      'professionalSummary': professionalSummary,
      'profileImage': profileImage,
      'profileImageBase64': profileImageBytes != null ? base64Encode(profileImageBytes!) : null,
      'hobbies': hobbies,
      'isBulletFormat': isBulletFormat,
    };
  }

  factory PersonalInfo.fromJson(Map<String, dynamic> json) {
    return PersonalInfo(
      fullName: json['fullName'] ?? '',
      info: json['info'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      location: json['location'] ?? '',
      website: json['website'] ?? '',
      linkedIn: json['linkedIn'] ?? '',
      professionalSummary: json['professionalSummary'] ?? '',
      profileImage: json['profileImage'],
      profileImageBytes: json['profileImageBase64'] != null && (json['profileImageBase64'] is String) && (json['profileImageBase64'] as String).isNotEmpty
          ? base64Decode(json['profileImageBase64'] as String)
          : null,
      hobbies: (json['hobbies'] as List?)?.cast<String>(),
      isBulletFormat: json['isBulletFormat'] ?? false,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PersonalInfo &&
        other.fullName == fullName &&
        other.info == info &&
        other.email == email &&
        other.phone == phone &&
        other.location == location &&
        other.website == website &&
        other.linkedIn == linkedIn &&
        other.professionalSummary == professionalSummary &&
        other.profileImage == profileImage &&
        other.profileImageBytes == profileImageBytes &&
        other.isBulletFormat == isBulletFormat; // ⭐ ADDED
  }

  @override
  int get hashCode {
    return Object.hash(
      fullName,
      info,
      email,
      phone,
      location,
      website,
      linkedIn,
      professionalSummary,
      profileImage,
      profileImageBytes,
      isBulletFormat,
    );
  }

  // hobbies is now a real field
}

class Experience {
  final String jobTitle;
  final String company;
  final String location;
  final String startDate;
  final String endDate;
  final String description;
  final String? website;

  final bool isBulletFormat;

  const Experience({
    this.jobTitle = '',
    this.company = '',
    this.location = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
    this.website,
    this.isBulletFormat = true,
  });

  Experience copyWith({
    String? jobTitle,
    String? company,
    String? location,
    String? startDate,
    String? endDate,
    String? description,
    String? website,
    bool? isBulletFormat,
  }) {
    return Experience(
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
      website: website ?? this.website,
      isBulletFormat: isBulletFormat ?? this.isBulletFormat,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobTitle': jobTitle,
      'company': company,
      'location': location,
      'startDate': startDate,
      'endDate': endDate,
      'description': description,
      'website': website,
      'isBulletFormat': isBulletFormat,
    };
  }

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      jobTitle: json['jobTitle'] ?? '',
      company: json['company'] ?? '',
      location: json['location'] ?? '',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
      description: json['description'] ?? '',
      website: json['website'],
      isBulletFormat: json['isBulletFormat'] ?? true,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Experience &&
        other.jobTitle == jobTitle &&
        other.company == company &&
        other.location == location &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.description == description &&
        other.website == website &&
        other.isBulletFormat == isBulletFormat;
  }

  @override
  int get hashCode {
    return Object.hash(
      jobTitle,
      company,
      location,
      startDate,
      endDate,
      description,
      website,
      isBulletFormat,
    );
  }
}

class Education {
  final String degree;
  final String school;
  final String location;
  final String graduationDate;
  final String gpa;
  final String description;
  final String fieldOfStudy; // ADDED FIELD

  final bool isBulletFormat;

  const Education({
    this.degree = '',
    this.school = '',
    this.location = '',
    this.graduationDate = '',
    this.gpa = '',
    this.description = '',
    this.fieldOfStudy = '', // ADDED FIELD
    this.isBulletFormat = true,
  });

  Education copyWith({
    String? degree,
    String? school,
    String? location,
    String? graduationDate,
    String? gpa,
    String? description,
    String? fieldOfStudy, // ADDED FIELD
    bool? isBulletFormat,
  }) {
    return Education(
      degree: degree ?? this.degree,
      school: school ?? this.school,
      location: location ?? this.location,
      graduationDate: graduationDate ?? this.graduationDate,
      gpa: gpa ?? this.gpa,
      description: description ?? this.description,
      fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy, // ADDED FIELD
      isBulletFormat: isBulletFormat ?? this.isBulletFormat,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'degree': degree,
      'school': school,
      'location': location,
      'graduationDate': graduationDate,
      'gpa': gpa,
      'description': description,
      'fieldOfStudy': fieldOfStudy, // ADDED FIELD
      'isBulletFormat': isBulletFormat,
    };
  }

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      school: json['school'] ?? '',
      location: json['location'] ?? '',
      graduationDate: json['graduationDate'] ?? '',
      gpa: json['gpa'] ?? '',
      description: json['description'] ?? '',
      fieldOfStudy: json['fieldOfStudy'] ?? '', // ADDED FIELD
      isBulletFormat: json['isBulletFormat'] ?? true,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Education &&
        other.degree == degree &&
        other.school == school &&
        other.location == location &&
        other.graduationDate == graduationDate &&
        other.gpa == gpa &&
        other.description == description &&
        other.fieldOfStudy == fieldOfStudy &&
        other.isBulletFormat == isBulletFormat; // ADDED FIELD
  }

  @override
  int get hashCode {
    return Object.hash(
      degree,
      school,
      location,
      graduationDate,
      gpa,
      description,
      fieldOfStudy, // ADDED FIELD
      isBulletFormat,
    );
  }
}

class Project {
  final String name;
  final String description;
  final List<String> technologies; // CHANGED FROM String? to List<String>
  final String? link;
  final String? startDate;
  final String? endDate;

  final bool isBulletFormat;

  const Project({
    this.name = '',
    this.description = '',
    this.technologies = const [], // CHANGED DEFAULT VALUE
    this.link,
    this.startDate,
    this.endDate,
    this.isBulletFormat = true,
  });

  Project copyWith({
    String? name,
    String? description,
    List<String>? technologies, // UPDATED TYPE
    String? link,
    String? startDate,
    String? endDate,
    bool? isBulletFormat,
  }) {
    return Project(
      name: name ?? this.name,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies, // UPDATED
      link: link ?? this.link,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isBulletFormat: isBulletFormat ?? this.isBulletFormat,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'technologies': technologies, // UPDATED
      'link': link,
      'startDate': startDate,
      'endDate': endDate,
      'isBulletFormat': isBulletFormat,
    };
  }

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      technologies:
          (json['technologies'] as List?)?.cast<String>() ?? [], // UPDATED
      link: json['link'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      isBulletFormat: json['isBulletFormat'] ?? true,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Project &&
        other.name == name &&
        other.description == description &&
        listEquals(other.technologies, technologies) && // UPDATED COMPARISON
        other.link == link &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.isBulletFormat == isBulletFormat;
  }

  @override
  int get hashCode {
    return Object.hash(
      name,
      description,
      Object.hashAll(technologies), // UPDATED HASH
      link,
      startDate,
      endDate,
      isBulletFormat,
    );
  }
}

class Certification {
  final String name;
  final String organization;
  final String issueDate;
  final String? expiryDate;
  final String? link;
  final String? credentialId;

  const Certification({
    this.name = '',
    this.organization = '',
    this.issueDate = '',
    this.expiryDate,
    this.link,
    this.credentialId,
  });

  Certification copyWith({
    String? name,
    String? organization,
    String? issueDate,
    String? expiryDate,
    String? link,
    String? credentialId,
  }) {
    return Certification(
      name: name ?? this.name,
      organization: organization ?? this.organization,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
      link: link ?? this.link,
      credentialId: credentialId ?? this.credentialId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'organization': organization,
      'issueDate': issueDate,
      'expiryDate': expiryDate,
      'link': link,
      'credentialId': credentialId,
    };
  }

  factory Certification.fromJson(Map<String, dynamic> json) {
    return Certification(
      name: json['name'] ?? '',
      organization: json['organization'] ?? '',
      issueDate: json['issueDate'] ?? '',
      expiryDate: json['expiryDate'],
      link: json['link'],
      credentialId: json['credentialId'],
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Certification &&
        other.name == name &&
        other.organization == organization &&
        other.issueDate == issueDate &&
        other.expiryDate == expiryDate &&
        other.link == link &&
        other.credentialId == credentialId;
  }

  @override
  int get hashCode {
    return Object.hash(
      name,
      organization,
      issueDate,
      expiryDate,
      link,
      credentialId,
    );
  }
}
