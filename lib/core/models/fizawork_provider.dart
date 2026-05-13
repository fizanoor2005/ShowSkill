// fiza_projects_provider.dart
import 'package:flutter/material.dart';

class FizaProjectsProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _projectsList = [];

 
  List<Map<String, dynamic>> get projectsList => _projectsList;


  void initializeProjects(List<Map<String, dynamic>> projects) {
    _projectsList = List.from(projects);
    debugPrint('FizaProjectsProvider.initializeProjects: count=${_projectsList.length}');
    notifyListeners();
  }


  void addProject(String name, String description, String previewUrl) {
    _projectsList.add({
      'name': name,
      'description': description,
      'preview_url': previewUrl,
    });
    debugPrint('FizaProjectsProvider.addProject: name=$name');
    notifyListeners();
  }


  void editProject(int index, String name, String description, String previewUrl) {
    if (index >= 0 && index < _projectsList.length) {
      _projectsList[index] = {
        'name': name,
        'description': description,
        'preview_url': previewUrl,
      };
      debugPrint('FizaProjectsProvider.editProject: index=$index name=$name');
      notifyListeners();
    }
  }


  void deleteProject(int index) {
    if (index >= 0 && index < _projectsList.length) {
      _projectsList.removeAt(index);
      debugPrint('FizaProjectsProvider.deleteProject: index=$index');
      notifyListeners();
    }
  }
}