import 'package:showskill/core/uitls/download_helper.dart' as download_helper;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:open_file/open_file.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showskill/core/models/file_parser_service.dart';
import 'package:showskill/core/models/resume_model.dart';
import 'package:showskill/core/models/storage_service.dart';
import 'package:showskill/features/cv_builder_feature/widget/pdf_generator.dart';

class ResumeController extends ChangeNotifier {
  ResumeModel _resume = ResumeModel.empty();
  int _selectedIndex = 0;
  int _pressedIndex = 0;
  bool _isClicked = false;
  bool _isHovered = false;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isUploading = false;

  // ========== LÍVE PREVIEW PROPERTIES ==========
  ScrollController previewScrollController = ScrollController();
  double zoomScale = 1.0;
  // ============================================

  final StorageService _storageService = StorageService();
  final FileParserService _fileParserService = FileParserService();

  BuildContext? _currentContext;
  int clearVersion = 0;
  bool _suppressSaving = false;

  // Template designs mapping with better organization
  static const Map<int, String> _templateDesigns = {
    0: 'creative',
    1: 'basic',
    2: 'modern',
    3: 'executive', // Changed from 'ex' to 'executive'
    4: 'simple',
    5: 'professional',
    6: 'minimalist', // Changed duplicate 'professional' to 'minimalist'
    7: 'technical', // Changed 'modern' to 'technical'
    8: 'academic', // Changed 'modern' to 'academic'
    9: 'portfolio', // Added
    10: 'innovative', // Added
    11: 'colorful', // Added
    12: 'classic', // Added
    13: 'traditional', // Added
    14: 'functional', // Added
    15: 'hybrid', // Added
    16: 'visual', // Added
    17: 'compact', // Added
    18: 'clean professional', // Added
  };

  // Getters
  ResumeModel get resume => _resume;
  int get selectedIndex => _selectedIndex;
  int get pressedIndex => _pressedIndex;
  bool get isClicked => _isClicked;
  bool get isHovered => _isHovered;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  bool get isUploading => _isUploading;

  PersonalInfo get personalInfo => _resume.personalInfo;
  List<Experience> get experiences => _resume.experiences;
  List<Education> get education => _resume.education;
  List<String> get skills => _resume.skills;
  List<Project> get projects => _resume.projects;
  List<Certification> get certifications => _resume.certifications;
  List<String> get hobbies => _resume.hobbies;

  String get selectedTemplateDesign =>
      _templateDesigns[_resume.selectedTemplateIndex] ?? 'simple';

  ResumeController() {
    _initializeData();
  }

  Future<void> _initializeData() async {
    await loadData();
  }

  // UI State Management
  void setSelectedIndex(int index) {
    if (_selectedIndex != index) {
      _selectedIndex = index;
      notifyListeners();
    }
  }

  void setPressedIndex(int index) {
    if (_pressedIndex != index) {
      _pressedIndex = index;
      notifyListeners();
    }
  }

  void setIsClicked(bool value) {
    if (_isClicked != value) {
      _isClicked = value;
      notifyListeners();
    }
  }

  void setIsHovered(bool value) {
    if (_isHovered != value) {
      _isHovered = value;
      notifyListeners();
    }
  }

  void setContext(BuildContext context) {
    _currentContext = context;
  }

  // ========== LIVE PREVIEW METHODS ==========
  void zoomInPreview() {
    zoomScale = (zoomScale * 1.1).clamp(0.5, 3.0);
    notifyListeners();
  }

  void zoomOutPreview() {
    zoomScale = (zoomScale / 1.1).clamp(0.5, 3.0);
    notifyListeners();
  }

  void resetZoom() {
    zoomScale = 1.0;
    notifyListeners();
  }

  void setTemplateDesign(String templateName) {
    // Find the key for the template name
    int? templateKey;
    _templateDesigns.forEach((key, value) {
      if (value == templateName) {
        templateKey = key;
      }
    });

    if (templateKey != null && _resume.selectedTemplateIndex != templateKey) {
      _resume = _resume.copyWith(selectedTemplateIndex: templateKey!);
      notifyListeners();
    }
  }
  // =========================================

  // File Operations
  Future<void> pickFile() async {
    try {
      _isUploading = true;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 100));

      final parsedData = await _fileParserService.pickAndParseFile();

      if (parsedData != null && parsedData.isNotEmpty) {
        _updateResumeWithParsedData(parsedData);

        _resume = _resume.copyWith(
          fileName: parsedData['fileName']?.toString() ?? 'uploaded_cv.pdf',
        );

        await _saveResumeData();

        _selectedIndex = 1;
        notifyListeners();

        _showUploadSuccess();
      } else {
        _showUploadError("No file selected or file could not be read");
      }
    } catch (e) {
      _showUploadError("Failed to process file: ${e.toString()}");
    } finally {
      _isUploading = false;
      notifyListeners();
    }
  }

  void _updateResumeWithParsedData(Map<String, dynamic> parsedData) {
    // Update Personal Info with null safety and trimming
    final personalInfo = _resume.personalInfo.copyWith(
      fullName:
          _getSafeString(parsedData['fullName']) ??
          _resume.personalInfo.fullName,
      email: _getSafeString(parsedData['email']) ?? _resume.personalInfo.email,
      phone: _getSafeString(parsedData['phone']) ?? _resume.personalInfo.phone,
      location:
          _getSafeString(parsedData['location']) ??
          _resume.personalInfo.location,
      website:
          _getSafeString(parsedData['website']) ?? _resume.personalInfo.website,
      linkedIn:
          _getSafeString(parsedData['linkedIn']) ??
          _resume.personalInfo.linkedIn,
      professionalSummary:
          _getSafeString(parsedData['summary']) ??
          _resume.personalInfo.professionalSummary,
    );

    // Update Experiences
    final List<Experience> newExperiences = _parseExperiences(
      parsedData['experiences'] ?? [],
    );

    // Update Education
    final List<Education> newEducation = _parseEducation(
      parsedData['education'] ?? [],
    );

    // Update Skills
    final List<String> newSkills = _parseSkills(parsedData['skills'] ?? []);

    _resume = _resume.copyWith(
      personalInfo: personalInfo,
      experiences: newExperiences.isNotEmpty
          ? newExperiences
          : _resume.experiences,
      education: newEducation.isNotEmpty ? newEducation : _resume.education,
      skills: newSkills.isNotEmpty ? newSkills : _resume.skills,
    );
  }

  // Helper methods for parsing
  String? _getSafeString(dynamic value) {
    if (value == null) return null;
    final str = value.toString().trim();
    return str.isEmpty ? null : str;
  }

  List<Experience> _parseExperiences(List<dynamic> parsedExperiences) {
    return parsedExperiences
        .map((exp) {
          return Experience(
            jobTitle: _getSafeString(exp['jobTitle']) ?? '',
            company: _getSafeString(exp['company']) ?? '',
            location: _getSafeString(exp['location']) ?? '',
            startDate: _getSafeString(exp['startDate']) ?? '',
            endDate: _getSafeString(exp['endDate']) ?? '',
            description: _getSafeString(exp['description']) ?? '',
          );
        })
        .where((exp) => exp.jobTitle.isNotEmpty || exp.company.isNotEmpty)
        .toList();
  }

  List<Education> _parseEducation(List<dynamic> parsedEducation) {
    return parsedEducation
        .map((edu) {
          return Education(
            degree: _getSafeString(edu['degree']) ?? '',
            school: _getSafeString(edu['school']) ?? '',
            location: _getSafeString(edu['location']) ?? '',
            graduationDate: _getSafeString(edu['graduationDate']) ?? '',
            gpa: _getSafeString(edu['gpa']) ?? '',
          );
        })
        .where((edu) => edu.degree.isNotEmpty || edu.school.isNotEmpty)
        .toList();
  }

  List<String> _parseSkills(List<dynamic> parsedSkills) {
    return parsedSkills
        .map((skill) => _getSafeString(skill))
        .where((skill) => skill != null && skill.isNotEmpty)
        .cast<String>()
        .toList();
  }

  // Notification Methods
  void _showUploadSuccess() {
    if (_currentContext != null && _currentContext!.mounted) {
      ScaffoldMessenger.of(_currentContext!).showSnackBar(
        const SnackBar(
          content: Text(
            'CV uploaded successfully! Your data has been extracted and filled in the forms.',
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  void _showUploadError(String error) {
    if (_currentContext != null && _currentContext!.mounted) {
      ScaffoldMessenger.of(_currentContext!).showSnackBar(
        SnackBar(
          content: Text('Upload Error: $error'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  // Data Persistence
  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _resume = await _storageService.getResumeData();
    } catch (e) {
      _resume = ResumeModel.empty();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveResumeData() async {
    if (_isSaving) return;
    if (_suppressSaving) {
      print('💤 _saveResumeData suppressed');
      return;
    }

    _isSaving = true;
    notifyListeners();

    try {
      await _storageService.saveResumeData(_resume);
    } catch (e) {
      // Log error but don't show UI notification for background saves
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  /// Discard all data and suppress any automatic saves while clearing.
  Future<void> discardAndClear() async {
    _suppressSaving = true;
    try {
      _resume = ResumeModel.empty();
      notifyListeners();

      // Clear persisted storage
      try {
        await _storageService.clearAllData();
        final sp = await SharedPreferences.getInstance();
        // Remove legacy/separate profile image keys as well
        if (sp.containsKey('profile_image_base64')) {
          await sp.remove('profile_image_base64');
        }
        if (sp.containsKey('profile_image_path')) {
          final storedPath = sp.getString('profile_image_path');
          if (storedPath != null && storedPath.isNotEmpty) {
            try {
              final f = File(storedPath);
              if (await f.exists()) await f.delete();
            } catch (e) {
              // ignore file deletion errors
            }
          }
          await sp.remove('profile_image_path');
        }
        final stillHas =
            sp.containsKey('resume_data') ||
            sp.containsKey('profile_image_base64') ||
            sp.containsKey('profile_image_path');
        print('🗑️ discardAndClear - final keys present: $stillHas');
      } catch (e) {
        print('❌ discardAndClear error: $e');
      }
    } finally {
      // small delay to avoid races with UI events that might trigger saves
      await Future.delayed(const Duration(milliseconds: 150));
      _suppressSaving = false;
    }
  }

  Future<void> saveResume(BuildContext context) async {
    await _saveResumeData();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resume saved successfully!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // PDF Generation
  Future<void> downloadPDF(
    BuildContext context, {
    Future<Uint8List> Function()? pdfBuilder,
    String? templateDesignOverride,
    String documentName = 'CV',
  }) async {
    bool showError = true;

    try {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(color: Color(0xffFF6500)),
        ),
      );

      await _saveResumeData();

      final pdfBytes = pdfBuilder != null
          ? await pdfBuilder()
          : await PdfGenerator.generateResumePDFBytes(
              personalInfo: _resume.personalInfo,
              experiences: _resume.experiences,
              education: _resume.education,
              skills: _resume.skills,
              hobbies: _resume.hobbies,
              projects: _resume.projects,
              certifications: _resume.certifications,
              templateDesign: templateDesignOverride ?? selectedTemplateDesign,
            );

      if (context.mounted) {
        context.pop();
      }

      // Save file to device using platform helpers (web triggers browser download).
      final baseName = _resume.personalInfo.fullName.isNotEmpty
          ? _resume.personalInfo.fullName.replaceAll(' ', '_')
          : 'resume';
      final filename = '${baseName}_${documentName.toLowerCase()}.pdf';
      final savedPath = await download_helper.downloadFile(pdfBytes, filename);

      if (savedPath == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to save PDF to device.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        if (context.mounted) {
          // Show an alert dialog with the saved path (web returns 'web' so only show generic message there)
          showDialog(
            context: context,
            builder: (ctx) {
              return AlertDialog(
                backgroundColor: Colors.white,
                title: const Text(
                  'Download Completed',
                  style: TextStyle(
                    color: Color(0xffff6900),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                content: Text(
                  savedPath == 'web'
                      ? 'Your $documentName has been successfully downloaded to your browser downloads folder as "${filename}".'
                      : 'Your $documentName has been successfully downloaded as "${filename}".',
                  // saved to:\n$savedPath'
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
                actions: [
                  TextButton(
                    onPressed: () async {
                      Navigator.of(ctx).pop();
                      if (savedPath == 'web') {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Open not available on web. Please check your browser downloads.',
                            ),
                          ),
                        );
                        return;
                      }

                      try {
                        final f = File(savedPath);
                        if (await f.exists()) {
                          await OpenFile.open(savedPath);
                        } else {
                          ScaffoldMessenger.of(ctx).showSnackBar(
                            SnackBar(
                              content: Text('File not found: $savedPath'),
                            ),
                          );
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Failed to open file: ${e.toString()}',
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      'Open $documentName',
                      style: TextStyle(color: Color(0xffff6900)),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffff6900),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text(
                      'OK',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              );
            },
          );
        }
      }
      showError = false;
    } catch (e) {
      if (context.mounted) {
        context.pop();
        if (showError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to generate PDF: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  // Data Management Methods with improved performance
  void updatePersonalInfo(PersonalInfo newInfo) {
    if (_resume.personalInfo != newInfo) {
      _resume = _resume.copyWith(personalInfo: newInfo);
      _saveResumeData();
      notifyListeners();
    }
  }

  /// Update personal info in-memory for immediate preview without
  /// triggering a save to persistent storage. Use this when the UI
  /// needs to reflect changes (like image selection) instantly.
  void previewUpdatePersonalInfo(PersonalInfo newInfo) {
    if (_resume.personalInfo != newInfo) {
      _resume = _resume.copyWith(personalInfo: newInfo);
      notifyListeners();
    }
  }

  // Experience Methods
  void addExperience(Experience experience) {
    final newExperiences = List<Experience>.from(_resume.experiences)
      ..add(experience);
    _resume = _resume.copyWith(experiences: newExperiences);
    _saveResumeData();
    notifyListeners();
  }

  void updateExperience(int index, Experience experience) {
    if (index >= 0 &&
        index < _resume.experiences.length &&
        _resume.experiences[index] != experience) {
      final newExperiences = List<Experience>.from(_resume.experiences);
      newExperiences[index] = experience;
      _resume = _resume.copyWith(experiences: newExperiences);
      _saveResumeData();
      notifyListeners();
    }
  }

  /// Update experience in-memory for immediate preview without saving to storage.
  void previewUpdateExperience(int index, Experience experience) {
    if (index >= 0 && index < _resume.experiences.length) {
      final newExperiences = List<Experience>.from(_resume.experiences);
      newExperiences[index] = experience;
      _resume = _resume.copyWith(experiences: newExperiences);
      notifyListeners();
    }
  }

  void removeExperience(int index) {
    if (index >= 0 && index < _resume.experiences.length) {
      final newExperiences = List<Experience>.from(_resume.experiences);
      newExperiences.removeAt(index);
      _resume = _resume.copyWith(experiences: newExperiences);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Education Methods
  void addEducation(Education education) {
    final newEducation = List<Education>.from(_resume.education)
      ..add(education);
    _resume = _resume.copyWith(education: newEducation);
    _saveResumeData();
    notifyListeners();
  }

  void updateEducation(int index, Education education) {
    if (index >= 0 &&
        index < _resume.education.length &&
        _resume.education[index] != education) {
      final newEducation = List<Education>.from(_resume.education);
      newEducation[index] = education;
      _resume = _resume.copyWith(education: newEducation);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeEducation(int index) {
    if (index >= 0 && index < _resume.education.length) {
      final newEducation = List<Education>.from(_resume.education);
      newEducation.removeAt(index);
      _resume = _resume.copyWith(education: newEducation);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Skills Methods
  void addSkill(String skill) {
    final trimmedSkill = skill.trim();
    // Allow adding an empty placeholder so the UI can show a focused entry
    if (trimmedSkill.isEmpty) {
      final newSkills = List<String>.from(_resume.skills)..add("");
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
      return;
    }

    if (trimmedSkill.isNotEmpty && !_resume.skills.contains(trimmedSkill)) {
      final newSkills = List<String>.from(_resume.skills)..add(trimmedSkill);
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
    }
  }

  void updateSkill(int index, String skill) {
    final trimmedSkill = skill.trim();
    if (index >= 0 &&
        index < _resume.skills.length &&
        _resume.skills[index] != trimmedSkill &&
        trimmedSkill.isNotEmpty) {
      final newSkills = List<String>.from(_resume.skills);
      newSkills[index] = trimmedSkill;
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeSkill(int index) {
    if (index >= 0 && index < _resume.skills.length) {
      final newSkills = List<String>.from(_resume.skills);
      newSkills.removeAt(index);
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Reorder skill from oldIndex to newIndex within the skills list
  void reorderSkill(int oldIndex, int newIndex) {
    if (oldIndex >= 0 &&
        oldIndex < _resume.skills.length &&
        newIndex >= 0 &&
        newIndex <= _resume.skills.length) {
      final newSkills = List<String>.from(_resume.skills);
      final item = newSkills.removeAt(oldIndex);
      // If removing earlier index shifts target, adjust
      final insertIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
      newSkills.insert(insertIndex, item);
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Reorder experience from oldIndex to newIndex within the experiences list
  void reorderExperience(int oldIndex, int newIndex) {
    if (oldIndex >= 0 &&
        oldIndex < _resume.experiences.length &&
        newIndex >= 0 &&
        newIndex <= _resume.experiences.length) {
      final newList = List<Experience>.from(_resume.experiences);
      final item = newList.removeAt(oldIndex);
      final insertIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
      newList.insert(insertIndex, item);
      _resume = _resume.copyWith(experiences: newList);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Reorder education from oldIndex to newIndex within the education list
  void reorderEducation(int oldIndex, int newIndex) {
    if (oldIndex >= 0 &&
        oldIndex < _resume.education.length &&
        newIndex >= 0 &&
        newIndex <= _resume.education.length) {
      final newList = List<Education>.from(_resume.education);
      final item = newList.removeAt(oldIndex);
      final insertIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
      newList.insert(insertIndex, item);
      _resume = _resume.copyWith(education: newList);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Reorder hobby from oldIndex to newIndex within the hobbies list
  void reorderHobby(int oldIndex, int newIndex) {
    if (oldIndex >= 0 &&
        oldIndex < _resume.hobbies.length &&
        newIndex >= 0 &&
        newIndex <= _resume.hobbies.length) {
      final newHobbies = List<String>.from(_resume.hobbies);
      final item = newHobbies.removeAt(oldIndex);
      final insertIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
      newHobbies.insert(insertIndex, item);
      _resume = _resume.copyWith(hobbies: newHobbies);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Reorder project from oldIndex to newIndex within the projects list
  void reorderProject(int oldIndex, int newIndex) {
    if (oldIndex >= 0 &&
        oldIndex < _resume.projects.length &&
        newIndex >= 0 &&
        newIndex <= _resume.projects.length) {
      final newList = List<Project>.from(_resume.projects);
      final item = newList.removeAt(oldIndex);
      final insertIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
      newList.insert(insertIndex, item);
      _resume = _resume.copyWith(projects: newList);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Reorder certification from oldIndex to newIndex within the certifications list
  void reorderCertification(int oldIndex, int newIndex) {
    if (oldIndex >= 0 &&
        oldIndex < _resume.certifications.length &&
        newIndex >= 0 &&
        newIndex <= _resume.certifications.length) {
      final newList = List<Certification>.from(_resume.certifications);
      final item = newList.removeAt(oldIndex);
      final insertIndex = newIndex > oldIndex ? newIndex - 1 : newIndex;
      newList.insert(insertIndex, item);
      _resume = _resume.copyWith(certifications: newList);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Projects Methods
  void addProject(Project project) {
    final newProjects = List<Project>.from(_resume.projects)..add(project);
    _resume = _resume.copyWith(projects: newProjects);
    _saveResumeData();
    notifyListeners();
  }

  void updateProject(int index, Project project) {
    if (index >= 0 &&
        index < _resume.projects.length &&
        _resume.projects[index] != project) {
      final newProjects = List<Project>.from(_resume.projects);
      newProjects[index] = project;
      _resume = _resume.copyWith(projects: newProjects);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeProject(int index) {
    if (index >= 0 && index < _resume.projects.length) {
      final newProjects = List<Project>.from(_resume.projects);
      newProjects.removeAt(index);
      _resume = _resume.copyWith(projects: newProjects);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Certifications Methods
  void addCertification(Certification certification) {
    final newCertifications = List<Certification>.from(_resume.certifications)
      ..add(certification);
    _resume = _resume.copyWith(certifications: newCertifications);
    _saveResumeData();
    notifyListeners();
  }

  void updateCertification(int index, Certification certification) {
    if (index >= 0 &&
        index < _resume.certifications.length &&
        _resume.certifications[index] != certification) {
      final newCertifications = List<Certification>.from(
        _resume.certifications,
      );
      newCertifications[index] = certification;
      _resume = _resume.copyWith(certifications: newCertifications);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeCertification(int index) {
    if (index >= 0 && index < _resume.certifications.length) {
      final newCertifications = List<Certification>.from(
        _resume.certifications,
      );
      newCertifications.removeAt(index);
      _resume = _resume.copyWith(certifications: newCertifications);
      _saveResumeData();
      notifyListeners();
    }
  }

  void addHobby(String hobby) {
    final trimmed = hobby.trim();
    // Allow adding an empty placeholder so the UI can show a focused entry
    if (trimmed.isEmpty) {
      final newHobbies = List<String>.from(_resume.hobbies)..add("");
      _resume = _resume.copyWith(
        hobbies: newHobbies,
        personalInfo: _resume.personalInfo.copyWith(hobbies: newHobbies),
      );
      print('addHobby: added empty placeholder -> hobbies: $newHobbies');
      _saveResumeData();
      notifyListeners();
      return;
    }

    if (trimmed.isNotEmpty && !_resume.hobbies.contains(trimmed)) {
      final newHobbies = List<String>.from(_resume.hobbies)..add(trimmed);
      _resume = _resume.copyWith(
        hobbies: newHobbies,
        personalInfo: _resume.personalInfo.copyWith(hobbies: newHobbies),
      );
      print('addHobby: added "$trimmed" -> hobbies: $newHobbies');
      print('personalInfo.hobbies after add: ${_resume.personalInfo.hobbies}');
      _saveResumeData();
      notifyListeners();
    }
  }

  void updateHobby(int index, String hobby) {
    final trimmed = hobby.trim();
    if (index >= 0 &&
        index < _resume.hobbies.length &&
        _resume.hobbies[index] != trimmed &&
        trimmed.isNotEmpty) {
      final newHobbies = List<String>.from(_resume.hobbies);
      newHobbies[index] = trimmed;
      _resume = _resume.copyWith(
        hobbies: newHobbies,
        personalInfo: _resume.personalInfo.copyWith(hobbies: newHobbies),
      );
      print('updateHobby: index $index -> "$trimmed" -> hobbies: $newHobbies');
      print(
        'personalInfo.hobbies after update: ${_resume.personalInfo.hobbies}',
      );
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeHobby(int index) {
    if (index >= 0 && index < _resume.hobbies.length) {
      final newHobbies = List<String>.from(_resume.hobbies);
      newHobbies.removeAt(index);
      _resume = _resume.copyWith(
        hobbies: newHobbies,
        personalInfo: _resume.personalInfo.copyWith(hobbies: newHobbies),
      );
      print('removeHobby: removed index $index -> hobbies: $newHobbies');
      print(
        'personalInfo.hobbies after remove: ${_resume.personalInfo.hobbies}',
      );
      _saveResumeData();
      notifyListeners();
    }
  }

  // In your controller class
  void downloadResume() {
    // Trigger PDF generation using the stored context (if available).
    // This is used by the preview's Download button which passes no BuildContext.
    if (_currentContext != null) {
      // Call the existing downloadPDF method which handles showing dialogs and sharing.
      downloadPDF(_currentContext!);
    } else {
      print(
        'downloadResume: no context available. Call setContext(context) first.',
      );
    }
  }

  // Template Methods
  void selectTemplate(int index) {
    // Use the template id directly so UI template ids (1-based) map
    // consistently to the selectedTemplateIndex used by the templates UI.
    if (_resume.selectedTemplateIndex != index) {
      _resume = _resume.copyWith(selectedTemplateIndex: index);
      notifyListeners();
    }
  }

  // Clear all data
  Future<void> clearAll() async {
    // Clear in-memory model first so UI updates immediately
    _resume = ResumeModel.empty();
    notifyListeners();

    // Clear persisted storage asynchronously
    try {
      await _storageService.clearAllData();
      try {
        final sp = await SharedPreferences.getInstance();
        if (sp.containsKey('resume_data')) {
          await sp.remove('resume_data');
        }
        final stillHas = sp.containsKey('resume_data');
        print('🗑️ clearAll - final key present: $stillHas');
      } catch (e) {
        print('❌ clearAll final check error: $e');
      }
    } catch (e) {
      // Log but don't rethrow to avoid breaking callers
      print('Error clearing storage: $e');
    }
  }

  /// Clears only the in-memory resume model and not persisted storage.
  /// Use this when you want the UI to update immediately and clear
  /// persistent storage in the background.
  void clearInMemory() {
    _resume = ResumeModel.empty();
    clearVersion++;
    notifyListeners();
  }

  // Dispose method for cleanup
  @override
  void dispose() {
    previewScrollController.dispose();
    _currentContext = null;
    super.dispose();
  }
}
