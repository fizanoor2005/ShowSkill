import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

class FizaExperienceImageProvider extends ChangeNotifier {
  // Experience Images State
  final Map<int, Uint8List?> _webImages = {};
  final Map<int, File?> _mobileImages = {};
  int? _currentEditIndex;

  // Getters
  Map<int, Uint8List?> get webImages => Map.from(_webImages);
  Map<int, File?> get mobileImages => Map.from(_mobileImages);
  int? get currentEditIndex => _currentEditIndex;

  // Image Management Methods
  void updateWebImage(int index, Uint8List? imageBytes) {
    _webImages[index] = imageBytes;
    notifyListeners();
  }

  void updateMobileImage(int index, File? imageFile) {
    _mobileImages[index] = imageFile;
    notifyListeners();
  }

  void setCurrentEditIndex(int? index) {
    _currentEditIndex = index;
    notifyListeners();
  }

  void clearImageSelections() {
    _currentEditIndex = null;
    notifyListeners();
  }

  ImageProvider<Object> resolveExperienceImage(int index, String? logoPath) {
    // First check for web images
    if (kIsWeb && _webImages.containsKey(index) && _webImages[index] != null) {
      return MemoryImage(_webImages[index]!);
    }
    
    // Then check for mobile images
    if (!kIsWeb && _mobileImages.containsKey(index) && _mobileImages[index] != null) {
      return FileImage(_mobileImages[index]!);
    }

    // Check for temporary image during editing (-1 index)
    if (_currentEditIndex == null || index == _currentEditIndex) {
      if (kIsWeb && _webImages.containsKey(-1) && _webImages[-1] != null) {
        return MemoryImage(_webImages[-1]!);
      }
      
      if (!kIsWeb && _mobileImages.containsKey(-1) && _mobileImages[-1] != null) {
        return FileImage(_mobileImages[-1]!);
      }
    }

    // Check if it's a valid asset path
    if (logoPath != null && 
        logoPath.isNotEmpty && 
        (logoPath.startsWith('assets/') || logoPath.startsWith('assets/images/'))) {
      return AssetImage(logoPath);
    }

    // Final fallback to default asset
    return const AssetImage('assets/images/devsinn.png');
  }

  String? getImagePath(int index) {
    if (kIsWeb) {
      final bytes = index != -1 ? _webImages[index] : _webImages[-1];
      return bytes != null ? 'web_image_${DateTime.now().millisecondsSinceEpoch}' : null;
    } else {
      final file = index != -1 ? _mobileImages[index] : _mobileImages[-1];
      return file?.path;
    }
  }

  // Move temporary image to permanent storage
  void moveTemporaryImage(int newIndex) {
    if (kIsWeb && _webImages.containsKey(-1)) {
      _webImages[newIndex] = _webImages[-1];
      _webImages.remove(-1);
    } else if (!kIsWeb && _mobileImages.containsKey(-1)) {
      _mobileImages[newIndex] = _mobileImages[-1];
      _mobileImages.remove(-1);
    }
    notifyListeners();
  }

  void removeImage(int index) {
    _webImages.remove(index);
    _mobileImages.remove(index);
    notifyListeners();
  }

  void reset() {
    _webImages.clear();
    _mobileImages.clear();
    _currentEditIndex = null;
    notifyListeners();
  }
}