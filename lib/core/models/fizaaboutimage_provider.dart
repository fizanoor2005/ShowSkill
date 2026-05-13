import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

class FizaAboutImageProvider extends ChangeNotifier {
  // About Section Image State
  File? _selectedAboutImage;
  Uint8List? _webAboutImage;

  // Getters
  File? get selectedAboutImage => _selectedAboutImage;
  Uint8List? get webAboutImage => _webAboutImage;

  // About Image Methods
  void updateAboutImage(File? image) {
    _selectedAboutImage = image;
    notifyListeners();
  }

  void updateWebAboutImage(Uint8List? imageBytes) {
    _webAboutImage = imageBytes;
    notifyListeners();
  }

  Widget getSideImage(String defaultImage, bool Function(String) isNetworkImage) {
    if (kIsWeb) {
      if (_webAboutImage != null) {
        return Image.memory(
          _webAboutImage!,
          fit: BoxFit.cover,
        );
      }
    } else {
      if (_selectedAboutImage != null) {
        return Image.file(
          _selectedAboutImage!,
          fit: BoxFit.cover,
        );
      }
    }

    // Default image
    if (isNetworkImage(defaultImage)) {
      return Image.network(defaultImage, fit: BoxFit.cover);
    } else {
      return Image.asset(defaultImage, fit: BoxFit.cover);
    }
  }

  void resetAboutImage() {
    _selectedAboutImage = null;
    _webAboutImage = null;
    notifyListeners();
  }
}