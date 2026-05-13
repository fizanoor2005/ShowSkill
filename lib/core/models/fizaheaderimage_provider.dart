import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

class FizaHeaderImageProvider extends ChangeNotifier {
  // Header Image State
  File? _selectedHeaderImage;
  Uint8List? _webHeaderImage;
  
  // Resume State
  PlatformFile? _selectedResumeFile;
  bool _isUploadingResume = false;
  Uint8List? _resumeBytes;

  // Getters
  File? get selectedHeaderImage => _selectedHeaderImage;
  Uint8List? get webHeaderImage => _webHeaderImage;
  PlatformFile? get selectedResumeFile => _selectedResumeFile;
  bool get isUploadingResume => _isUploadingResume;
  Uint8List? get resumeBytes => _resumeBytes;

  // Header Image Methods
  void updateHeaderImage(File? image) {
    _selectedHeaderImage = image;
    notifyListeners();
  }

  void updateWebHeaderImage(Uint8List? imageBytes) {
    _webHeaderImage = imageBytes;
    notifyListeners();
  }

  ImageProvider<Object> getHeaderImage(String defaultImage) {
    if (kIsWeb) {
      return _webHeaderImage != null 
          ? MemoryImage(_webHeaderImage!)
          : AssetImage(defaultImage);
    } else {
      return _selectedHeaderImage != null 
          ? FileImage(_selectedHeaderImage!)
          : AssetImage(defaultImage);
    }
  }

  void resetHeaderImage() {
    _selectedHeaderImage = null;
    _webHeaderImage = null;
    notifyListeners();
  }

  // Resume Methods
  void setSelectedResumeFile(PlatformFile? file) {
    _selectedResumeFile = file;
    notifyListeners();
  }

  void setIsUploadingResume(bool uploading) {
    _isUploadingResume = uploading;
    notifyListeners();
  }

  void setResumeBytes(Uint8List? bytes) {
    _resumeBytes = bytes;
    notifyListeners();
  }

  void clearResumeData() {
    _selectedResumeFile = null;
    _resumeBytes = null;
    _isUploadingResume = false;
    notifyListeners();
  }

  bool get hasResume => _resumeBytes != null;
}