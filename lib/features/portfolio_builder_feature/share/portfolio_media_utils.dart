import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mime/mime.dart';

class PortfolioMediaUtils {
  static bool isRemoteUrl(String? value) {
    if (value == null) {
      return false;
    }

    final normalized = value.trim().toLowerCase();
    return normalized.startsWith('http://') ||
        normalized.startsWith('https://') ||
        normalized.startsWith('www.');
  }

  static bool isDataUrl(String? value) {
    if (value == null) {
      return false;
    }

    return value.trim().startsWith('data:');
  }

  static Uint8List? tryDecodeDataUrl(String? value) {
    if (!isDataUrl(value)) {
      return null;
    }

    final normalized = value!.trim();
    final commaIndex = normalized.indexOf(',');
    if (commaIndex == -1) {
      return null;
    }

    try {
      return base64Decode(normalized.substring(commaIndex + 1));
    } catch (_) {
      return null;
    }
  }

  static String bytesToDataUrl(
    Uint8List bytes, {
    String mimeType = 'application/octet-stream',
  }) {
    return 'data:$mimeType;base64,${base64Encode(bytes)}';
  }

  static String detectMimeType(
    String fileName, {
    required String fallback,
  }) {
    return lookupMimeType(fileName) ?? fallback;
  }

  static ImageProvider<Object> imageProviderFromSource({
    required String? source,
    required String fallbackAsset,
  }) {
    final normalized = source?.trim() ?? '';
    if (normalized.isEmpty) {
      return AssetImage(fallbackAsset);
    }

    if (isDataUrl(normalized)) {
      final bytes = tryDecodeDataUrl(normalized);
      if (bytes != null) {
        return MemoryImage(bytes);
      }
    }

    if (isRemoteUrl(normalized)) {
      return NetworkImage(normalized);
    }

    if (normalized.startsWith('assets/')) {
      return AssetImage(normalized);
    }

    return AssetImage(fallbackAsset);
  }
}
