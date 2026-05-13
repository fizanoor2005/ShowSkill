import 'package:flutter/material.dart';

class KabeerProjectsProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _projectsList = [];

  List<Map<String, dynamic>> get projectsList => _projectsList;

  void initializeProjects(List<Map<String, dynamic>> projects) {
    _projectsList = List.from(projects);
    notifyListeners();
  }

  void addProject(String name, String description, String previewUrl, String githubUrl) {
    _projectsList.add({
      'name': name,
      'description': description,
      'preview_url': previewUrl,
      'github_url': githubUrl,
    });
    notifyListeners();
  }

  void editProject(int index, String name, String description, String previewUrl, String githubUrl) {
    if (index >= 0 && index < _projectsList.length) {
      _projectsList[index] = {
        'name': name,
        'description': description,
        'preview_url': previewUrl,
        'github_url': githubUrl,
      };
      notifyListeners();
    }
  }

  void deleteProject(int index) {
    if (index >= 0 && index < _projectsList.length) {
      _projectsList.removeAt(index);
      notifyListeners();
    }
  }
}