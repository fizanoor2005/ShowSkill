import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'dart:convert';

class FileParserService {
  
  Future<Map<String, dynamic>?> pickAndParseFile() async {
    try {
      print("📁 File picker dialog opening...");
      
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
        allowMultiple: false,
      );

      print("📄 File picker result received: ${result != null}");
      
      if (result != null && result.files.isNotEmpty) {
        PlatformFile file = result.files.first;
        print("✅ File selected: ${file.name}");
        
        // Actual file parsing karo
        return await _parseActualFile(file);
      } else {
        print("❌ No file selected");
        return null;
      }
    } catch (e) {
      print('❌ Error in file picker: $e');
      throw Exception('File picking failed: $e');
    }
  }

  Future<Map<String, dynamic>> _parseActualFile(PlatformFile file) async {
    print("🔄 Processing actual file: ${file.name}");
    
    String fileContent = '';
    
    try {
      // File content read karo based on file type
      if (file.bytes != null) {
        // Bytes se read karo
        fileContent = utf8.decode(file.bytes!);
      } else if (file.path != null) {
        // File path se read karo
        File ioFile = File(file.path!);
        fileContent = await ioFile.readAsString();
      } else {
        throw Exception('File content not available');
      }
      
      print("📖 File content length: ${fileContent.length}");
      
      // Content se data extract karo
      return _extractDataFromContent(fileContent, file.name);
      
    } catch (e) {
      print('❌ Error reading file: $e');
      // Agar file read nahi ho pa rahi to basic info return karo
      return _createBasicFileInfo(file.name);
    }
  }

  Map<String, dynamic> _extractDataFromContent(String content, String fileName) {
    print("🔍 Extracting data from file content...");
    
    Map<String, dynamic> data = {
      'fileName': fileName,
      'fullName': '',
      'email': '',
      'phone': '',
      'location': '',
      'website': '',
      'linkedIn': '',
      'summary': '',
      'experiences': [],
      'education': [],
      'skills': [],
    };

    try {
      // Lines mein split karo
      List<String> lines = content.split('\n');
      
      for (int i = 0; i < lines.length; i++) {
        String line = lines[i].trim();
        if (line.isEmpty) continue;

        // Name extract karo (usually first meaningful line)
        if (data['fullName']!.isEmpty && _isPotentialName(line)) {
          data['fullName'] = line;
          continue;
        }

        // Email extract karo
        if (data['email']!.isEmpty) {
          String? email = _extractEmail(line);
          if (email != null) {
            data['email'] = email;
            continue;
          }
        }

        // Phone number extract karo
        if (data['phone']!.isEmpty) {
          String? phone = _extractPhone(line);
          if (phone != null) {
            data['phone'] = phone;
            continue;
          }
        }

        // Location extract karo
        if (data['location']!.isEmpty && _isPotentialLocation(line)) {
          data['location'] = line;
          continue;
        }

        // LinkedIn extract karo
        if (data['linkedIn']!.isEmpty) {
          String? linkedIn = _extractLinkedIn(line);
          if (linkedIn != null) {
            data['linkedIn'] = linkedIn;
            continue;
          }
        }

        // Website extract karo
        if (data['website']!.isEmpty) {
          String? website = _extractWebsite(line);
          if (website != null) {
            data['website'] = website;
            continue;
          }
        }

        // Summary/Objective extract karo
        if (data['summary']!.isEmpty && 
            (line.toLowerCase().contains('summary') || 
             line.toLowerCase().contains('objective') ||
             line.toLowerCase().contains('about'))) {
          // Next few lines summary ke liye use karo
          String summary = '';
          for (int j = i + 1; j < lines.length && j < i + 5; j++) {
            String nextLine = lines[j].trim();
            if (nextLine.isNotEmpty && !_isSectionHeader(nextLine)) {
              summary += '$nextLine ';
            } else {
              break;
            }
          }
          if (summary.isNotEmpty) {
            data['summary'] = summary.trim();
          }
          continue;
        }

        // Experience section detect karo
        if (line.toLowerCase().contains('experience') || 
            line.toLowerCase().contains('work') ||
            line.toLowerCase().contains('employment') ||
            line.toLowerCase().contains('career')) {
          data['experiences'] = _extractExperiences(lines, i);
          continue;
        }

        // Education section detect karo
        if (line.toLowerCase().contains('education') || 
            line.toLowerCase().contains('academic') ||
            line.toLowerCase().contains('qualification')) {
          data['education'] = _extractEducation(lines, i);
          continue;
        }

        // Skills section detect karo
        if (line.toLowerCase().contains('skill') || 
            line.toLowerCase().contains('technical') ||
            line.toLowerCase().contains('expertise') ||
            line.toLowerCase().contains('competence')) {
          data['skills'] = _extractSkills(lines, i);
          continue;
        }
      }

      // Agar kuch data nahi mila to file name se basic info banayein
      if (data['fullName']!.isEmpty) {
        data['fullName'] = _extractNameFromFileName(fileName);
      }

      print("✅ Data extraction completed:");
      print("   👤 Name: ${data['fullName']}");
      print("   📧 Email: ${data['email']}");
      print("   📞 Phone: ${data['phone']}");
      print("   📍 Location: ${data['location']}");
      print("   💼 Experiences: ${data['experiences'].length}");
      print("   🎓 Education: ${data['education'].length}");
      print("   🔧 Skills: ${data['skills'].length}");

      return data;

    } catch (e) {
      print('❌ Error in data extraction: $e');
      return _createBasicFileInfo(fileName);
    }
  }

  // Helper Methods for Data Extraction

  bool _isPotentialName(String line) {
    // Name usually 2-3 words ka hota hai aur special characters nahi hote
    List<String> words = line.split(' ');
    return words.length >= 2 && 
           words.length <= 4 &&
           !line.contains('@') &&
           !_isPhoneNumber(line) &&
           !line.toLowerCase().contains('resume') &&
           !line.toLowerCase().contains('cv');
  }

  bool _isPotentialLocation(String line) {
    // Location indicators
    List<String> locationIndicators = [
      'street', 'st.', 'avenue', 'ave.', 'road', 'rd.', 
      'city', 'state', 'country', 'zip', 'pin'
    ];
    return locationIndicators.any((indicator) => line.toLowerCase().contains(indicator)) ||
           line.contains(',') && line.length < 50;
  }

  bool _isSectionHeader(String line) {
    List<String> sections = [
      'experience', 'education', 'skills', 'projects', 
      'certifications', 'languages', 'interests', 'references'
    ];
    return sections.any((section) => line.toLowerCase().contains(section));
  }

  String? _extractEmail(String text) {
    RegExp emailRegex = RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b');
    Match? match = emailRegex.firstMatch(text);
    return match?.group(0);
  }

  String? _extractPhone(String text) {
    // International phone number format
    RegExp phoneRegex = RegExp(r'[\+]?[(]?[0-9]{3}[)]?[-\s\.]?[0-9]{3}[-\s\.]?[0-9]{4,6}');
    Match? match = phoneRegex.firstMatch(text);
    return match?.group(0);
  }

  String? _extractLinkedIn(String text) {
    if (text.toLowerCase().contains('linkedin.com/in/') ||
        text.toLowerCase().contains('linkedin.com/')) {
      RegExp linkedInRegex = RegExp(r'https?://[a-zA-Z]+\.linkedin\.com/[^\s]+');
      Match? match = linkedInRegex.firstMatch(text);
      return match?.group(0) ?? text;
    }
    return null;
  }

  String? _extractWebsite(String text) {
    if (text.toLowerCase().contains('http') || text.toLowerCase().contains('www.')) {
      RegExp urlRegex = RegExp(r'https?://[^\s]+|www\.[^\s]+');
      Match? match = urlRegex.firstMatch(text);
      return match?.group(0);
    }
    return null;
  }

  bool _isPhoneNumber(String text) {
    RegExp phoneRegex = RegExp(r'[\+]?[(]?[0-9]{3}[)]?[-\s\.]?[0-9]{3}[-\s\.]?[0-9]{4,6}');
    return phoneRegex.hasMatch(text);
  }

  List<Map<String, dynamic>> _extractExperiences(List<String> lines, int startIndex) {
    List<Map<String, dynamic>> experiences = [];
    
    for (int i = startIndex + 1; i < lines.length && i < startIndex + 30; i++) {
      String line = lines[i].trim();
      if (line.isEmpty) continue;
      
      // Agar next section start ho gaya to break karo
      if (_isSectionHeader(line) && i > startIndex + 3) {
        break;
      }
      
      // Experience entry detect karo
      if (line.length > 10 && 
          (line.contains('•') || 
           line.contains('-') ||
           _containsDate(line) ||
           line.contains('at ') ||
           line.contains('Company:') ||
           line.contains('Position:'))) {
        
        Map<String, dynamic> experience = {
          'jobTitle': _extractJobTitle(line),
          'company': _extractCompany(line),
          'location': '',
          'startDate': _extractDate(line),
          'endDate': '',
          'description': line,
        };
        
        experiences.add(experience);
      }
    }
    
    return experiences;
  }

  List<Map<String, dynamic>> _extractEducation(List<String> lines, int startIndex) {
    List<Map<String, dynamic>> education = [];
    
    for (int i = startIndex + 1; i < lines.length && i < startIndex + 20; i++) {
      String line = lines[i].trim();
      if (line.isEmpty) continue;
      
      // Agar next section start ho gaya to break karo
      if (_isSectionHeader(line) && i > startIndex + 3) {
        break;
      }
      
      // Education entry detect karo
      if (line.length > 8 && 
          (line.toLowerCase().contains('university') ||
           line.toLowerCase().contains('college') ||
           line.toLowerCase().contains('school') ||
           line.toLowerCase().contains('bachelor') ||
           line.toLowerCase().contains('master') ||
           line.toLowerCase().contains('degree') ||
           line.toLowerCase().contains('diploma'))) {
        
        Map<String, dynamic> edu = {
          'degree': _extractDegree(line),
          'school': _extractSchool(line),
          'location': '',
          'graduationDate': _extractDate(line),
          'gpa': '',
        };
        
        education.add(edu);
      }
    }
    
    return education;
  }

  List<String> _extractSkills(List<String> lines, int startIndex) {
    List<String> skills = [];
    
    for (int i = startIndex + 1; i < lines.length && i < startIndex + 15; i++) {
      String line = lines[i].trim();
      if (line.isEmpty) continue;
      
      // Agar next section start ho gaya to break karo
      if (_isSectionHeader(line) && i > startIndex + 3) {
        break;
      }
      
      // Skills extract karo
      if (line.contains(',')) {
        // Comma separated skills
        skills.addAll(line.split(',').map((skill) => skill.trim()).toList());
      } else if (line.contains('•') || line.contains('-')) {
        // Bullet points
        String skill = line.replaceAll('•', '').replaceAll('-', '').trim();
        if (skill.isNotEmpty) {
          skills.add(skill);
        }
      } else if (line.length > 2 && line.length < 50) {
        // Individual skills
        skills.add(line);
      }
    }
    
    // Duplicates remove karo aur empty strings filter karo
    return skills.where((skill) => skill.isNotEmpty).toSet().toList();
  }

  String _extractJobTitle(String line) {
    // Simple job title extraction
    if (line.contains(' at ')) {
      List<String> parts = line.split(' at ');
      return parts[0].trim();
    }
    if (line.contains(' - ')) {
      List<String> parts = line.split(' - ');
      return parts[0].trim();
    }
    
    // First few words as job title
    List<String> words = line.split(' ');
    return words.take(3).join(' ');
  }

  String _extractCompany(String line) {
    // Company name extraction
    if (line.contains(' at ')) {
      List<String> parts = line.split(' at ');
      return parts.length > 1 ? parts[1].trim() : '';
    }
    if (line.contains(' - ')) {
      List<String> parts = line.split(' - ');
      return parts.length > 1 ? parts[1].trim() : '';
    }
    return '';
  }

  String _extractDegree(String line) {
    // Degree extraction
    if (line.toLowerCase().contains('bachelor')) return 'Bachelor\'s Degree';
    if (line.toLowerCase().contains('master')) return 'Master\'s Degree';
    if (line.toLowerCase().contains('phd')) return 'PhD';
    if (line.toLowerCase().contains('associate')) return 'Associate Degree';
    if (line.toLowerCase().contains('diploma')) return 'Diploma';
    return 'Degree';
  }

  String _extractSchool(String line) {
    // School/University extraction
    List<String> words = line.split(' ');
    if (words.length > 5) {
      return words.take(5).join(' ');
    }
    return line;
  }

  String _extractDate(String line) {
    // Date extraction (simple year detection)
    RegExp yearRegex = RegExp(r'\b(19|20)\d{2}\b');
    Match? match = yearRegex.firstMatch(line);
    return match?.group(0) ?? '';
  }

  bool _containsDate(String line) {
    RegExp yearRegex = RegExp(r'\b(19|20)\d{2}\b');
    return yearRegex.hasMatch(line);
  }

  String _extractNameFromFileName(String fileName) {
    // File name se name extract karo
    String name = fileName
        .replaceAll('.pdf', '')
        .replaceAll('.doc', '')
        .replaceAll('.docx', '')
        .replaceAll('.txt', '')
        .replaceAll('_', ' ')
        .replaceAll('-', ' ');
    
    return name.split(' ').map((word) => 
        word[0].toUpperCase() + word.substring(1).toLowerCase()
    ).join(' ');
  }

  Map<String, dynamic> _createBasicFileInfo(String fileName) {
    // Agar parsing fail ho to basic info return karo
    return {
      'fileName': fileName,
      'fullName': _extractNameFromFileName(fileName),
      'email': '',
      'phone': '',
      'location': '',
      'website': '',
      'linkedIn': '',
      'summary': 'Information extracted from uploaded resume file.',
      'experiences': [],
      'education': [],
      'skills': [],
    };
  }
}