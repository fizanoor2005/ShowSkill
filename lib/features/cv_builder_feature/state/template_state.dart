import 'package:flutter/material.dart';

class TemplateState extends ChangeNotifier {
  String _selectedTemplate = 'professional';

  String get selectedTemplate => _selectedTemplate;

  void updateTemplate(String template) {
    _selectedTemplate = template;
    notifyListeners();
  }
}