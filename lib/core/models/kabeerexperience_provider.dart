import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class KabeerExperienceProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _experienceList = [];

  List<Map<String, dynamic>> get experienceList => _experienceList;

  void initializeExperience(List<Map<String, dynamic>> experience) {
    final next = experience
        .map((item) => Map<String, dynamic>.from(item))
        .toList(growable: true);

    if (_isSameExperienceList(_experienceList, next)) {
      return;
    }

    _experienceList = next;
    notifyListeners();
  }

  void addExperience(
    String company,
    String role,
    String duration,
    String description,
    String companyLogo,
    String companyWebsite,
  ) {
    _experienceList.add({
      'company': company,
      'role': role,
      'duration': duration,
      'description': description,
      'companyLogo': companyLogo.isNotEmpty ? companyLogo : '',
      'companyWebsite': companyWebsite,
    });
    notifyListeners();
  }

  void editExperience(
    int index,
    String company,
    String role,
    String duration,
    String description,
    String companyLogo,
    String companyWebsite,
  ) {
    if (index >= 0 && index < _experienceList.length) {
      _experienceList[index] = {
        'company': company,
        'role': role,
        'duration': duration,
        'description': description,
        'companyLogo': companyLogo.isNotEmpty ? companyLogo : '',
        'companyWebsite': companyWebsite,
      };
      notifyListeners();
    }
  }

  void deleteExperience(int index) {
    if (index >= 0 && index < _experienceList.length) {
      _experienceList.removeAt(index);
      notifyListeners();
    }
  }

  bool _isSameExperienceList(
    List<Map<String, dynamic>> current,
    List<Map<String, dynamic>> next,
  ) {
    if (identical(current, next)) {
      return true;
    }

    if (current.length != next.length) {
      return false;
    }

    for (var i = 0; i < current.length; i++) {
      if (!mapEquals(current[i], next[i])) {
        return false;
      }
    }

    return true;
  }
}
