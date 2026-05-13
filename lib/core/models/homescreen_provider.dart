// home_screen_provider.dart
import 'package:flutter/material.dart';

class HomeScreenProvider extends ChangeNotifier {
  String? _customGreeting;
  String? _customFullName;
  String? _customProfession;

  // Getters with default values
  String get greeting => _customGreeting ?? "Hi, It's me";
  String get fullName => _customFullName ?? '';
  String get profession => _customProfession ?? '';
  String? get customGreeting => _customGreeting;
  String? get customFullName => _customFullName;
  String? get customProfession => _customProfession;

  // Update methods
  void updateGreeting(String value) {
    _customGreeting = value;
    notifyListeners();
  }

  void updateFullName(String value) {
    _customFullName = value;
    notifyListeners();
  }

  void updateProfession(String value) {
    _customProfession = value;
    notifyListeners();
  }

  void initialize({
    String? greeting,
    String? fullName,
    String? profession,
    bool force = false,
  }) {
    final normalizedGreeting = greeting?.trim();
    final normalizedFullName = fullName?.trim();
    final normalizedProfession = profession?.trim();

    bool didChange = false;

    if ((force || (_customGreeting == null || _customGreeting!.isEmpty)) &&
        normalizedGreeting != null &&
        normalizedGreeting.isNotEmpty) {
      _customGreeting = normalizedGreeting;
      didChange = true;
    }

    if ((force || (_customFullName == null || _customFullName!.isEmpty)) &&
        normalizedFullName != null &&
        normalizedFullName.isNotEmpty) {
      _customFullName = normalizedFullName;
      didChange = true;
    }

    if ((force || (_customProfession == null || _customProfession!.isEmpty)) &&
        normalizedProfession != null &&
        normalizedProfession.isNotEmpty) {
      _customProfession = normalizedProfession;
      didChange = true;
    }

    if (didChange) {
      notifyListeners();
    }
  }

  // Reset all custom values
  void reset() {
    _customGreeting = null;
    _customFullName = null;
    _customProfession = null;
    notifyListeners();
  }
}
