import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:flutter/material.dart';

class ProfileImageProvider extends ChangeNotifier {
  // Store CV data image URLs
  String? _cvProfileImage1Url;
  String? _cvProfileImage2Url;
  
  // Store custom selected images
  File? _selectedImage1; // For app bar (small)
  Uint8List? _webImage1;
  
  File? _selectedImage2; // For header (large)
  Uint8List? _webImage2;

  // Initialize with CV data
  void setCvImageUrls(String? profileImage1, String? profileImage2) {
    _cvProfileImage1Url = profileImage1;
    _cvProfileImage2Url = profileImage2;
    notifyListeners();
  }

  // Update app bar image
  void updateImage1(File? image) {
    _selectedImage1 = image;
    _webImage1 = null;
    notifyListeners();
  }

  void updateWebImage1(Uint8List? imageBytes) {
    _webImage1 = imageBytes;
    _selectedImage1 = null;
    notifyListeners();
  }

  // Update header image
  void updateImage2(File? image) {
    _selectedImage2 = image;
    _webImage2 = null;
    notifyListeners();
  }

  void updateWebImage2(Uint8List? imageBytes) {
    _webImage2 = imageBytes;
    _selectedImage2 = null;
    notifyListeners();
  }

  // Get app bar image (priority: custom > cv > default)
  ImageProvider<Object> getProfileImage1(String defaultImage) {
    // Priority 1: Custom selected image
    if (kIsWeb) {
      if (_webImage1 != null) return MemoryImage(_webImage1!);
    } else {
      if (_selectedImage1 != null) return FileImage(_selectedImage1!);
    }
    
    // Priority 2: CV data image URL
    if (_cvProfileImage1Url != null && _cvProfileImage1Url!.isNotEmpty) {
      return NetworkImage(_cvProfileImage1Url!);
    }
    
    // Priority 3: Default asset image
    return AssetImage(defaultImage);
  }

  // Get header image (priority: custom > cv > default)
  ImageProvider<Object> getProfileImage2(String defaultImage) {
    // Priority 1: Custom selected image
    if (kIsWeb) {
      if (_webImage2 != null) return MemoryImage(_webImage2!);
    } else {
      if (_selectedImage2 != null) return FileImage(_selectedImage2!);
    }
    
    // Priority 2: CV data image URL
    if (_cvProfileImage2Url != null && _cvProfileImage2Url!.isNotEmpty) {
      return NetworkImage(_cvProfileImage2Url!);
    }
    
    // Priority 3: Default asset image
    return AssetImage(defaultImage);
  }

  // Get about section image widget
  Widget getAboutSideImage(String defaultImage, bool Function(String) isNetworkImage) {
    // Priority 1: Custom selected image
    if (kIsWeb) {
      if (_webImage2 != null) {
        return Image.memory(_webImage2!, fit: BoxFit.cover);
      }
    } else {
      if (_selectedImage2 != null) {
        return Image.file(_selectedImage2!, fit: BoxFit.cover);
      }
    }
    
    // Priority 2: CV data image URL
    if (_cvProfileImage2Url != null && _cvProfileImage2Url!.isNotEmpty) {
      return Image.network(_cvProfileImage2Url!, fit: BoxFit.cover);
    }
    
    // Priority 3: Default image
    if (isNetworkImage(defaultImage)) {
      return Image.network(defaultImage, fit: BoxFit.cover);
    } else {
      return Image.asset(defaultImage, fit: BoxFit.cover);
    }
  }

  void resetImages() {
    _selectedImage1 = null;
    _webImage1 = null;
    _selectedImage2 = null;
    _webImage2 = null;
    notifyListeners();
  }
}