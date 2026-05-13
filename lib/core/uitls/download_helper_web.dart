import 'dart:typed_data';
import 'dart:html' as html;

/// Triggers browser download of [bytes] with given [filename]. Returns 'web'.
Future<String?> downloadFile(Uint8List bytes, String filename) async {
  try {
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', filename)
      ..click();
    html.Url.revokeObjectUrl(url);
    return 'web';
  } catch (e) {
    return null;
  }
}
