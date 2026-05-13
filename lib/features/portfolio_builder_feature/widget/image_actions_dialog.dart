import 'dart:typed_data';
import 'package:flutter/material.dart';

/// Shows a simple dialog to let the user pick an image source (Gallery / Camera).
/// Returns `true` if the user picked an image (the provided callbacks completed),
/// otherwise `false` (user cancelled).
Future<bool> showImageSourceDialog(
  BuildContext context, {
  required Future<void> Function() pickFromGallery,
  required Future<void> Function() takePhoto,
}) async {
  bool picked = false;
  await showDialog<void>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text('Select Image Source'),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              _buildImageSourceOption(
                icon: Icons.photo_library,
                title: 'Gallery',
                onTap: () async {
                  Navigator.of(ctx).pop();
                  await pickFromGallery();
                  picked = true;
                },
              ),
              const SizedBox(height: 16),
              _buildImageSourceOption(
                icon: Icons.camera_alt,
                title: 'Camera',
                onTap: () async {
                  Navigator.of(ctx).pop();
                  await takePhoto();
                  picked = true;
                },
              ),
            ],
          ),
        ),
      );
    },
  );
  return picked;
}

/// Shows a dialog that matches the Edit Resume image actions (Change / Crop / Remove).
/// Callbacks are required to perform platform-specific pick/crop/remove actions.
Future<void> showImageActionsDialog(
  BuildContext context, {
  required Future<void> Function() pickFromGallery,
  required Future<void> Function() takePhoto,
  required Future<Uint8List?> Function()? cropImage,
  required Future<void> Function() removeImage,
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final maxWidth = MediaQuery.of(ctx).size.width * 0.92;
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Profile Image',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Choose an action for your profile image'),
                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6900),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          Navigator.of(ctx).pop();
                          await showImageSourceDialog(
                            context,
                            pickFromGallery: pickFromGallery,
                            takePhoto: takePhoto,
                          );
                        },
                        child: const Text('Change Image'),
                      ),
                    ),
                    const SizedBox(height: 8),

                    if (cropImage != null) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFB8C00),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            Navigator.of(ctx).pop();
                            await cropImage();
                          },
                          child: const Text('Crop Image'),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () async {
                          Navigator.of(ctx).pop();
                          await removeImage();
                        },
                        child: const Text('Remove Image'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              right: 0,
              child: GestureDetector(
                onTap: () => Navigator.of(ctx).pop(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 4),
                    ],
                  ),
                  child: const Icon(
                    Icons.close,
                    size: 20,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildImageSourceOption({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xffff6900), size: 24),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    ),
  );
}
