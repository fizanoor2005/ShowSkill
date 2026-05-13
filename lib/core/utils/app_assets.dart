class AppAssets {
  // Base paths
  static const String _imagesPath = 'assets/images/';
  static const String _templatesPath = 'assets/images/templates/';
  static const String _translationsPath = 'assets/translations/';
  
  // Images
  static const String logo = '${_imagesPath}logo.png';
  
  // Templates
  static String template(int number) => '${_templatesPath}cv$number.png';
  static const String cv1 = '${_templatesPath}cv1.png';
  static const String cv2 = '${_templatesPath}cv2.png';
  static const String cv3 = '${_templatesPath}cv3.png';
  static const String cv4 = '${_templatesPath}cv4.png';
  static const String cv5 = '${_templatesPath}cv5.png';
  static const String cv6 = '${_templatesPath}cv6.png';
  static const String cv7 = '${_templatesPath}cv7.png';
  static const String cv8 = '${_templatesPath}cv8.png';
  static const String cv9 = '${_templatesPath}cv9.png';
  static const String cv10 = '${_templatesPath}cv10.png';
  
  // Translations
  static const String translationsEn = '${_translationsPath}en.json';
  static const String translationsUr = '${_translationsPath}ur.json';
  
  // Icons (if you have custom icon assets)
  // static const String iconHome = '${_imagesPath}icon_home.png';
  // static const String iconProfile = '${_imagesPath}icon_profile.png';
}
