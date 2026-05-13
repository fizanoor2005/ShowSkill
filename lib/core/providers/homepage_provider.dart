import 'package:flutter/material.dart';

class HomepageProvider extends ChangeNotifier {
  final PageController controller = PageController();
  int _currentPage = 0;

  int get currentPage => _currentPage;

  final List<String> slides = [
    'assets/images/templates/cv1.png',
    'assets/images/templates/cv2.png',
    'assets/images/templates/cv3.png',
    'assets/images/templates/cv4.png',
    'assets/images/templates/cv5.png',
    'assets/images/templates/cv6.png',
    'assets/images/templates/cv7.png',
    'assets/images/templates/cv8.png',
    'assets/images/templates/cv9.png',
    'assets/images/templates/cv10.png',
  ];

  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < slides.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  void prevPage() {
    if (_currentPage > 0) {
      controller.previousPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
