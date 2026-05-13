import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'resume_model.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String _resumeDataKey = 'resume_data';
  SharedPreferences? _prefs;

  // Initialize SharedPreferences
  Future<void> _init() async {
    _prefs = await SharedPreferences.getInstance();
    print('📦 SharedPreferences initialized');
  }

  Future<void> saveResumeData(ResumeModel resume) async {
    try {
      if (_prefs == null) await _init();
      
      // Convert to JSON and save
      final jsonString = json.encode(resume.toJson());
      await _prefs!.setString(_resumeDataKey, jsonString);
      print('💾 Data saved to storage: ${resume.personalInfo.fullName}');
    } catch (e) {
      print('❌ Error saving resume data: $e');
      rethrow;
    }
  }

  Future<ResumeModel> getResumeData() async {
    try {
      if (_prefs == null) await _init();
      
      final jsonString = _prefs!.getString(_resumeDataKey);
      
      if (jsonString != null && jsonString.isNotEmpty) {
        print('📂 Loading data from storage...');
        final decodedData = json.decode(jsonString) as Map<String, dynamic>;
        final resume = ResumeModel.fromJson(decodedData);
        
        print('✅ Data loaded successfully');
        print('👤 Name: ${resume.personalInfo.fullName}');
        print('📧 Email: ${resume.personalInfo.email}');
        print('🎯 Template: ${resume.selectedTemplateIndex}');
        
        return resume;
      }
      
      print('ℹ️ No saved data found, returning empty resume');
      return ResumeModel.empty();
    } catch (e) {
      print('❌ Error loading resume data: $e');
      return ResumeModel.empty();
    }
  }

  Future<void> clearAllData() async {
    try {
      if (_prefs == null) await _init();
      // Overwrite with an empty resume JSON so callers reading the key
      // receive a valid, empty ResumeModel instead of relying on key removal.
      final emptyJson = json.encode(ResumeModel.empty().toJson());
      await _prefs!.setString(_resumeDataKey, emptyJson);
      print('🗑️ All data cleared from storage (replaced with empty resume)');
    } catch (e) {
      print('❌ Error clearing data: $e');
      rethrow;
    }
  }

  // Check if data exists
  Future<bool> hasSavedData() async {
    try {
      if (_prefs == null) await _init();
      return _prefs!.containsKey(_resumeDataKey);
    } catch (e) {
      print('❌ Error checking saved data: $e');
      return false;
    }
  }
}