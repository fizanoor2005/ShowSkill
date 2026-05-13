import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/features/cv_builder_feature/widget/edit_resume_section.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';

class KabeerAppBar extends StatefulWidget implements PreferredSizeWidget {
  final Size size;
  final String name;
  final String appbarname;
  final Function()? onAppBarNameTap;
  final String profileImage1;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey skillKey;
  final GlobalKey educationKey;
  final GlobalKey workKey;
  final GlobalKey experienceKey;
  final GlobalKey contactKey;
  final bool showskill;
  final bool showeducation;
  final bool showwork;
  final bool showexperience;
  final bool isPreviewmode;
  final VoidCallback? onPreviewTap;
  final VoidCallback? onShareTap;
  final ValueChanged<String?>? onProfileImageChanged;
  final String previewButtonText;
  final String shareButtonText;

  const KabeerAppBar({
    super.key,
    required this.size,
    required this.name,
    required this.appbarname,
    this.onAppBarNameTap,
    required this.profileImage1,
    required this.homeKey,
    required this.aboutKey,
    required this.skillKey,
    required this.educationKey,
    required this.workKey,
    required this.experienceKey,
    required this.contactKey,
    required this.showskill,
    required this.showeducation,
    required this.showwork,
    required this.showexperience,
    this.isPreviewmode = false,
    this.onPreviewTap,
    this.onShareTap,
    this.onProfileImageChanged,
    this.previewButtonText = 'Preview',
    this.shareButtonText = 'Get URL',
  });

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  State<KabeerAppBar> createState() => _KabeerAppBarState();
}

class _KabeerAppBarState extends State<KabeerAppBar> {
  File? selectedImage;
  Uint8List? webImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _notifyImageChanged({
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
      fileName ?? (selectedImage?.path ?? 'kabeer_appbar.jpg'),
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
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      await _notifyImageChanged(fileName: image.name);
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
      await _notifyImageChanged(fileName: image.name);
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
          final appDir = await getApplicationDocumentsDirectory();
          final savePath =
              '${appDir.path}/appbar_img_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(savePath);
          await file.writeAsBytes(result);
          selectedImage = file;
        }
        await _notifyImageChanged(
          fileName: selectedImage?.path ?? 'kabeer_appbar.jpg',
          overrideBytes: result,
        );
        setState(() {});
      }
      return result;
    } catch (_) {
      return null;
    }
  }


  bool _isNetworkImage(String url) {
    return url.startsWith('http://') ||
        url.startsWith('https://') ||
        url.startsWith('www.');
  }

  Future<void> _pickImage() async {
    if (widget.isPreviewmode) return;

    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      await _notifyImageChanged(fileName: image.name);
      setState(() {});
    }
  }

  ImageProvider<Object> getProfileImage() {
    if (kIsWeb) {
      return webImage != null
          ? MemoryImage(webImage!)
          : PortfolioMediaUtils.imageProviderFromSource(
              source: widget.profileImage1,
              fallbackAsset: widget.profileImage1.startsWith('assets/')
                  ? widget.profileImage1
                  : 'assets/images/kabeer.png',
            );
    } else {
      return selectedImage != null
          ? FileImage(selectedImage!)
          : PortfolioMediaUtils.imageProviderFromSource(
              source: widget.profileImage1,
              fallbackAsset: widget.profileImage1.startsWith('assets/')
                  ? widget.profileImage1
                  : 'assets/images/kabeer.png',
            );
    }
  }

  @override
  Widget build(BuildContext context) {
    final compactAppBarName = widget.appbarname.length > 4
        ? '${widget.appbarname.substring(0, 4)}...'
        : widget.appbarname;

    return widget.size.width >= 850
        ? AppBar(
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(color: Color(0xff7c2824), height: 1),
            ),
            backgroundColor: Colors.white,
            title: Padding(
              padding: EdgeInsets.only(left: widget.size.width * 0.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: !widget.isPreviewmode ? _pickImage : null,
                    child: SizedBox(
                      height: 40,
                      width: 40,
                        child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0xFFFAAD1A),
                        backgroundImage: getProfileImage(),
                        radius: 20,
                      ),
                      if (!widget.isPreviewmode)
                        Positioned(
                          bottom: -4,
                          right: -4,
                          child: Container(
                            width: 20,
                            height: 20,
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
                              splashRadius: 20,
                              icon: Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 12,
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
                  SizedBox(width: widget.size.width * 0.01),
                  GestureDetector(
                    onTap: !widget.isPreviewmode
                        ? widget.onAppBarNameTap
                        : null,
                    child: Text(
                      widget.appbarname.length > 10
                          ? '${widget.appbarname.substring(0, 10)}...'
                          : widget.appbarname,
                      style: TextStyle(
                        color: Color(0xff7c2824),
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (!widget.isPreviewmode && widget.onAppBarNameTap != null)
                    IconButton(
                      onPressed: widget.onAppBarNameTap,
                      icon: Icon(
                        Icons.edit,
                        color: Color(0xffFF6500),
                        size: 18,
                      ),
                      padding: EdgeInsets.only(left: 8),
                      tooltip: "Edit Name",
                    ),
                ],
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: widget.size.width * 0.04),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(
                      onPressed: () {
                        Scrollable.ensureVisible(
                          widget.homeKey.currentContext!,
                          duration: Duration(milliseconds: 600),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        'Home',
                        style: TextStyle(
                          color: Color(0xff7c2824),
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: widget.size.width >= 1030
                          ? widget.size.width * 0.02
                          : 0,
                    ),
                    TextButton(
                      onPressed: () {
                        Scrollable.ensureVisible(
                          widget.aboutKey.currentContext!,
                          duration: Duration(milliseconds: 600),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        'About',
                        style: TextStyle(
                          color: Color(0xff7c2824),
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (widget.showskill) ...[
                      SizedBox(
                        width: widget.size.width >= 1030
                            ? widget.size.width * 0.02
                            : 0,
                      ),

                      TextButton(
                        onPressed: () {
                          Scrollable.ensureVisible(
                            widget.skillKey.currentContext!,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text(
                          'Skills',
                          style: TextStyle(
                            color: Color(0xff7c2824),
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    if (widget.showeducation) ...[
                      SizedBox(
                        width: widget.size.width >= 1030
                            ? widget.size.width * 0.02
                            : 0,
                      ),
                      TextButton(
                        onPressed: () {
                          Scrollable.ensureVisible(
                            widget.educationKey.currentContext!,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text(
                          'Education',
                          style: TextStyle(
                            color: Color(0xff7c2824),
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    if (widget.showwork) ...[
                      SizedBox(
                        width: widget.size.width >= 1030
                            ? widget.size.width * 0.02
                            : 0,
                      ),

                      TextButton(
                        onPressed: () {
                          Scrollable.ensureVisible(
                            widget.workKey.currentContext!,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text(
                          'Work',
                          style: TextStyle(
                            color: Color(0xff7c2824),
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    if (widget.showexperience) ...[
                      SizedBox(
                        width: widget.size.width >= 1030
                            ? widget.size.width * 0.02
                            : 0,
                      ),

                      IconButton(
                        onPressed: () {
                          Scrollable.ensureVisible(
                            widget.experienceKey.currentContext!,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: Text(
                          'Experience',
                          style: TextStyle(
                            color: Color(0xff7c2824),
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    SizedBox(
                      width: widget.size.width >= 1030
                          ? widget.size.width * 0.02
                          : 0,
                    ),

                    TextButton(
                      onPressed: () {
                        Scrollable.ensureVisible(
                          widget.contactKey.currentContext!,
                          duration: Duration(milliseconds: 600),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        'Contact',
                        style: TextStyle(
                          color: Color(0xff7c2824),
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    if (widget.onShareTap != null) ...[
                      SizedBox(
                        width: widget.size.width >= 1030
                            ? widget.size.width * 0.02
                            : 8,
                      ),
                      TextButton(
                        onPressed: widget.onShareTap,
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xff7c2824),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          widget.shareButtonText,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    if (widget.onPreviewTap != null) ...[
                      SizedBox(
                        width: widget.size.width >= 1030
                            ? widget.size.width * 0.02
                            : 8,
                      ),
                      TextButton(
                        onPressed: widget.onPreviewTap,
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0xffFF6500),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          widget.previewButtonText,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          )
        : AppBar(
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(color: Color(0xff7c2824), height: 1),
            ),
            backgroundColor: Colors.white,
            title: Padding(
              padding: EdgeInsets.only(left: widget.size.width * 0.04),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: !widget.isPreviewmode ? _pickImage : null,
                    child: SizedBox(
                      height: 40,
                      width: 40,
                        child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0xFFFAAD1A),
                        backgroundImage: getProfileImage(),
                        radius: 20,
                      ),
                      if (!widget.isPreviewmode)
                        Positioned(
                          bottom: -4,
                          right: -4,
                          child: Container(
                            width: 20,
                            height: 20,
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
                              splashRadius: 20,
                              icon: Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 12,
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
                  SizedBox(width: widget.size.width * 0.01),
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: Text(
                            compactAppBarName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Color(0xff7c2824),
                              fontFamily: 'Montserrat',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (!widget.isPreviewmode && widget.onAppBarNameTap != null)
                          IconButton(
                            onPressed: widget.onAppBarNameTap,
                            icon: Icon(
                              Icons.edit,
                              color: Color(0xffFF6500),
                              size: 16,
                            ),
                            padding: EdgeInsets.only(left: 4),
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            tooltip: "Edit Name",
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.onShareTap != null)
                    Padding(
                      padding: EdgeInsets.only(right: widget.size.width * 0.03),
                      child: IconButton(
                        onPressed: widget.onShareTap,
                        tooltip: widget.shareButtonText,
                        icon: const Icon(Icons.link, color: Color(0xff7c2824)),
                      ),
                    ),
                  if (widget.onPreviewTap != null)
                    Padding(
                      padding: EdgeInsets.only(right: widget.size.width * 0.03),
                      child: TextButton(
                        onPressed: widget.onPreviewTap,
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0xffFF6500),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          widget.previewButtonText,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  Builder(
                    builder: (context) {
                      return InkWell(
                        onTap: () {
                          Scaffold.of(context).openEndDrawer();
                        },
                        child: Icon(Icons.menu, color: Color(0xff7c2824)),
                      );
                    },
                  ),
                  SizedBox(width: widget.size.width * 0.04),
                ],
              ),
            ],
          );
  }
}
