import 'package:flutter/material.dart';

class KabeerEducationProvider extends ChangeNotifier {
  List<Map<String, String>> _educationList = [];

  List<Map<String, String>> get educationList => _educationList;

  void initializeEducation(List<Map<String, String>> education) {
    _educationList = List.from(education);
    notifyListeners();
  }

  void addEducation(String level, String years, String institution) {
    _educationList.add({
      'level': level,
      'years': years,
      'institution': institution,
    });
    notifyListeners();
  }

  void editEducation(int index, String level, String years, String institution) {
    if (index >= 0 && index < _educationList.length) {
      _educationList[index] = {
        'level': level,
        'years': years,
        'institution': institution,
      };
      notifyListeners();
    }
  }

  void deleteEducation(int index) {
    if (index >= 0 && index < _educationList.length) {
      _educationList.removeAt(index);
      notifyListeners();
    }
  }
}