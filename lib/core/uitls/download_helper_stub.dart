import 'dart:typed_data';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

/// Saves [bytes] to a sensible downloads location and returns the file path.
Future<String?> downloadFile(Uint8List bytes, String filename) async {
  try {
    Directory? targetDir;

    if (Platform.isAndroid) {
      // Prefer the public Downloads folder so the file is visible to the user
      final publicDownload = Directory('/storage/emulated/0/Download');
      if (await publicDownload.exists()) {
        targetDir = publicDownload;
      } else {
        final dirs = await getExternalStorageDirectories(type: StorageDirectory.downloads);
        targetDir = (dirs != null && dirs.isNotEmpty) ? dirs.first : await getTemporaryDirectory();
      }
    } else if (Platform.isIOS) {
      // iOS doesn't expose a public Downloads folder; use Documents
      targetDir = await getApplicationDocumentsDirectory();
    } else {
      // Desktop platforms: try Downloads, fallback to temp
      targetDir = await getDownloadsDirectory();
      targetDir ??= await getTemporaryDirectory();
    }

    final file = File('${targetDir.path}/$filename');
    await file.writeAsBytes(bytes);
    return file.path;
  } catch (e) {
    return null;
  }
}
