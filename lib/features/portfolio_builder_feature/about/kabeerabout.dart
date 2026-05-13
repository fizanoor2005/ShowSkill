import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/features/cv_builder_feature/widget/edit_resume_section.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

class KabeerAboutSection extends StatefulWidget {
  final Size size;
  final GlobalKey aboutKey;
  final String name;
  final String profession;
  final String abouttext;
  final String email;
  final String location;
  final String phone;
  final String side_image1;
  final bool Function(String) isNetworkImage;
  final Function()? onabouttap;
  final Function()? onemailtap;
  final Function()? onlocationtap;
  final Function()? onphonetap;
  final bool isPreviewmode;
  final String? resumeurl;
  final ValueChanged<String?>? onResumeUrlChanged;
  final ValueChanged<String?>? onProfileImageChanged;
  final bool showTemplatePlaceholders;

  const KabeerAboutSection({
    super.key,
    required this.size,
    required this.aboutKey,
    required this.name,
    required this.profession,
    required this.abouttext,
    required this.email,
    required this.location,
    required this.phone,
    required this.side_image1,
    required this.isNetworkImage,
    this.onabouttap,
    this.onemailtap,
    this.onlocationtap,
    this.onphonetap,
    this.isPreviewmode = false,
    this.resumeurl,
    this.onResumeUrlChanged,
    this.onProfileImageChanged,
    this.showTemplatePlaceholders = false,
  });

  @override
  State<KabeerAboutSection> createState() => _KabeerAboutSectionState();
}

class _KabeerAboutSectionState extends State<KabeerAboutSection> {
  File? selectedImage;
  Uint8List? webImage;
  final ImagePicker _picker = ImagePicker();
  bool _removedSavedProfileImage = false;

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
      fileName ?? (selectedImage?.path ?? 'kabeer_about.jpg'),
      fallback: 'image/jpeg',
    );
    widget.onProfileImageChanged!(
      PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mimeType),
    );
  }

 Future<void> _pickImageFromGallery() async {
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _removedSavedProfileImage = false;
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
      _removedSavedProfileImage = false;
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
        _removedSavedProfileImage = false;
        if (kIsWeb) {
          webImage = result;
        } else {
          final appDir = await getApplicationDocumentsDirectory();
          final savePath =
              '${appDir.path}/about_img_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(savePath);
          await file.writeAsBytes(result);
          selectedImage = file;
        }
        await _notifyProfileImageChanged(
          fileName: selectedImage?.path ?? 'kabeer_about.jpg',
          overrideBytes: result,
        );
        setState(() {});
      }
      return result;
    } catch (_) {
      return null;
    }
  }

  Future<void> _pickImage() async {
    if (widget.isPreviewmode) return;

    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      _removedSavedProfileImage = false;
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      await _notifyProfileImageChanged(fileName: image.name);
      setState(() {});
    }
  }

  ImageProvider<Object> getSideImage() {
    if (kIsWeb) {
      if (webImage != null) {
        return MemoryImage(webImage!);
      }
    } else {
      if (selectedImage != null) {
        return FileImage(selectedImage!);
      }
    }

    if (_removedSavedProfileImage) {
      return const AssetImage('assets/images/kaber.png');
    }

    return PortfolioMediaUtils.imageProviderFromSource(
      source: widget.side_image1,
      fallbackAsset: widget.side_image1.startsWith('assets/')
          ? widget.side_image1
          : 'assets/images/kaber.png',
    );
  }

  Future<void> _handleResumeTap() async {
    if (!widget.isPreviewmode) {
      if (widget.onResumeUrlChanged == null) {
        return;
      }

      final updatedUrl = await showPortfolioUrlInputDialog(
        context,
        title: 'Resume URL',
        label: 'Resume URL',
        initialValue: widget.resumeurl,
        hintText: 'https://example.com/resume.pdf',
      );

      if (updatedUrl != null) {
        widget.onResumeUrlChanged!(updatedUrl);
      }
      return;
    }

    final url = widget.resumeurl?.trim() ?? '';
    if (url.isEmpty) {
      return;
    }

    await launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    bool hasresumeurl =
        widget.resumeurl != null && widget.resumeurl!.isNotEmpty;
    bool showResumePlaceholder =
        widget.showTemplatePlaceholders && !hasresumeurl;
    bool showResumeButton = hasresumeurl || showResumePlaceholder;

    return Container(
      child: widget.size.width >= 768
          ? Column(
              children: [
                Container(
                  key: widget.aboutKey,
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(top: widget.size.height * 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person, size: 40, color: Color(0xff7c2824)),
                        SizedBox(width: widget.size.width * 0.03),
                        Text(
                          'About',
                          style: TextStyle(
                            color: Color(0xff7c2824),
                            fontFamily: 'Montserrat',
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: widget.size.width * 0.95,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: !widget.isPreviewmode ? _pickImage : null,
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: widget.size.height * 0.05,
                            bottom: widget.size.height * 0.05,
                            left: widget.size.width * 0.05,
                            right: widget.size.width * 0.02,
                          ),
                          child: Column(
                            children: [
                              SizedBox(
                                height: widget.size.height * 0.70,
                                width: widget.size.width * 0.30,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Positioned.fill(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          color: Color(0xff7c2824),
                                          image: DecorationImage(
                                            image: getSideImage(),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (!widget.isPreviewmode)
                                      Positioned(
                                        bottom: -4,
                                        right: -4,
                                        child: Container(
                                          width: 36,
                                          height: 36,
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
                                            splashRadius: 20,
                                            icon: Icon(
                                              Icons.edit,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                           onPressed: () async {
                                final hasUserImage = kIsWeb ? webImage != null : selectedImage != null;
                                if (hasUserImage) {
                                  await showImageActionsDialog(
                                    context,
                                    pickFromGallery: _pickImageFromGallery,
                                    takePhoto: _takePhotoWithCamera,
                                    cropImage: _openCropperForCurrentImage,
                                    removeImage: () async {
                                      if (kIsWeb) {
                                        webImage = null;
                                      } else {
                                        selectedImage = null;
                                      }
                                      _removedSavedProfileImage = true;
                                      widget.onProfileImageChanged?.call('');
                                      setState(() {});
                                    },
                                  );
                                } else {
                                  await showImageSourceDialog(
                                    context,
                                    pickFromGallery: _pickImageFromGallery,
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
                      Padding(
                        padding: EdgeInsets.only(
                          top: widget.size.height * 0.08,
                          bottom: widget.size.height * 0.08,
                          right: widget.size.width * 0.05,
                        ),
                        child: Container(
                          width: widget.size.width * 0.50,
                          decoration: BoxDecoration(
                            color: Color(0xff7c2824),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                              bottom: widget.size.height * 0.04,
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: widget.size.width * 0.03,
                                    right: widget.size.width * 0.03,
                                    top: widget.size.height * 0.04,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        "I'm ${widget.name}",
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          color: Color(0xffFDEDCD),
                                          fontSize: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: widget.size.width * 0.03,
                                    right: widget.size.width * 0.03,
                                    top: widget.size.height * 0.00,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        widget.profession,
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          color: Color(0xffFDEDCD),
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          left: widget.size.width * 0.03,
                                          right: widget.size.width * 0.03,
                                          top: widget.size.height * 0.02,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                widget.abouttext,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontFamily: 'Montserrat',
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            if (!widget.isPreviewmode &&
                                                widget.onabouttap != null)
                                              IconButton(
                                                onPressed: widget.onabouttap,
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
                                                tooltip: "Edit About Text",
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: widget.size.width * 0.03,
                                    right: widget.size.width * 0.03,
                                    top: widget.size.height * 0.02,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Email : ',
                                        style: TextStyle(
                                          color: Color(0xffFDEDCD),
                                          fontFamily: 'Montserrat',
                                          fontSize: 16,
                                        ),
                                      ),
                                      Expanded(
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                widget.email,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontFamily: 'Montserrat',
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            if (!widget.isPreviewmode &&
                                                widget.onemailtap != null)
                                              Positioned(
                                                right: -6,
                                                top: 0,
                                                child: Container(
                                                  width: 32,
                                                  height: 32,
                                                  child: IconButton(
                                                    padding: EdgeInsets.zero,
                                                    splashRadius: 20,
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: Color(0xffFF6500),
                                                      size: 14,
                                                    ),
                                                    onPressed: widget.onemailtap,
                                                    tooltip: "Edit Email",
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: widget.size.width * 0.03,
                                    right: widget.size.width * 0.03,
                                    top: widget.size.height * 0.01,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Place : ',
                                        style: TextStyle(
                                          color: Color(0xffFDEDCD),
                                          fontFamily: 'Montserrat',
                                          fontSize: 16,
                                        ),
                                      ),
                                      Expanded(
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                widget.location,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontFamily: 'Montserrat',
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            if (!widget.isPreviewmode &&
                                                widget.onlocationtap != null)
                                              Positioned(
                                                right: -6,
                                                top: 0,
                                                child: Container(
                                                  width: 32,
                                                  height: 32,
                                                  child: IconButton(
                                                    padding: EdgeInsets.zero,
                                                    splashRadius: 20,
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: Color(0xffFF6500),
                                                      size: 14,
                                                    ),
                                                    onPressed: widget.onlocationtap,
                                                    tooltip: "Edit Location",
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: widget.size.width * 0.03,
                                    right: widget.size.width * 0.03,
                                    top: widget.size.height * 0.01,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Phone Number : ',
                                        style: TextStyle(
                                          color: Color(0xffFDEDCD),
                                          fontFamily: 'Montserrat',
                                          fontSize: 16,
                                        ),
                                      ),
                                      Expanded(
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                widget.phone,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontFamily: 'Montserrat',
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            if (!widget.isPreviewmode &&
                                                widget.onphonetap != null)
                                              Positioned(
                                                right: -6,
                                                top: 0,
                                                child: Container(
                                                  width: 32,
                                                  height: 32,
                                                  child: IconButton(
                                                    padding: EdgeInsets.zero,
                                                    splashRadius: 20,
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: Color(0xffFF6500),
                                                      size: 14,
                                                    ),
                                                    onPressed: widget.onphonetap,
                                                    tooltip: "Edit Phone",
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (showResumeButton)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: widget.size.height * 0.02,
                                      left: widget.size.width * 0.03,
                                      bottom: widget.size.height * 0.04,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 44,
                                          width: 120,
                                          decoration: BoxDecoration(
                                            color: Color(0xffFDEDCD),
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                          ),
                                          child: Center(
                                            child: InkWell(
                                              onTap: (hasresumeurl ||
                                                      !widget.isPreviewmode)
                                                  ? _handleResumeTap
                                                  : null,
                                              child: Text(
                                                'Resume =>',
                                                style: TextStyle(
                                                  fontFamily: 'Montserrat',
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xff7c2824),
                                                  fontSize: 16,
                                                ),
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
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.02),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: widget.size.height * 0.0),
                    child: Container(
                      key: widget.aboutKey,
                      height: 50,
                      width: 180,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(top: widget.size.height * 0.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.person,
                              size: 30,
                              color: Color(0xff7c2824),
                            ),
                            SizedBox(width: widget.size.width * 0.03),
                            Text(
                              'About',
                              style: TextStyle(
                                color: Color(0xff7c2824),
                                fontFamily: 'Montserrat',
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            GestureDetector(
                              onTap: !widget.isPreviewmode ? _pickImage : null,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: widget.size.height * 0.04,
                                ),
                                child: Container(
                                  height: widget.size.height * 0.52,
                                  width: widget.size.height * 0.52,
                                 
                                   child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Positioned.fill(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          color: Color(0xff7c2824),
                                          image: DecorationImage(
                                            image: getSideImage(),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (!widget.isPreviewmode)
                                      Positioned(
                                        bottom: -4,
                                        right: -4,
                                        child: Container(
                                          width: 36,
                                          height: 36,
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
                                            splashRadius: 20,
                                            icon: Icon(
                                              Icons.edit,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                           onPressed: () async {
                                final hasUserImage = kIsWeb ? webImage != null : selectedImage != null;
                                if (hasUserImage) {
                                  await showImageActionsDialog(
                                    context,
                                    pickFromGallery: _pickImageFromGallery,
                                    takePhoto: _takePhotoWithCamera,
                                    cropImage: _openCropperForCurrentImage,
                                    removeImage: () async {
                                      if (kIsWeb) {
                                        webImage = null;
                                      } else {
                                        selectedImage = null;
                                      }
                                      _removedSavedProfileImage = true;
                                      widget.onProfileImageChanged?.call('');
                                      setState(() {});
                                    },
                                  );
                                } else {
                                  await showImageSourceDialog(
                                    context,
                                    pickFromGallery: _pickImageFromGallery,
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
                              ),
                            ),
                            Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: widget.size.height * 0.02,
                                    right: widget.size.width * 0.05,
                                    left: widget.size.width * 0.05,
                                    bottom: widget.size.height * 0.04,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xff7c2824),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        top: widget.size.height * 0.02,
                                        bottom: widget.size.height * 0.02,
                                      ),
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: widget.size.width * 0.03,
                                              right: widget.size.width * 0.03,
                                              top: widget.size.height * 0.01,
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      "I'm ${widget.name}",
                                                      style: TextStyle(
                                                        fontFamily:
                                                            'Montserrat',
                                                        color: Color(
                                                          0xffFDEDCD,
                                                        ),
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: widget.size.width * 0.03,
                                              right: widget.size.width * 0.03,
                                              top: widget.size.height * 0.00,
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    widget.profession,
                                                    style: TextStyle(
                                                      fontFamily: 'Montserrat',
                                                      color: Color(0xffFDEDCD),
                                                      fontSize: 18,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                    left:
                                                        widget.size.width *
                                                        0.03,
                                                    right:
                                                        widget.size.width *
                                                        0.03,
                                                    top:
                                                        widget.size.height *
                                                        0.01,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          widget.abouttext,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontFamily:
                                                                'Montserrat',
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                      ),
                                                      
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              if (!widget
                                                              .isPreviewmode &&
                                                          widget.onabouttap !=
                                                              null)
                                                        IconButton(
                                                          onPressed:
                                                              widget.onabouttap,
                                                          icon: Icon(
                                                            Icons.edit,
                                                            color: Color(
                                                              0xffFF6500,
                                                            ),
                                                            size: 14,
                                                          ),
                                                          // padding: EdgeInsets.only(left: 4),
                                                          padding:
                                                              EdgeInsets.zero,
                                                          constraints:
                                                              BoxConstraints(
                                                                minWidth: 0,
                                                                minHeight: 0,
                                                              ),
                                                          tooltip:
                                                              "Edit About Text",
                                                        ),
                                            ],
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: widget.size.width * 0.03,
                                              right: widget.size.width * 0.03,
                                              top: widget.size.height * 0.01,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Email : ',
                                                  style: TextStyle(
                                                    color: Color(0xffFDEDCD),
                                                    fontFamily: 'Montserrat',
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Stack(
                                                    clipBehavior: Clip.none,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            Alignment.centerLeft,
                                                        child: Text(
                                                          widget.email,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 16,
                                                            fontFamily:
                                                                'Montserrat',
                                                          ),
                                                        ),
                                                      ),
                                                      if (!widget.isPreviewmode &&
                                                          widget.onemailtap !=
                                                              null)
                                                        Positioned(
                                                          right: -6,
                                                          top: 0,
                                                          child: Container(
                                                            width: 32,
                                                            height: 32,
                                                            child: IconButton(
                                                              padding:
                                                                  EdgeInsets.zero,
                                                              splashRadius: 20,
                                                              icon: Icon(
                                                                Icons.edit,
                                                                color: Color(
                                                                    0xffFF6500),
                                                                size: 14,
                                                              ),
                                                              onPressed:
                                                                  widget.onemailtap,
                                                              tooltip:
                                                                  "Edit Email",
                                                            ),
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: widget.size.width * 0.03,
                                              right: widget.size.width * 0.03,
                                              top: widget.size.height * 0.00,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Place : ',
                                                  style: TextStyle(
                                                    color: Color(0xffFDEDCD),
                                                    fontFamily: 'Montserrat',
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Stack(
                                                    clipBehavior: Clip.none,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            Alignment.centerLeft,
                                                        child: Text(
                                                          widget.location,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontFamily:
                                                                'Montserrat',
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                      ),
                                                      if (!widget.isPreviewmode &&
                                                          widget.onlocationtap !=
                                                              null)
                                                        Positioned(
                                                          right: -6,
                                                          top: 0,
                                                          child: Container(
                                                            width: 32,
                                                            height: 32,
                                                            child: IconButton(
                                                              padding:
                                                                  EdgeInsets.zero,
                                                              splashRadius: 20,
                                                              icon: Icon(
                                                                Icons.edit,
                                                                color: Color(
                                                                    0xffFF6500),
                                                                size: 14,
                                                              ),
                                                              onPressed:
                                                                  widget.onlocationtap,
                                                              tooltip:
                                                                  "Edit Location",
                                                            ),
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: widget.size.width * 0.03,
                                              right: widget.size.width * 0.03,
                                              top: widget.size.height * 0.00,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Phone Number : ',
                                                  style: TextStyle(
                                                    color: Color(0xffFDEDCD),
                                                    fontFamily: 'Montserrat',
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Stack(
                                                    clipBehavior: Clip.none,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            Alignment.centerLeft,
                                                        child: Text(
                                                          widget.phone,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontFamily:
                                                                'Montserrat',
                                                            fontSize: 16,
                                                          ),
                                                        ),
                                                      ),
                                                      if (!widget.isPreviewmode &&
                                                          widget.onphonetap !=
                                                              null)
                                                        Positioned(
                                                          right: -6,
                                                          top: 0,
                                                          child: Container(
                                                            width: 32,
                                                            height: 32,
                                                            child: IconButton(
                                                              padding:
                                                                  EdgeInsets.zero,
                                                              splashRadius: 20,
                                                              icon: Icon(
                                                                Icons.edit,
                                                                color: Color(
                                                                    0xffFF6500),
                                                                size: 14,
                                                              ),
                                                              onPressed:
                                                                  widget.onphonetap,
                                                              tooltip:
                                                                  "Edit Phone",
                                                            ),
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (showResumeButton)
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: widget.size.height * 0.01,
                                                left: widget.size.width * 0.03,
                                                bottom:
                                                    widget.size.height * 0.02,
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    height:
                                                        widget.size.height *
                                                        0.05,
                                                    width:
                                                        widget.size.width *
                                                        0.25,
                                                    decoration: BoxDecoration(
                                                      color: Color(0xffFDEDCD),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            40,
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: InkWell(
                                                        onTap: (hasresumeurl ||
                                                                !widget
                                                                    .isPreviewmode)
                                                            ? _handleResumeTap
                                                            : null,
                                                        child: Text(
                                                          'Resume =>',
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'Montserrat',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Color(
                                                              0xff7c2824,
                                                            ),
                                                            fontSize: 14,
                                                          ),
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
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
