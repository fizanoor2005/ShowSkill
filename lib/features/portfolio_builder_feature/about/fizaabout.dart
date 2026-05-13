import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:path_provider/path_provider.dart';

class FizaAboutSection extends StatefulWidget {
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
  final ValueChanged<String?>? onProfileImageChanged;

  const FizaAboutSection({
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
    this.onProfileImageChanged,
  });

  @override
  State<FizaAboutSection> createState() => _FizaAboutSectionState();
}

class _FizaAboutSectionState extends State<FizaAboutSection> {
  File? selectedImage;
  Uint8List? webImage;
  final ImagePicker _picker = ImagePicker();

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
      fileName ?? (selectedImage?.path ?? 'fiza_about.jpg'),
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
          final appDir = await getApplicationDocumentsDirectory();
          final savePath =
              '${appDir.path}/about_img_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(savePath);
            await file.writeAsBytes(result);
            selectedImage = file;
          }
          await _notifyProfileImageChanged(
            fileName: selectedImage?.path ?? 'fiza_about.jpg',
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
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        selectedImage = File(image.path);
      }
      await _notifyProfileImageChanged(fileName: image.name);
      setState(() {});
    }
  }

  Widget getSideImage() {
    if (kIsWeb) {
      if (webImage != null) {
        return Image.memory(webImage!, fit: BoxFit.cover);
      }
    } else {
      if (selectedImage != null) {
        return Image.file(selectedImage!, fit: BoxFit.cover);
      }
    }

    // Default image
    final provider = PortfolioMediaUtils.imageProviderFromSource(
      source: widget.side_image1,
      fallbackAsset: widget.side_image1.startsWith('assets/')
          ? widget.side_image1
          : 'assets/images/fiza1.png',
    );
    return Image(image: provider, fit: BoxFit.cover);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.grey[200],
      child: widget.size.width >= 768
          ? Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: widget.size.height * 0.05,
                    bottom: widget.size.height * 0.05,
                  ),

                  child: Container(
                    key: widget.aboutKey,
                    color: Colors.grey[200],
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person, size: 50, color: Color(0xFF344C36)),
                        Text(
                          " About ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 50,
                            color: Color(0xFF344C36),
                            fontFamily: "font",
                          ),
                        ),
                        Text(
                           "Me",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 50,
                            color: Color(0xFFFAAD1A),
                            fontFamily: "font",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: widget.size.width * 0.05,
                            right: widget.size.width * 0.04,
                            bottom: widget.size.width * 0.05,
                          ),
                          child: Stack(
                                    clipBehavior: Clip.none,
                            children: [
                              Container(
                                
                                height: widget.size.height * 0.70,
                                width: widget.size.width * 0.30,
                                color: Color(0xFF344C36),
                                child: getSideImage(),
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
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: widget.size.width * 0.05,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          "I'm ${widget.name}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                            color: Color(0xFFFAAD1A),
                                            fontFamily: "font",
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          widget.profession,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                            color: Color(0xFFFAAD1A),
                                            fontFamily: "font",
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        widget.abouttext,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontFamily: "font1",
                                          fontWeight: FontWeight.bold,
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
                                        padding: EdgeInsets.only(left: 8),
                                        tooltip: "Edit About Text",
                                      ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Email: ",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFFAAD1A),
                                        fontFamily: "font",
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        widget.email,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontFamily: "font1",
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    if (!widget.isPreviewmode &&
                                        widget.onemailtap != null)
                                      IconButton(
                                        onPressed: widget.onemailtap,
                                        icon: Icon(
                                          Icons.edit,
                                          color: Color(0xffFF6500),
                                          size: 18,
                                        ),
                                        padding: EdgeInsets.only(left: 8),
                                        tooltip: "Edit Email",
                                      ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Place: ",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFFAAD1A),
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "font",
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        widget.location,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontFamily: "font1",
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    if (!widget.isPreviewmode &&
                                        widget.onlocationtap != null)
                                      IconButton(
                                        onPressed: widget.onlocationtap,
                                        icon: Icon(
                                          Icons.edit,
                                          color: Color(0xffFF6500),
                                          size: 18,
                                        ),
                                        padding: EdgeInsets.only(left: 8),
                                        tooltip: "Edit Location",
                                      ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Phone Number: ",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFFAAD1A),
                                        fontFamily: "font",
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        widget.phone,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontFamily: "font1",
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    if (!widget.isPreviewmode &&
                                        widget.onphonetap != null)
                                      IconButton(
                                        onPressed: widget.onphonetap,
                                        icon: Icon(
                                          Icons.edit,
                                          color: Color(0xffFF6500),
                                          size: 18,
                                        ),
                                        padding: EdgeInsets.only(left: 8),
                                        tooltip: "Edit Phone",
                                      ),
                                  ],
                                ),
                                SizedBox(height: widget.size.height * 0.05),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            )
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: widget.size.height * 0.03,
                    bottom: widget.size.height * 0.05,
                  ),
                  child: Container(
                    key: widget.aboutKey,
                    color: Colors.grey[200],
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person, size: 50, color: Color(0xFF344C36)),
                        Text(
                          " About ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 50,
                            color: Color(0xFF344C36),
                            fontFamily: "font",
                          ),
                        ),
                        Text(
                          "Me",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 50,
                            color: Color(0xFFFAAD1A),
                            fontFamily: "font",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  color: Colors.grey[200],
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding:EdgeInsets.only(left: widget.size.width * 0.08, right: widget.size.width * 0.08),
                        child: Container(
                           
                          // width: widget.size.width * 0.40,
                          color: Color(0xFF344C36),
                          // child: getSideImage(),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              getSideImage(),
                               if (!widget.isPreviewmode)
                          Positioned(
                          bottom: -4,
                          right: -6,
                          child: Container(
                            width: 36,
                            height: 36,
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
                      ),
                     
                      Padding(
                        padding: EdgeInsets.only(
                          left: widget.size.width * 0.05,
                          right: widget.size.width * 0.05,
                          top: widget.size.height * 0.05,
                        ),
                        child: Container(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        "I'm ${widget.name}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: Color(0xFFFAAD1A),
                                          fontFamily: "font",
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      widget.profession,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Color(0xFFFAAD1A),
                                        fontFamily: "font",
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: widget.size.height * 0.02),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      widget.abouttext,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: "font1",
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
                                        size: 14,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(
                                        minWidth: 0,
                                        minHeight: 0
                                      ),
                                      tooltip: "Edit About Text",
                                    ),
                                ],
                              ),
                              SizedBox(height: widget.size.height * 0.02),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Email: ",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFFFAAD1A),
                                      fontFamily: "font",
                                      fontWeight: FontWeight.bold,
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
                                              fontSize: 16,
                                              fontFamily: "font1",
                                              fontWeight: FontWeight.bold,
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
                              SizedBox(height: 3),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Place: ",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFFFAAD1A),
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "font",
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
                                              fontSize: 16,
                                              fontFamily: "font1",
                                              fontWeight: FontWeight.bold,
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
                              SizedBox(height: 3),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Phone Number: ",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFFFAAD1A),
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "font",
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
                                              fontSize: 16,
                                              fontFamily: "font1",
                                              fontWeight: FontWeight.bold,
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
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: widget.size.height * 0.05),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
