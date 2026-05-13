import 'package:flutter/material.dart';

class FizaPortfolioProvider extends ChangeNotifier {
  String? _appBarName;
  String? greeting = "Hi!";
  String? _profession;
  String? _name;
  String? _abouttext;
  String? _email;
  String? _location;
  String? _phone;
  String? _profileImage1;
  String? _profileImage2;
  String? _aboutSideImage;
  String? _resumeUrl;
  String? _githubUrl;
  String? _linkedinUrl;
  String? _contactRecipientEmail;

  String? get appBarName => _appBarName;
  String? get greetingText => greeting;
  String? get profession => _profession;
  String? get name => _name;
  String? get abouttext => _abouttext;
  String? get email => _email;
  String? get location => _location;
  String? get phone => _phone;
  String? get profileImage1 => _profileImage1;
  String? get profileImage2 => _profileImage2;
  String? get aboutSideImage => _aboutSideImage;
  String? get resumeUrl => _resumeUrl;
  String? get githubUrl => _githubUrl;
  String? get linkedinUrl => _linkedinUrl;
  String? get contactRecipientEmail => _contactRecipientEmail;

  void initializeFromCvData(List<Map<String, dynamic>>? cvData) {
    _githubUrl = null;
    _linkedinUrl = null;
    greeting = cvData?.isNotEmpty == true
        ? cvData![0]['common']['greeting'] ?? 'Hi!'
        : 'Hi!';

    _appBarName = cvData?.isNotEmpty == true
        ? cvData![0]['common']['appbarname'] ?? 'Fiza Noor'
        : 'Fiza Noor';

    _profession = cvData?.isNotEmpty == true
        ? cvData![0]['common']['profession'] ?? 'Flutter Developer'
        : 'Flutter Developer';

    _name = cvData?.isNotEmpty == true
        ? cvData![0]['common']['name'] ?? 'Fiza Noor'
        : 'Fiza Noor';

    _abouttext = cvData?.isNotEmpty == true
        ? cvData![0]['about_section']['description'] ??
              'I am a dedicated Flutter developer with a passion for building modern, high-quality mobile applications that deliver smooth performance and great user experiences. With expertise in creating cross-platform apps for both Android and iOS, I focus on writing clean, maintainable code and implementing responsive, visually appealing designs. My skill set includes working with state management solutions, integrating REST APIs, optimizing app performance, and following best practices for scalability and maintainability. I enjoy turning ideas into functional products, solving complex problems with efficient solutions, and continuously learning new tools and technologies to improve my work. My goal is to create applications that are not only functional but also intuitive, engaging, and impactful for end users.'
        : 'I am a dedicated Flutter developer with a passion for building modern, high-quality mobile applications that deliver smooth performance and great user experiences. With expertise in creating cross-platform apps for both Android and iOS, I focus on writing clean, maintainable code and implementing responsive, visually appealing designs. My skill set includes working with state management solutions, integrating REST APIs, optimizing app performance, and following best practices for scalability and maintainability. I enjoy turning ideas into functional products, solving complex problems with efficient solutions, and continuously learning new tools and technologies to improve my work. My goal is to create applications that are not only functional but also intuitive, engaging, and impactful for end users.';

    _email = cvData?.isNotEmpty == true
        ? cvData![0]['common']['email'] ?? 'portfolio.demo@example.com'
        : 'portfolio.demo@example.com';

    _location = cvData?.isNotEmpty == true
        ? cvData![0]['common']['location'] ?? 'Lahore, Punjab, Pakistan'
        : 'Lahore, Punjab, Pakistan';

    _phone = cvData?.isNotEmpty == true
        ? cvData![0]['common']['phone'] ?? '+92 300-000-0000'
        : '+92 300-000-0000';
    _profileImage1 = cvData?.isNotEmpty == true
        ? (cvData![0]['common']['profile_image1'] ?? '') as String?
        : null;
    _profileImage2 = cvData?.isNotEmpty == true
        ? (cvData![0]['common']['profile_image2'] ?? '') as String?
        : null;
    _aboutSideImage = cvData?.isNotEmpty == true
        ? (cvData![0]['about_section']?['side_image1'] ?? _profileImage2 ?? '')
              as String?
        : null;
    _resumeUrl = cvData?.isNotEmpty == true
        ? (cvData![0]['home_section']?['resume']?['url'] ?? '') as String?
        : null;
    final common = cvData?.isNotEmpty == true ? cvData![0]['common'] : null;
    final aboutContact = cvData?.isNotEmpty == true
        ? (cvData![0]['about_section']?['contact'])
        : null;
    _contactRecipientEmail =
        (common is Map
                ? common['contact_form_email'] ?? common['contactFormEmail']
                : null)
            ?.toString() ??
        (aboutContact is Map
                ? aboutContact['contact_form_email'] ??
                    aboutContact['contactFormEmail']
                : null)
            ?.toString() ??
        _email;
    // social links
    try {
      final social = cvData?.isNotEmpty == true
          ? cvData![0]['common']['social_links'] as List?
          : null;
      if (social != null) {
        for (final item in social) {
          final platform = (item['platform'] ?? '').toString().toLowerCase();
          final url = (item['url'] ?? '').toString();
          if (platform.contains('github')) _githubUrl = url;
          if (platform.contains('linkedin')) _linkedinUrl = url;
        }
      }
    } catch (_) {}

    notifyListeners();
  }

  void updateAppBarName(String value) {
    _appBarName = value;
    notifyListeners();
  }

  void updateGreeting(String value) {
    greeting = value;
    notifyListeners();
  }

  void updateProfession(String value) {
    _profession = value;
    notifyListeners();
  }

  void updateName(String value) {
    _name = value;
    notifyListeners();
  }

  void updateAboutText(String value) {
    _abouttext = value;
    notifyListeners();
  }

  void updateEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void updateLocation(String value) {
    _location = value;
    notifyListeners();
  }

  void updatePhone(String value) {
    _phone = value;
    notifyListeners();
  }

  void updateProfileImage1(String? dataUrl) {
    _profileImage1 = dataUrl;
    notifyListeners();
  }

  void updateProfileImage2(String? dataUrl) {
    _profileImage2 = dataUrl;
    notifyListeners();
  }

  void updateAboutSideImage(String? dataUrl) {
    _aboutSideImage = dataUrl;
    notifyListeners();
  }

  void updateGithubUrl(String? url) {
    _githubUrl = url;
    notifyListeners();
  }

  void updateLinkedinUrl(String? url) {
    _linkedinUrl = url;
    notifyListeners();
  }

  void updateResumeUrl(String? dataUrl) {
    _resumeUrl = dataUrl;
    notifyListeners();
  }

  void updateContactRecipientEmail(String? value) {
    _contactRecipientEmail = value?.trim() ?? '';
    notifyListeners();
  }

  // Template mode flag
  bool _templateApplied = false;
  bool get templateApplied => _templateApplied;

  void applyTemplate() {
    _templateApplied = true;
    notifyListeners();
  }

  void clearTemplate() {
    _templateApplied = false;
    notifyListeners();
  }
}
