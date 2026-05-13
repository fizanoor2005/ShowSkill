import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:file_picker/file_picker.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:showskill/features/shared/cropper_widget.dart';

class FizaHeader extends StatefulWidget {
  final Size size;
  final GlobalKey homeKey;
  final String name;
  final String profession;
  final String? githubUrl;
  final String? linkedinUrl;
  final String? resumeurl;
  final String profileImage2;
  final Function()? ongreetingtap;
  final String greeting;
  final Function()? onprofessiontap;
  final Function()? onnametap;
  final bool isPreviewmode;
  final Function(String)? onResumeUpdate; // Callback to update resume URL
  final Function()? onResumeDelete; // Callback to delete resume URL
  final ValueChanged<String?>? onProfileImageChanged;
  final ValueChanged<String?>? onGithubUrlChanged;
  final ValueChanged<String?>? onLinkedinUrlChanged;
  final bool showTemplatePlaceholders;

  const FizaHeader({
    super.key,
    required this.size,
    required this.homeKey,
    required this.name,
    required this.profession,
    this.githubUrl,
    this.linkedinUrl,
    this.resumeurl,
    required this.profileImage2,
    this.ongreetingtap,
    required this.greeting,
    this.onprofessiontap,
    this.onnametap,
    this.isPreviewmode = false,
    this.onResumeUpdate,
    this.onResumeDelete,
    this.onProfileImageChanged,
    this.onGithubUrlChanged,
    this.onLinkedinUrlChanged,
    this.showTemplatePlaceholders = false,
  });

  @override
  State<FizaHeader> createState() => _FizaHeaderState();
}

class _FizaHeaderState extends State<FizaHeader> {
  File? selectedImage;
  Uint8List? webImage;
  final ImagePicker _picker = ImagePicker();
  PlatformFile? _selectedResumeFile;
  bool _isUploadingResume = false;
  Uint8List? _resumeBytes; // Store resume bytes for web download

  Future<void> _notifyProfileImageChanged({
    String? fileName,
    Uint8List? overrideBytes,
  }) async {
    if (widget.onProfileImageChanged == null) {
      return;
    }

    final bytes =
        overrideBytes ??
        (kIsWeb
            ? webImage
            : (selectedImage != null
                  ? await selectedImage!.readAsBytes()
                  : null));

    if (bytes == null) {
      widget.onProfileImageChanged!(null);
      return;
    }

    final mimeType = PortfolioMediaUtils.detectMimeType(
      fileName ?? (selectedImage?.path ?? 'fiza_header.jpg'),
      fallback: 'image/jpeg',
    );
    widget.onProfileImageChanged!(
      PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mimeType),
    );
  }

  Future<void> _pickImage() async {
    // keep for backward compatibility; use gallery pick
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      await _notifyProfileImageChanged(fileName: image.name);
      setState(() {});
    }
  }

  Future<void> _pickImageFromGallery() async {
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      await _notifyProfileImageChanged(fileName: image.name);
      setState(() {});
    }
  }

  Future<void> _takePhotoWithCamera() async {
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      setState(() {});
    }
  }

  Future<Uint8List?> _openCropperForCurrentImage() async {
    try {
      final bytes = kIsWeb
          ? webImage
          : (selectedImage != null ? await selectedImage!.readAsBytes() : null);
      if (bytes == null) return null;
      final result = await Navigator.of(context).push<Uint8List?>(
        MaterialPageRoute(builder: (_) => CropperScreen(imageBytes: bytes)),
      );
      if (result != null) {
        if (kIsWeb) {
          webImage = result;
        } else {
          // overwrite local file with cropped bytes
          final appDir = await getApplicationDocumentsDirectory();
          final savePath =
              '${appDir.path}/profile_cropped_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(savePath);
          await file.writeAsBytes(result);
          selectedImage = file;
        }
        await _notifyProfileImageChanged(
          fileName: selectedImage?.path ?? 'fiza_header.jpg',
          overrideBytes: result,
        );
        setState(() {});
      }
      return result;
    } catch (e) {
      return null;
    }
  }

  // ------------------ SELECT RESUME FILE ------------------
  Future<void> _selectResumeFile() async {
    if (widget.isPreviewmode) return;

    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
        withData: true, // Always get bytes
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _selectedResumeFile = result.files.first;
        });
        _uploadResume();
      }
    } catch (e) {
      _showSnackBar('Failed to select file: $e');
    }
  }

  // ------------------ UPLOAD RESUME ------------------
  Future<void> _uploadResume() async {
    if (_selectedResumeFile == null) return;

    setState(() => _isUploadingResume = true);

    try {
      // Store the bytes for download
      if (_selectedResumeFile!.bytes != null) {
        _resumeBytes = _selectedResumeFile!.bytes;
        if (widget.onResumeUpdate != null) {
          final mimeType = PortfolioMediaUtils.detectMimeType(
            _selectedResumeFile!.name,
            fallback: 'application/octet-stream',
          );
          widget.onResumeUpdate!(
            PortfolioMediaUtils.bytesToDataUrl(
              _resumeBytes!,
              mimeType: mimeType,
            ),
          );
        }
        _showSnackBar('Resume updated! Click Download to open it.');
      }
    } catch (e) {
      _showSnackBar('Failed to upload resume: $e');
    } finally {
      setState(() {
        _isUploadingResume = false;
        _selectedResumeFile = null;
      });
    }
  }

  // ------------------ DELETE RESUME ------------------
  Future<void> _deleteResume() async {
    if (widget.isPreviewmode) return;

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          title: Text('Delete Resume'),
          content: Text('Are you sure you want to delete the resume?'),
          actions: [
            TextButton(onPressed: () => context.pop(), child: Text('Cancel')),
            TextButton(
              onPressed: () {
                context.pop();
                _performDelete();
              },
              child: Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

  void _performDelete() {
    try {
      // Clear stored bytes
      _resumeBytes = null;

      // Call delete callback
      if (widget.onResumeDelete != null) {
        widget.onResumeDelete!();
      }

      _showSnackBar('Resume deleted');
      setState(() {});
    } catch (e) {
      _showSnackBar('Failed to delete: $e');
    }
  }

  // ------------------ DOWNLOAD RESUME ------------------
  Future<void> _downloadResume() async {
    try {
      // If we have resume bytes (newly uploaded file)
      if (_resumeBytes != null) {
        // For all platforms: save to documents directory
        if (kIsWeb) {
          // Try to open bytes as a data URL in the browser
          final mime = PortfolioMediaUtils.detectMimeType(
            'resume.pdf',
            fallback: 'application/pdf',
          );
          final dataUrl = PortfolioMediaUtils.bytesToDataUrl(
            _resumeBytes!,
            mimeType: mime,
          );
          try {
            await launchUrl(Uri.parse(dataUrl));
            return;
          } catch (_) {
            _showSnackBar('Resume ready in browser (open in new tab)');
            return;
          }
        } else {
          final appDir = await getApplicationDocumentsDirectory();
          final savePath =
              '${appDir.path}/Resume_${widget.name.replaceAll(' ', '_')}.pdf';
          final file = File(savePath);
          await file.writeAsBytes(_resumeBytes!);
          _showSnackBar('Resume saved to: $savePath');
          return;
        }
      }
      // If we have a URL (original resume)
      else if (widget.resumeurl != null && widget.resumeurl!.isNotEmpty) {
        final rv = widget.resumeurl!.trim();
        // Handle data: URLs (resume stored as data URL in public snapshot)
        if (rv.startsWith('data:')) {
          final bytes = PortfolioMediaUtils.tryDecodeDataUrl(rv);
          if (bytes != null) {
            if (kIsWeb) {
              try {
                await launchUrl(Uri.parse(rv));
                return;
              } catch (_) {
                _showSnackBar('Cannot open resume in browser');
                return;
              }
            }

            try {
              final appDir = await getApplicationDocumentsDirectory();
              final savePath =
                  '${appDir.path}/Resume_${widget.name.replaceAll(' ', '_')}.pdf';
              final file = File(savePath);
              await file.writeAsBytes(bytes);
              await launchUrl(Uri.file(savePath));
              return;
            } catch (e) {
              _showSnackBar('Cannot open resume');
              return;
            }
          } else {
            _showSnackBar('Cannot open resume');
            return;
          }
        } else {
          // Regular URL
          if (await canLaunchUrl(Uri.parse(rv))) {
            await launchUrl(Uri.parse(rv));
            return;
          } else {
            _showSnackBar('Cannot open resume');
            return;
          }
        }
      }
      // No resume available
      else {
        _showSnackBar('No resume available to download');
      }
    } catch (e) {
      _showSnackBar('Failed to download resume: $e');
    }
  }

  // ------------------ SNACKBAR ------------------
  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  bool _hasValidExternalUrl(String? value) {
    if (value == null) return false;
    final normalized = value.trim();
    return normalized.startsWith('http://') ||
        normalized.startsWith('https://');
  }

  Future<void> _editResumeUrl() async {
    if (widget.onResumeUpdate == null) {
      return;
    }

    final updatedUrl = await showPortfolioUrlInputDialog(
      context,
      title: 'Resume URL',
      label: 'Resume URL',
      initialValue: widget.resumeurl,
      hintText: 'https://example.com/resume.pdf',
    );

    if (updatedUrl == null) {
      return;
    }

    _resumeBytes = null;
    widget.onResumeUpdate!(updatedUrl);
    setState(() {});
    _showSnackBar(
      updatedUrl.isEmpty ? 'Resume URL cleared' : 'Resume URL saved',
    );
  }

  Future<void> _editSocialUrl({
    required String title,
    required String? initialValue,
    required ValueChanged<String?>? onChanged,
  }) async {
    if (onChanged == null) {
      return;
    }

    final updatedUrl = await showPortfolioUrlInputDialog(
      context,
      title: title,
      label: title,
      initialValue: initialValue,
    );

    if (updatedUrl == null) {
      return;
    }

    onChanged(updatedUrl);
    _showSnackBar(
      updatedUrl.isEmpty ? '$title URL cleared' : '$title URL saved',
    );
  }

  Future<void> _handleResumeTap() async {
    if (!widget.isPreviewmode) {
      await _editResumeUrl();
      return;
    }

    await _downloadResume();
  }

  Future<void> _handleSocialTap({
    required String title,
    required String? url,
    required ValueChanged<String?>? onChanged,
  }) async {
    if (!widget.isPreviewmode) {
      await _editSocialUrl(
        title: title,
        initialValue: url,
        onChanged: onChanged,
      );
      return;
    }

    if (!_hasValidExternalUrl(url)) {
      return;
    }

    await launchUrl(Uri.parse(url!.trim()));
  }

  ImageProvider<Object> getProfileImage() {
    if (kIsWeb) {
      return webImage != null
          ? MemoryImage(webImage!)
          : PortfolioMediaUtils.imageProviderFromSource(
              source: widget.profileImage2,
              fallbackAsset: widget.profileImage2.startsWith('assets/')
                  ? widget.profileImage2
                  : 'assets/images/fiza1.png',
            );
    } else {
      return selectedImage != null
          ? FileImage(selectedImage!)
          : PortfolioMediaUtils.imageProviderFromSource(
              source: widget.profileImage2,
              fallbackAsset: widget.profileImage2.startsWith('assets/')
                  ? widget.profileImage2
                  : 'assets/images/fiza1.png',
            );
    }
  }

  // ------------------ RESUME BUTTON WITH ACTION ICONS ------------------
  Widget _buildResumeSection() {
    final hasResume =
        widget.resumeurl != null && widget.resumeurl!.isNotEmpty ||
        _resumeBytes != null;
    final showPreviewResumePlaceholder =
        widget.showTemplatePlaceholders && !hasResume;

    if (widget.isPreviewmode && !hasResume && !showPreviewResumePlaceholder) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: 20, bottom: 20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Download Button
          InkWell(
            onTap: widget.isPreviewmode
                ? (hasResume ? _handleResumeTap : null)
                : _handleResumeTap,
            child: Container(
              height: 40,
              width: 200,
              decoration: BoxDecoration(
                color: hasResume || showPreviewResumePlaceholder
                    ? Color(0xFF344C36)
                    : Colors.grey,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: hasResume || showPreviewResumePlaceholder
                      ? Color(0xFF344C36)
                      : Colors.grey,
                  width: 2,
                ),
              ),
              child: Center(
                child: _isUploadingResume
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        hasResume || showPreviewResumePlaceholder
                            ? "Download Resume"
                            : "Upload Resume",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "font",
                        ),
                      ),
              ),
            ),
          ),

          // Action Icons (only in edit mode)
          if (!widget.isPreviewmode) ...[
            SizedBox(width: 10),

            // Edit Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(0xffFF6500),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: _selectResumeFile,
                icon: Icon(Icons.edit, color: Colors.white, size: 20),
                padding: EdgeInsets.zero,
                splashRadius: 20,
                tooltip: "Update Resume",
              ),
            ),

            // Delete Icon (only when resume exists)
            if (hasResume) ...[
              SizedBox(width: 10),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: _deleteResume,
                  icon: Icon(Icons.delete, color: Colors.white, size: 20),
                  padding: EdgeInsets.zero,
                  splashRadius: 20,
                  tooltip: "Delete Resume",
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool hasgithuburl =
        widget.githubUrl != null && widget.githubUrl!.isNotEmpty;
    bool haslinkednurl =
        widget.linkedinUrl != null && widget.linkedinUrl!.isNotEmpty;
    bool showEditableSocialPlaceholders = !widget.isPreviewmode;
    bool showPreviewSocialPlaceholders =
        widget.showTemplatePlaceholders && !hasgithuburl && !haslinkednurl;
    bool showGithubIcon =
        hasgithuburl ||
        showPreviewSocialPlaceholders ||
        showEditableSocialPlaceholders;
    bool showLinkedinIcon =
        haslinkednurl ||
        showPreviewSocialPlaceholders ||
        showEditableSocialPlaceholders;
    bool showicons = showGithubIcon || showLinkedinIcon;

    return Padding(
      padding: EdgeInsets.only(left: widget.size.width * 0.05),
      child: Column(
        children: [
          Container(
            key: widget.homeKey,
            width: double.infinity,
            color: Colors.white,
            child: widget.size.width >= 550
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: widget.size.width * 0.02,
                          top: widget.size.height * 0.2,
                          bottom: widget.size.height * 0.2,
                        ),
                        child: Container(
                          width: widget.size.width * 0.50,
                          color: Colors.white,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.greeting,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 50,
                                      fontFamily: "font",
                                    ),
                                  ),
                                  if (!widget.isPreviewmode &&
                                      widget.ongreetingtap != null)
                                    IconButton(
                                      onPressed: widget.ongreetingtap,
                                      icon: Icon(
                                        Icons.edit,
                                        color: Color(0xffFF6500),
                                        size: 24,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0,
                                      ),
                                      tooltip: "Edit Greeting",
                                    ),
                                ],
                              ),
                              SizedBox(height: 10),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "I'm ",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: widget.size.width > 1030
                                                  ? widget.size.width > 830
                                                        ? 60
                                                        : 50
                                                  : 50,
                                              color: Colors.black,
                                              fontFamily: "font",
                                            ),
                                          ),
                                          TextSpan(
                                            text: widget.name,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: widget.size.width > 1030
                                                  ? widget.size.width > 830
                                                        ? 60
                                                        : 50
                                                  : 50,
                                              color: Color(0xFFFAAD1A),
                                              fontFamily: "font1",
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (!widget.isPreviewmode &&
                                      widget.onnametap != null)
                                    IconButton(
                                      onPressed: widget.onnametap,
                                      icon: Icon(
                                        Icons.edit,
                                        color: Color(0xffFF6500),
                                        size: 24,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0,
                                      ),
                                      tooltip: "Edit Name",
                                    ),
                                ],
                              ),
                              SizedBox(height: 10),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.profession,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: widget.size.width > 1030
                                          ? 60
                                          : 50,
                                      fontFamily: "font",
                                    ),
                                  ),
                                  if (!widget.isPreviewmode &&
                                      widget.onprofessiontap != null)
                                    IconButton(
                                      onPressed: widget.onprofessiontap,
                                      icon: Icon(
                                        Icons.edit,
                                        color: Color(0xffFF6500),
                                        size: 24,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0,
                                      ),
                                      tooltip: "Edit Profession",
                                    ),
                                ],
                              ),

                              // Resume Section with buttons
                              _buildResumeSection(),

                              if (showicons)
                                Padding(
                                  padding: EdgeInsets.only(left: 40),
                                  child: Row(
                                    children: [
                                      if (showGithubIcon)
                                        InkWell(
                                          onTap: () {
                                            _handleSocialTap(
                                              title: 'GitHub',
                                              url: widget.githubUrl,
                                              onChanged:
                                                  widget.onGithubUrlChanged,
                                            );
                                          },
                                          child: Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              border: Border.all(
                                                color: Color(0xFFFAAD1A),
                                              ),
                                            ),
                                            child: Image.asset(
                                              "assets/images/github.png",
                                            ),
                                          ),
                                        ),
                                      if (showGithubIcon && showLinkedinIcon)
                                        SizedBox(width: 20),
                                      if (showLinkedinIcon)
                                        InkWell(
                                          onTap: () {
                                            _handleSocialTap(
                                              title: 'LinkedIn',
                                              url: widget.linkedinUrl,
                                              onChanged:
                                                  widget.onLinkedinUrlChanged,
                                            );
                                          },
                                          child: Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              border: Border.all(
                                                color: Color(0xFFFAAD1A),
                                              ),
                                            ),
                                            child: Image.asset(
                                              "assets/images/linkedn1.png",
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xFF344C36),
                            width: 3,
                          ),
                        ),
                        height: widget.size.width >= 768 ? 320 : 220,
                        width: widget.size.width >= 768 ? 290 : 220,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              child: CircleAvatar(
                                backgroundColor: Color(0xFFFAAD1A),
                                backgroundImage: getProfileImage(),
                              ),
                            ),
                            if (!widget.isPreviewmode)
                              Positioned(
                                bottom: 12,
                                right: widget.size.width >= 768 ? 40 : 12,
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: Color(0xffFF6500),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    splashRadius: 22,
                                    icon: Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    onPressed: () async {
                                      final hasUserImage = kIsWeb
                                          ? webImage != null
                                          : selectedImage != null;
                                      if (hasUserImage) {
                                        await showImageActionsDialog(
                                          context,
                                          pickFromGallery:
                                              _pickImageFromGallery,
                                          takePhoto: _takePhotoWithCamera,
                                          cropImage:
                                              _openCropperForCurrentImage,
                                          removeImage: () async {
                                            if (kIsWeb) {
                                              webImage = null;
                                            } else {
                                              selectedImage = null;
                                            }
                                            widget.onProfileImageChanged?.call(
                                              null,
                                            );
                                            setState(() {});
                                          },
                                        );
                                      } else {
                                        await showImageSourceDialog(
                                          context,
                                          pickFromGallery:
                                              _pickImageFromGallery,
                                          takePhoto: _takePhotoWithCamera,
                                        );
                                      }
                                    },
                                    tooltip: 'Change picture',
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(width: widget.size.width * 0.05),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: widget.size.width * 0.05,
                            right: widget.size.width * 0.05,
                            top: widget.size.height * 0.08,
                            bottom: widget.size.height * 0.08,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      widget.greeting,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 30,
                                        fontFamily: "font",
                                      ),
                                    ),
                                  ),
                                  if (!widget.isPreviewmode &&
                                      widget.ongreetingtap != null)
                                    IconButton(
                                      onPressed: widget.ongreetingtap,
                                      icon: Icon(
                                        Icons.edit,
                                        color: Color(0xffFF6500),
                                        size: 18,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0,
                                      ),
                                      tooltip: "Edit Greeting",
                                    ),
                                ],
                              ),
                              SizedBox(height: 10),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.topLeft,
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "I'm ",
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 30,
                                                fontFamily: "font",
                                              ),
                                            ),
                                            TextSpan(
                                              text: widget.name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 30,
                                                color: Color(0xFFFAAD1A),
                                                fontFamily: "font1",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (!widget.isPreviewmode &&
                                      widget.onnametap != null)
                                    IconButton(
                                      onPressed: widget.onnametap,
                                      icon: Icon(
                                        Icons.edit,
                                        color: Color(0xffFF6500),
                                        size: 18,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0,
                                      ),
                                      tooltip: "Edit Name",
                                    ),
                                ],
                              ),
                              SizedBox(height: 10),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      widget.profession,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 30,
                                        fontFamily: "font",
                                      ),
                                    ),
                                  ),
                                  if (!widget.isPreviewmode &&
                                      widget.onprofessiontap != null)
                                    IconButton(
                                      onPressed: widget.onprofessiontap,
                                      icon: Icon(
                                        Icons.edit,
                                        color: Color(0xffFF6500),
                                        size: 18,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0,
                                      ),
                                      tooltip: "Edit Profession",
                                    ),
                                ],
                              ),

                              // Resume Section for mobile
                              _buildResumeSection(),

                              if (showicons)
                                Padding(
                                  padding: EdgeInsets.only(left: 40),
                                  child: Row(
                                    children: [
                                      if (showGithubIcon)
                                        InkWell(
                                          onTap: () {
                                            _handleSocialTap(
                                              title: 'GitHub',
                                              url: widget.githubUrl,
                                              onChanged:
                                                  widget.onGithubUrlChanged,
                                            );
                                          },
                                          child: Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              border: Border.all(
                                                color: Color(0xFFFAAD1A),
                                              ),
                                            ),
                                            child: Image.asset(
                                              "assets/images/github.png",
                                            ),
                                          ),
                                        ),
                                      if (showGithubIcon && showLinkedinIcon)
                                        SizedBox(width: 20),
                                      if (showLinkedinIcon)
                                        InkWell(
                                          onTap: () {
                                            _handleSocialTap(
                                              title: 'LinkedIn',
                                              url: widget.linkedinUrl,
                                              onChanged:
                                                  widget.onLinkedinUrlChanged,
                                            );
                                          },
                                          child: Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              border: Border.all(
                                                color: Color(0xFFFAAD1A),
                                              ),
                                            ),
                                            child: Image.asset(
                                              "assets/images/linkedn1.png",
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              Padding(
                                padding: EdgeInsets.only(
                                  right: 30,
                                  top: 50,
                                  left: 20,
                                ),
                                child: Container(
                                  height: 200,
                                  width: 200,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Color(0xFF344C36),
                                      width: 3,
                                    ),
                                  ),
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Positioned.fill(
                                        child: CircleAvatar(
                                          backgroundColor: Color(0xFFFAAD1A),
                                          backgroundImage: getProfileImage(),
                                        ),
                                      ),
                                      if (!widget.isPreviewmode)
                                        Positioned(
                                          bottom: 10,
                                          right: 10,
                                          child: Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: Color(0xffFF6500),
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  blurRadius: 4,
                                                  offset: Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: IconButton(
                                              padding: EdgeInsets.zero,
                                              splashRadius: 20,
                                              icon: Icon(
                                                Icons.edit,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                              onPressed: () async {
                                                final hasUserImage = kIsWeb
                                                    ? webImage != null
                                                    : selectedImage != null;
                                                if (hasUserImage) {
                                                  await showImageActionsDialog(
                                                    context,
                                                    pickFromGallery:
                                                        _pickImageFromGallery,
                                                    takePhoto:
                                                        _takePhotoWithCamera,
                                                    cropImage:
                                                        _openCropperForCurrentImage,
                                                    removeImage: () async {
                                                      if (kIsWeb) {
                                                        webImage = null;
                                                      } else {
                                                        selectedImage = null;
                                                      }
                                                      widget
                                                          .onProfileImageChanged
                                                          ?.call(null);
                                                      setState(() {});
                                                    },
                                                  );
                                                } else {
                                                  await showImageSourceDialog(
                                                    context,
                                                    pickFromGallery:
                                                        _pickImageFromGallery,
                                                    takePhoto:
                                                        _takePhotoWithCamera,
                                                  );
                                                }
                                              },
                                              tooltip: 'Change picture',
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
