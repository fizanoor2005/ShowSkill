import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FizaExperienceProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _experienceList = [];

  List<Map<String, dynamic>> get experienceList => _experienceList;

  void initializeExperience(List<Map<String, dynamic>> experience) {
    final next = experience
        .map((item) => Map<String, dynamic>.from(item))
        .toList(growable: false);
    if (_experienceList.length == next.length) {
      var isSame = true;
      for (var index = 0; index < next.length; index++) {
        if (!mapEquals(_experienceList[index], next[index])) {
          isSame = false;
          break;
        }
      }
      if (isSame) {
        return;
      }
    }
    _experienceList = next;
    debugPrint('FizaExperienceProvider.initializeExperience: count=${_experienceList.length}');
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
    debugPrint('FizaExperienceProvider.addExperience: company=$company role=$role');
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
      debugPrint('FizaExperienceProvider.editExperience: index=$index company=$company');
      notifyListeners();
    }
  }

  void deleteExperience(int index) {
    if (index >= 0 && index < _experienceList.length) {
      _experienceList.removeAt(index);
      debugPrint('FizaExperienceProvider.deleteExperience: index=$index');
      notifyListeners();
    }
  }
}
