import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:html' as html; // For Web download

class SavedFile {
  final String name;
  final String path;
  final DateTime savedAt;
  final int size;

  SavedFile({
    required this.name,
    required this.path,
    required this.savedAt,
    required this.size,
  });
}

class FileManagerScreen extends StatefulWidget {
  const FileManagerScreen({super.key});

  @override
  State<FileManagerScreen> createState() => _FileManagerScreenState();
}

class _FileManagerScreenState extends State<FileManagerScreen> {
  PlatformFile? _selectedPlatformFile;
  final List<SavedFile> _savedFiles = [];
  bool _isSaving = false;

  // ------------------ PICK FILE ------------------
  Future<void> _selectFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      withData: kIsWeb ? true : false, // Web needs bytes
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedPlatformFile = result.files.first;
      });
    }
  }

  // ------------------ SAVE FILE ------------------
  Future<void> _saveFile(PlatformFile file) async {
    try {
      if (kIsWeb) {
        // Web: trigger download
        if (file.bytes != null) {
          final blob = html.Blob([file.bytes!]);
          final url = html.Url.createObjectUrlFromBlob(blob);
          html.AnchorElement(href: url)
            ..download = file.name
            ..click();
          html.Url.revokeObjectUrl(url);
          _showSnackBar('File downloaded (Web)');
        }
      } else {
        // Mobile/Desktop: save to Documents directory
        if (file.path != null) {
          final dir = await getApplicationDocumentsDirectory();
          final savePath = '${dir.path}/${file.name}';
          await File(file.path!).copy(savePath);

          // Add to saved files list
          setState(() {
            _savedFiles.add(
              SavedFile(
                name: file.name,
                path: savePath,
                savedAt: DateTime.now(),
                size: file.size,
              ),
            );
          });

          _showSnackBar('File saved locally');
        }
      }
    } catch (e) {
      _showSnackBar('Save failed: $e');
    }
  }

  // ------------------ OPEN FILE ------------------
  Future<void> _viewFile(SavedFile file) async {
    if (kIsWeb) {
      _showSnackBar('Opening files is not supported on Web');
      return;
    }

    final f = File(file.path);
    if (await f.exists()) {
      await OpenFile.open(file.path);
    } else {
      _showSnackBar('File not found');
    }
  }

  // ------------------ DELETE FILE ------------------
  Future<void> _deleteFile(int index) async {
    try {
      if (!kIsWeb) {
        final file = File(_savedFiles[index].path);
        if (await file.exists()) {
          await file.delete();
        }
      }

      setState(() => _savedFiles.removeAt(index));
      _showSnackBar('File deleted');
    } catch (e) {
      _showSnackBar('Delete failed: $e');
    }
  }

  // ------------------ SNACKBAR ------------------
  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  // ------------------ ICON ------------------
  IconData _getFileIcon(String name) {
    final n = name.toLowerCase();
    if (n.endsWith('.pdf')) return Icons.picture_as_pdf;
    if (n.endsWith('.jpg') || n.endsWith('.jpeg') || n.endsWith('.png')) {
      return Icons.image;
    }
    if (n.endsWith('.doc') || n.endsWith('.docx')) return Icons.description;
    return Icons.insert_drive_file;
  }

  // ------------------ UI ------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('File Manager'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: _selectFile,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: _selectFile,
                      icon: const Icon(Icons.upload_file),
                      label: const Text('SELECT FILE'),
                    ),
                    if (_selectedPlatformFile != null) ...[
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(
                            _getFileIcon(_selectedPlatformFile!.name),
                            size: 40,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _selectedPlatformFile!.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _isSaving
                          ? const CircularProgressIndicator()
                          : ElevatedButton.icon(
                              onPressed: () async {
                                if (_selectedPlatformFile != null) {
                                  setState(() => _isSaving = true);
                                  await _saveFile(_selectedPlatformFile!);
                                  setState(() => _isSaving = false);
                                  setState(() => _selectedPlatformFile = null);
                                }
                              },
                              icon: const Icon(Icons.save),
                              label: const Text('SAVE FILE'),
                            ),
                    ]
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _savedFiles.isEmpty
                  ? const Center(child: Text('No saved files'))
                  : ListView.builder(
                      itemCount: _savedFiles.length,
                      itemBuilder: (context, index) {
                        final file = _savedFiles[index];
                        return Card(
                          child: ListTile(
                            leading: Icon(_getFileIcon(file.name)),
                            title: Text(
                              file.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                                '${(file.size / 1024).toStringAsFixed(2)} KB • '
                                '${file.savedAt.day}/${file.savedAt.month}/${file.savedAt.year}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_red_eye,
                                      color: Colors.green),
                                  onPressed: () => _viewFile(file),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                  onPressed: () => _deleteFile(index),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            )
          ],
        ),
      ),
    );
  }
}
