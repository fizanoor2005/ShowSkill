import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:path_provider/path_provider.dart';

class FizaAppBar extends StatefulWidget implements PreferredSizeWidget {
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
  final bool isTemplateApplied;
  final VoidCallback? onApplyTemplate;
  final VoidCallback? onPreviewTap;
  final VoidCallback? onShareTap;
  final ValueChanged<String?>? onProfileImageChanged;
  final String previewButtonText;
  final String shareButtonText;

  const FizaAppBar({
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
    this.isTemplateApplied = false,
    this.onApplyTemplate,
    this.onPreviewTap,
    this.onShareTap,
    this.onProfileImageChanged,
    this.previewButtonText = 'Preview',
    this.shareButtonText = 'Get URL',
  });

  @override
  Size get preferredSize =>
      Size.fromHeight(size.width >= 850 ? kToolbarHeight + 1 : kToolbarHeight);

  @override
  State<FizaAppBar> createState() => _FizaAppBarState();
}

class _FizaAppBarState extends State<FizaAppBar> {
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
      fileName ?? (selectedImage?.path ?? 'fiza_appbar.jpg'),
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
          fileName: selectedImage?.path ?? 'fiza_appbar.jpg',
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
                  : 'assets/images/fiza1.png',
            );
    } else {
      return selectedImage != null
          ? FileImage(selectedImage!)
          : PortfolioMediaUtils.imageProviderFromSource(
              source: widget.profileImage1,
              fallbackAsset: widget.profileImage1.startsWith('assets/')
                  ? widget.profileImage1
                  : 'assets/images/fiza1.png',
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
            toolbarHeight: kToolbarHeight,
            backgroundColor: Color(0xFF344C36),
            iconTheme: IconThemeData(color: Colors.white),
            title: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: widget.size.width * 0.02,
                    right: widget.size.width * 0.01,
                  ),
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
                                final hasUserImage = kIsWeb
                                    ? webImage != null
                                    : selectedImage != null;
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
                                      widget.onProfileImageChanged?.call(null);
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
                Flexible(
                  child: Text(
                    widget.appbarname,
                    softWrap: true,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: "font",
                      color: Colors.white,
                    ),
                  ),
                ),
                if (!widget.isPreviewmode && widget.onAppBarNameTap != null)
                  IconButton(
                    onPressed: widget.onAppBarNameTap,
                    icon: Icon(Icons.edit, color: Color(0xffFF6500), size: 18),
                    padding: EdgeInsets.only(left: 8),
                    tooltip: "Edit Name",
                  ),
              ],
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: widget.size.width * 0.05),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                        "Home",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: "font",
                        ),
                      ),
                    ),
                    SizedBox(
                      width: widget.size.width >= 1050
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
                        "About",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: "font1",
                        ),
                      ),
                    ),
                    if (widget.showskill) ...[
                      SizedBox(
                        width: widget.size.width >= 1050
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
                          "Skills",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "font1",
                          ),
                        ),
                      ),
                    ],
                    if (widget.showeducation) ...[
                      SizedBox(
                        width: widget.size.width >= 1050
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
                          "Education",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "font1",
                          ),
                        ),
                      ),
                    ],
                    if (widget.showwork) ...[
                      SizedBox(
                        width: widget.size.width >= 1050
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
                          "Work",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "font1",
                          ),
                        ),
                      ),
                    ],
                    if (widget.showexperience) ...[
                      SizedBox(
                        width: widget.size.width >= 1050
                            ? widget.size.width * 0.02
                            : 0,
                      ),
                      TextButton(
                        onPressed: () {
                          Scrollable.ensureVisible(
                            widget.experienceKey.currentContext!,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text(
                          "Experience",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "font1",
                          ),
                        ),
                      ),
                    ],
                    SizedBox(
                      width: widget.size.width >= 1050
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
                        "Contact",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: "font1",
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    SizedBox(width: 8),
                    SizedBox(width: 8),
                    if (widget.onShareTap != null)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: TextButton(
                          onPressed: widget.onShareTap,
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xff344C36),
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
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff344C36),
                              fontFamily: "font1",
                            ),
                          ),
                        ),
                      ),
                    // Preview button
                    if (widget.onPreviewTap != null)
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
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "font1",
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Container(color: Color(0xFFFAAD1A), height: 1),
            ),
          )
        : AppBar(
            toolbarHeight: kToolbarHeight,
            backgroundColor: Color(0xFF344C36),
            iconTheme: IconThemeData(color: Colors.white),
            title: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: widget.size.width * 0.02,
                    right: widget.size.width * 0.01,
                  ),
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
                                final hasUserImage = kIsWeb
                                    ? webImage != null
                                    : selectedImage != null;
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
                                      widget.onProfileImageChanged?.call(null);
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
                            fontWeight: FontWeight.bold,
                            fontFamily: "font1",
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (!widget.isPreviewmode &&
                          widget.onAppBarNameTap != null)
                        IconButton(
                          onPressed: widget.onAppBarNameTap,
                          icon: Icon(
                            Icons.edit,
                            color: Color(0xffFF6500),
                            size: 18,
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
            actions: [
              if (widget.onShareTap != null)
                Padding(
                  padding: EdgeInsets.only(right: widget.size.width * 0.02),
                  child: IconButton(
                    onPressed: widget.onShareTap,
                    tooltip: widget.shareButtonText,
                    icon: const Icon(Icons.link, color: Colors.white),
                  ),
                ),
              if (widget.onPreviewTap != null)
                TextButton(
                  onPressed: widget.onPreviewTap,
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xffFF6500),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    widget.previewButtonText,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.white,
                      fontFamily: "font1",
                    ),
                  ),
                ),
              SizedBox(width: widget.size.width * 0.02),
              Builder(
                builder: (context) {
                  return InkWell(
                    onTap: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                    child: Icon(Icons.menu, color: Color(0xFFFAAD1A)),
                  );
                },
              ),
              SizedBox(width: widget.size.width * 0.02),
            ],
          );
  }
}
