
import 'package:flutter/material.dart';

class FizaSkillsProvider extends ChangeNotifier {
  List<Map<String, String>> _skillsList = [];


  List<Map<String, String>> get skillsList => _skillsList;

  void initializeSkills(List<Map<String, String>> skills) {
    _skillsList = List.from(skills);
    notifyListeners();
  }


  void addSkill(String name, String icon) {
    _skillsList.add({
      'name': name,
      'icon': icon.isNotEmpty ? icon : 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg',
    });
    notifyListeners();
  }


  void editSkill(int index, String name, String icon) {
    if (index >= 0 && index < _skillsList.length) {
      _skillsList[index] = {
        'name': name,
        'icon': icon.isNotEmpty ? icon : 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg',
      };
      notifyListeners();
    }
  }


  void deleteSkill(int index) {
    if (index >= 0 && index < _skillsList.length) {
      _skillsList.removeAt(index);
      notifyListeners();
    }
  }
}