import 'package:flutter/material.dart';

class KabeerPortfolioProvider extends ChangeNotifier {
  String? _appBarName;
  String? _profileImage1;
  String? _profileImage2;
  String? _aboutSideImage;
  String? _resumeUrl;
  String? _githubUrl;
  String? _linkedinUrl;
  String? _contactRecipientEmail;
  String? greeting = "Hi";
  String? _profession;
  String? _name;
  String? _abouttext;
  String? _email;
  String? _location;
  String? _phone;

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

  void initializeFromCvData(
    List<Map<String, dynamic>>? cvData, {
    bool preserveAboutImage = true,
  }) {
    _githubUrl = null;
    _linkedinUrl = null;
    greeting = cvData?.isNotEmpty == true
        ? cvData![0]['common']['greeting'] ?? 'Hi!'
        : 'Hi!';

    _appBarName = cvData?.isNotEmpty == true
        ? cvData![0]['common']['appbarname'] ?? 'M.Kåbëër'
        : 'M.Kåbëër';

    _profession = cvData?.isNotEmpty == true
        ? cvData![0]['common']['profession'] ?? 'Flutter Developer'
        : 'Flutter Developer';

    _name = cvData?.isNotEmpty == true
        ? cvData![0]['common']['name'] ?? 'Mühâmmâd Kåbëër'
        : 'Mühâmmâd Kåbëër';

    _abouttext = cvData?.isNotEmpty == true
        ? cvData![0]['about_section']['description'] ??
              'I am an enthusiastic and dedicated Flutter developer, starting my professional journey with a deep passion for mobile app development. During my academic journey and personal projects, I have gained hands-on experience in building cross-platform mobile applications, implementing modern UI/UX principles, and ensuring smooth functionality across Android and iOS platforms. What excites me the most about Flutter is the flexibility and creativity it provides—I enjoy experimenting with widgets, animations, and layouts to bring ideas to life. I strongly believe in writing clean, maintainable, and scalable code, while also focusing on performance optimization to deliver a seamless user experience. In addition, I have explored integration with APIs, Firebase, and state management techniques, which has strengthened my practical knowledge. Beyond technical skills, I see myself as a problem-solver who thrives on challenges. I am committed to continuous growth, keeping up with the latest updates in Flutter and other mobile technologies. My career goal is to work on impactful projects, collaborate with talented teams, and contribute to applications that not only solve problems but also enhance people\'s daily lives. With every project I undertake, I aim to sharpen my skills, embrace new learning opportunities, and establish myself as a creative and reliable Flutter developer in the tech industry.'
        : 'I am an enthusiastic and dedicated Flutter developer, starting my professional journey with a deep passion for mobile app development. During my academic journey and personal projects, I have gained hands-on experience in building cross-platform mobile applications, implementing modern UI/UX principles, and ensuring smooth functionality across Android and iOS platforms. What excites me the most about Flutter is the flexibility and creativity it provides—I enjoy experimenting with widgets, animations, and layouts to bring ideas to life. I strongly believe in writing clean, maintainable, and scalable code, while also focusing on performance optimization to deliver a seamless user experience. In addition, I have explored integration with APIs, Firebase, and state management techniques, which has strengthened my practical knowledge. Beyond technical skills, I see myself as a problem-solver who thrives on challenges. I am committed to continuous growth, keeping up with the latest updates in Flutter and other mobile technologies. My career goal is to work on impactful projects, collaborate with talented teams, and contribute to applications that not only solve problems but also enhance people\'s daily lives. With every project I undertake, I aim to sharpen my skills, embrace new learning opportunities, and establish myself as a creative and reliable Flutter developer in the tech industry.';

    _email = cvData?.isNotEmpty == true
        ? cvData![0]['common']['email'] ?? 'portfolio.demo@example.com'
        : 'portfolio.demo@example.com';

    _location = cvData?.isNotEmpty == true
        ? cvData![0]['common']['location'] ?? 'Lahore, Pakistan - 540000'
        : 'Lahore, Pakistan - 540000';

    _phone = cvData?.isNotEmpty == true
        ? cvData![0]['common']['phone'] ?? '+92 300-000-0000'
        : '+92 300-000-0000';
    // optional media fields
    _profileImage1 = cvData?.isNotEmpty == true
        ? (cvData![0]['common']['profile_image1']?.toString() ?? '')
        : '';
    _profileImage2 = cvData?.isNotEmpty == true
        ? (cvData![0]['common']['profile_image2']?.toString() ?? '')
        : '';
    final rawAboutSideImage = cvData?.isNotEmpty == true
        ? (cvData![0]['about_section']?['side_image1']?.toString() ?? '')
        : '';
    _aboutSideImage = preserveAboutImage && rawAboutSideImage.trim().isNotEmpty
        ? rawAboutSideImage.trim()
        : null;
    final resume = cvData?.isNotEmpty == true
        ? (cvData![0]['home_section']?['resume'] is Map
              ? (cvData[0]['home_section']['resume']['url'] ?? '')
              : (cvData[0]['common']['resume_url'] ?? ''))
        : '';
    _resumeUrl = resume?.toString() ?? '';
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

  void updateProfileImage1(String? dataUrl) {
    _profileImage1 = dataUrl;
    debugPrint(
      'KabeerPortfolioProvider.updateProfileImage1: ${_profileImage1?.length ?? 0} chars',
    );
    notifyListeners();
  }

  void updateProfileImage2(String? dataUrl) {
    _profileImage2 = dataUrl;
    debugPrint(
      'KabeerPortfolioProvider.updateProfileImage2: ${_profileImage2?.length ?? 0} chars',
    );
    notifyListeners();
  }

  void updateAboutSideImage(String? dataUrl) {
    _aboutSideImage = dataUrl;
    debugPrint(
      'KabeerPortfolioProvider.updateAboutSideImage: ${_aboutSideImage?.length ?? 0} chars',
    );
    notifyListeners();
  }

  void updateResumeUrl(String? dataUrl) {
    _resumeUrl = dataUrl;
    debugPrint(
      'KabeerPortfolioProvider.updateResumeUrl: ${_resumeUrl?.length ?? 0} chars',
    );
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

  void updateContactRecipientEmail(String? value) {
    _contactRecipientEmail = value?.trim() ?? '';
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
}
