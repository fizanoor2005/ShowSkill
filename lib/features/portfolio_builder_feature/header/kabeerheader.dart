import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/features/cv_builder_feature/widget/edit_resume_section.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:file_picker/file_picker.dart'; // Added for file selection

class KabeerHeader extends StatefulWidget {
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

  const KabeerHeader({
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
  State<KabeerHeader> createState() => _KabeerHeaderState();
}

class _KabeerHeaderState extends State<KabeerHeader> {
  File? selectedImage;
  Uint8List? webImage;
  final ImagePicker _picker = ImagePicker();
  PlatformFile? _selectedResumeFile;
  bool _isUploadingResume = false;
  Uint8List? _resumeBytes; // Store resume bytes for web download

  bool _isNetworkImage(String url) {
    return url.startsWith('http://') ||
        url.startsWith('https://') ||
        url.startsWith('www.');
  }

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
      fileName ?? (selectedImage?.path ?? 'kabeer_header.jpg'),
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
      await _notifyProfileImageChanged(fileName: image.name);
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
          fileName: selectedImage?.path ?? 'kabeer_header.jpg',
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
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          'Delete Resume',
          style: TextStyle(
            color: Color(0xff7c2824),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text('Are you sure you want to delete the resume?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              _performDelete();
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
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
        final appDir = await getApplicationDocumentsDirectory();
        final savePath =
            '${appDir.path}/Resume_${widget.name.replaceAll(' ', '_')}.pdf';
        final file = File(savePath);
        await file.writeAsBytes(_resumeBytes!);

        if (kIsWeb) {
          _showSnackBar('Resume saved to downloads');
        } else {
          _showSnackBar('Resume saved to: $savePath');
        }
      }
      // If we have a URL (original resume)
      else if (widget.resumeurl != null && widget.resumeurl!.isNotEmpty) {
        // Use your original working download logic
        if (await canLaunchUrl(Uri.parse(widget.resumeurl!))) {
          await launchUrl(Uri.parse(widget.resumeurl!));
        } else {
          _showSnackBar('Cannot open resume');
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
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 2),
        backgroundColor: Color(0xff7c2824),
      ),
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
                  : 'assets/images/kaber.png',
            );
    } else {
      return selectedImage != null
          ? FileImage(selectedImage!)
          : PortfolioMediaUtils.imageProviderFromSource(
              source: widget.profileImage2,
              fallbackAsset: widget.profileImage2.startsWith('assets/')
                  ? widget.profileImage2
                  : 'assets/images/kaber.png',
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
      padding: EdgeInsets.only(top: widget.size.height * 0.02),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Always show the resume button; style it light/disabled until a
          // resume is available (matches FizaHeader behaviour).
          Container(
            height: widget.size.width >= 650 ? 60 : 46,
            width: widget.size.width >= 650 ? 200 : 160,
            decoration: BoxDecoration(
              color: hasResume || showPreviewResumePlaceholder
                  ? Color(0xff7c2824)
                  : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Center(
              child: InkWell(
                onTap: widget.isPreviewmode
                    ? (hasResume ? _handleResumeTap : null)
                    : _handleResumeTap,
                child: _isUploadingResume
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: hasResume ? Colors.white : Colors.grey,
                        ),
                      )
                    : Text(
                        hasResume || showPreviewResumePlaceholder
                            ? 'Download Resume'
                            : 'Upload Resume',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          color: hasResume || showPreviewResumePlaceholder
                              ? Colors.white
                              : Colors.black54,
                          fontSize: widget.size.width >= 650 ? 18 : 14,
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
              width: widget.size.width >= 650 ? 40 : 30,
              height: widget.size.width >= 650 ? 40 : 30,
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
                icon: Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: widget.size.width >= 650 ? 20 : 16,
                ),
                padding: EdgeInsets.zero,
                splashRadius: 20,
                tooltip: "Update Resume",
              ),
            ),

            // Delete Icon (only when resume exists)
            if (hasResume) ...[
              SizedBox(width: 10),
              Container(
                width: widget.size.width >= 650 ? 40 : 30,
                height: widget.size.width >= 650 ? 40 : 30,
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
                  icon: Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: widget.size.width >= 650 ? 20 : 16,
                  ),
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

    return widget.size.width >= 650
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                key: widget.homeKey,
                // height: 530,
                width: widget.size.width * 0.60,
                child: Padding(
                  padding: EdgeInsets.only(left: widget.size.width * 0.08),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.greeting,
                                style: TextStyle(
                                  fontFamily: 'opensans',
                                  fontSize: 40,
                                  height: 1.0,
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
                        ],
                      ),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "I'm ",
                                        style: TextStyle(
                                          fontFamily: 'opensans',
                                          fontSize: 40,
                                        ),
                                      ),
                                      TextSpan(
                                        text: widget.name,
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontSize: 40,
                                          color: Color(0xff7c2824),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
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
                          ),
                        ],
                      ),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "I'm ",
                                        style: TextStyle(
                                          fontFamily: 'opensans',
                                          fontSize: 40,
                                        ),
                                      ),
                                      TextSpan(
                                        text: widget.profession,
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 40,
                                          color: Color(0xff7c2824),
                                        ),
                                      ),
                                    ],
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
                          ),
                        ],
                      ),

                      // Resume Section with buttons
                      _buildResumeSection(),

                      if (showicons)
                        Padding(
                          padding: EdgeInsets.only(
                            top: widget.size.height * 0.02,
                            left: widget.size.width * 0.03,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showGithubIcon)
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Color(0xff7c2824),
                                      width: 1,
                                    ),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      _handleSocialTap(
                                        title: 'GitHub',
                                        url: widget.githubUrl,
                                        onChanged: widget.onGithubUrlChanged,
                                      );
                                    },
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Color(0xffFDEDCD),
                                      child: Image.asset(
                                        'assets/images/github.png',
                                        height: 34,
                                        width: 34,
                                      ),
                                    ),
                                  ),
                                ),
                              SizedBox(width: widget.size.width * 0.02),
                              if (showLinkedinIcon)
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Color(0xff7c2824),
                                      width: 1,
                                    ),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      _handleSocialTap(
                                        title: 'LinkedIn',
                                        url: widget.linkedinUrl,
                                        onChanged: widget.onLinkedinUrlChanged,
                                      );
                                    },
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Color(0xffFDEDCD),
                                      child: Image.asset(
                                        'assets/images/linke.png',
                                        height: 110,
                                        width: 110,
                                      ),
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
              Padding(
                padding: EdgeInsets.only(right: widget.size.width * 0.04),
                child: GestureDetector(
                  onTap: !widget.isPreviewmode ? _pickImage : null,
                  child: SizedBox(
                    height: 530,
                    width: widget.size.width * 0.35,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: widget.size.width >= 830 ? 480 : 300,
                          width: widget.size.width >= 830 ? 480 : 300,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: getProfileImage(),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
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
                                              widget.onProfileImageChanged
                                                  ?.call('');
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
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                key: widget.homeKey,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: widget.size.width * 0.08,
                    right: widget.size.width * 0.08,
                    top: widget.size.height * 0.08,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              widget.greeting,
                              style: TextStyle(
                                fontFamily: 'opensans',
                                fontSize: 26,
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
                              // padding: EdgeInsets.only(left: 8),
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                              tooltip: "Edit Greeting",
                            ),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.topLeft,

                              child: RichText(
                                textAlign: TextAlign.left,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "I'm ",
                                      style: TextStyle(
                                        fontFamily: 'opensans',
                                        fontSize: 26,
                                        color: Colors.black,
                                      ),
                                    ),
                                    TextSpan(
                                      text: widget.name,
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: 28,
                                        color: Color(0xff7c2824),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          if (!widget.isPreviewmode && widget.onnametap != null)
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

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: RichText(
                                textAlign: TextAlign.left,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "I'm ",
                                      style: TextStyle(
                                        fontFamily: 'opensans',
                                        fontSize: 26,
                                        color: Colors.black,
                                      ),
                                    ),
                                    TextSpan(
                                      text: widget.profession,
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: 28,
                                        color: Color(0xff7c2824),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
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
                          padding: EdgeInsets.only(
                            top: widget.size.height * 0.02,
                            left: widget.size.width * 0.08,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showGithubIcon)
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Color(0xff7c2824),
                                      width: 1,
                                    ),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      _handleSocialTap(
                                        title: 'GitHub',
                                        url: widget.githubUrl,
                                        onChanged: widget.onGithubUrlChanged,
                                      );
                                    },
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Color(0xffFDEDCD),
                                      child: Image.asset(
                                        'assets/images/github.png',
                                        height: 34,
                                        width: 34,
                                      ),
                                    ),
                                  ),
                                ),
                              if (showLinkedinIcon)
                                SizedBox(width: widget.size.width * 0.04),
                              if (showLinkedinIcon)
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                      color: Color(0xff7c2824),
                                      width: 1,
                                    ),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      _handleSocialTap(
                                        title: 'LinkedIn',
                                        url: widget.linkedinUrl,
                                        onChanged: widget.onLinkedinUrlChanged,
                                      );
                                    },
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Color(0xffFDEDCD),
                                      child: Image.asset(
                                        'assets/images/linke.png',
                                        height: 150,
                                        width: 150,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                      GestureDetector(
                        onTap: !widget.isPreviewmode ? _pickImage : null,
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: widget.size.width * 0.10,
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 372,
                                width: 480,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Positioned.fill(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                            image: getProfileImage(),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (!widget.isPreviewmode)
                                      Positioned(
                                        bottom: 100,
                                        right: widget.size.width >= 768
                                            ? 40
                                            : 25,
                                        child: Container(
                                          width: 44,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color: Color(0xffFF6500),
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(
                                                  0.2,
                                                ),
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
                                                    widget.onProfileImageChanged
                                                        ?.call('');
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
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
  }
}
