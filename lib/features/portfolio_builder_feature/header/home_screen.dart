import 'package:animate_do/animate_do.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/models/homescreen_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_asset.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
    show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_sized.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

// Using app-level HomeScreenProvider (registered in app_providers.dart)

// ==================== HOME SCREEN ====================
class HomeScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final String? nameOverride;
  final ValueChanged<String>? onNameChanged;
  final ValueChanged<String>? onGreetingChanged;
  final ValueChanged<String>? onProfessionChanged;
  final ValueChanged<String?>? onProfileImageChanged;
  final String? githubUrlOverride;
  final String? linkedinUrlOverride;
  final ValueChanged<String?>? onGithubUrlChanged;
  final ValueChanged<String?>? onLinkedinUrlChanged;

  const HomeScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.nameOverride,
    this.onNameChanged,
    this.onGreetingChanged,
    this.onProfessionChanged,
    this.onProfileImageChanged,
    this.githubUrlOverride,
    this.linkedinUrlOverride,
    this.onGithubUrlChanged,
    this.onLinkedinUrlChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? socialBI;
  File? selectedImage;
  Uint8List? webImage;
  bool _removedSavedProfileImage = false;
  final ImagePicker _picker = ImagePicker();
  // uses root HomeScreenProvider via Provider.of(context)

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextName = widget.nameOverride?.trim();
    final previousName = oldWidget.nameOverride?.trim();

    if (nextName != previousName && nextName != null && nextName.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final root = Provider.of<HomeScreenProvider>(context, listen: false);
        if (root.fullName != nextName) root.updateFullName(nextName);
      });
    }

    if (oldWidget.cvData != widget.cvData) {
      _removedSavedProfileImage = false;
      selectedImage = null;
      webImage = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final root = Provider.of<HomeScreenProvider>(context, listen: false);
        root.reset();
        root.initialize(
          greeting: _getGreeting(),
          fullName: nextName?.isNotEmpty == true ? nextName : _getName(),
          profession: _getProfession(),
          force: true,
        );
      });
    }
  }

  String? _getProfileImageSource() {
    if (widget.cvData?.isNotEmpty != true) {
      return null;
    }

    final first = widget.cvData!.first;
    final common = first['common'];
    final candidates = [
      common is Map ? common['profile_image1'] : null,
      common is Map ? common['profileImage1'] : null,
      first['profile_image1'],
      first['profileImage1'],
    ];

    for (final candidate in candidates) {
      final normalized = candidate?.toString().trim();
      if (normalized != null &&
          normalized.isNotEmpty &&
          normalized.toLowerCase() != 'null') {
        return normalized;
      }
    }

    return null;
  }

  Future<void> _notifyProfileImageChanged(
    Uint8List bytes, {
    required String mimeType,
  }) async {
    widget.onProfileImageChanged?.call(
      PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mimeType),
    );
  }

  // Get name from cvData
  String _getName() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return 'MUQADAS Tajamal';
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('common')) {
        return first['common']['name']?.toString() ?? 'MUQADAS Tajamal';
      }
      return first['name']?.toString() ?? 'MUQADAS Tajamal';
    } catch (e) {
      return 'MUQADAS Tajamal';
    }
  }

  String _getGreeting() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return "Hi, It's me";
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('common')) {
        return first['common']['greeting']?.toString() ?? "Hi, It's me";
      }
      return first['greeting']?.toString() ?? "Hi, It's me";
    } catch (e) {
      return "Hi, It's me";
    }
  }

  // Get profession from cvData
  String _getProfession() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return 'Flutter Developer';
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('common')) {
        return first['common']['profession']?.toString() ?? 'Flutter Developer';
      }
      return first['profession']?.toString() ?? 'Flutter Developer';
    } catch (e) {
      return 'Flutter Developer';
    }
  }

  // Get social links
  List<Map<String, dynamic>> _getSocialLinks() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return [];
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('common')) {
        final links = first['common']['social_links'];
        if (links is List) {
          return links.whereType<Map<String, dynamic>>().toList();
        }
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  bool _isValidExternalUrl(String? value) {
    if (value == null) return false;
    final url = value.trim();
    return url.startsWith('http://') || url.startsWith('https://');
  }

  Widget _wrapAlert(Widget alert) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: alert,
      ),
    );
  }

  // ✅ Edit Greeting Dialog (Fiza Style)
  void _showGreetingEditDialog() {
    final provider = Provider.of<HomeScreenProvider>(context, listen: false);
    final controller = TextEditingController(text: provider.greeting);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Greetings",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z !]")),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Greeting',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text: ' *',
                        style: TextStyle(color: Colors.red, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                hintText: "Enter new greetings",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 50,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Greeting cannot be empty';
                }
                final v = value.trim();
                if (v.length < 2) return 'Greeting too short (min 2 chars)';
                if (v.length > 50) return 'Too long (max 50 chars)';
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final updatedGreeting = controller.text.trim();
                  provider.updateGreeting(updatedGreeting);
                  widget.onGreetingChanged?.call(updatedGreeting);
                  Navigator.pop(context);
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Edit Name Dialog (Fiza Style)
  void _showNameEditDialog() {
    final provider = Provider.of<HomeScreenProvider>(context, listen: false);
    final controller = TextEditingController(text: provider.fullName);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Name",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z ]")),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Full Name',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text: ' *',
                        style: TextStyle(color: Colors.red, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                hintText: "Enter new name",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 50,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Name cannot be empty';
                }
                final v = value.trim();
                if (v.length < 2) return 'Name too short (min 2 chars)';
                if (v.length > 50) return 'Name too long (max 50 chars)';
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final updatedName = controller.text.trim();
                  provider.updateFullName(updatedName);
                  widget.onNameChanged?.call(updatedName);
                  Navigator.pop(context);
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Edit Profession Dialog (Fiza Style)
  void _showProfessionEditDialog() {
    final provider = Provider.of<HomeScreenProvider>(context, listen: false);
    final controller = TextEditingController(text: provider.profession);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Profession",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: controller,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z ]")),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Profession',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text: ' *',
                        style: TextStyle(color: Colors.red, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                hintText: "Enter new profession",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade600, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                contentPadding: EdgeInsets.all(12),
              ),
              style: TextStyle(color: Colors.black),
              maxLength: 60,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Profession cannot be empty';
                }
                final v = value.trim();
                if (v.length < 2) return 'Profession too short (min 2 chars)';
                if (v.length > 60) return 'Too long (max 60 chars)';
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final updatedProfession = controller.text.trim();
                  provider.updateProfession(updatedProfession);
                  widget.onProfessionChanged?.call(updatedProfession);
                  Navigator.pop(context);
                }
              },
              child: Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Image Methods
  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      if (kIsWeb) {
        webImage = bytes;
      } else {
        selectedImage = File(image.path);
      }
      _removedSavedProfileImage = false;
      await _notifyProfileImageChanged(
        bytes,
        mimeType: PortfolioMediaUtils.detectMimeType(
          image.name,
          fallback: 'image/jpeg',
        ),
      );
      setState(() {});
    }
  }

  Future<void> _takePhotoWithCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      final bytes = await image.readAsBytes();
      if (kIsWeb) {
        webImage = bytes;
      } else {
        selectedImage = File(image.path);
      }
      _removedSavedProfileImage = false;
      await _notifyProfileImageChanged(
        bytes,
        mimeType: PortfolioMediaUtils.detectMimeType(
          image.name,
          fallback: 'image/jpeg',
        ),
      );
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
              '${appDir.path}/profile_cropped_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(savePath);
          await file.writeAsBytes(result);
          selectedImage = file;
        }
        _removedSavedProfileImage = false;
        await _notifyProfileImageChanged(result, mimeType: 'image/jpeg');
        setState(() {});
      }
      return result;
    } catch (e) {
      return null;
    }
  }

  Future<void> _removeImage() async {
    if (kIsWeb) {
      webImage = null;
    } else {
      selectedImage = null;
    }
    _removedSavedProfileImage = true;
    widget.onProfileImageChanged?.call('');
    setState(() {});
  }

  ImageProvider<Object> getProfileImage() {
    if (kIsWeb) {
      if (webImage != null) {
        return MemoryImage(webImage!);
      }
    } else if (selectedImage != null) {
      return FileImage(selectedImage!);
    }

    return PortfolioMediaUtils.imageProviderFromSource(
      source: _removedSavedProfileImage ? '' : _getProfileImageSource(),
      fallbackAsset: "assets/images/m1.png",
    );
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  String? _extractSocialUrl({
    required List<Map<String, dynamic>> socialLinks,
    required List<String> platformKeywords,
    required List<String> urlKeywords,
  }) {
    for (final link in socialLinks) {
      final url = link['url']?.toString().trim() ?? '';
      final platform = link['platform']?.toString().toLowerCase() ?? '';

      if (!_isValidExternalUrl(url)) {
        continue;
      }

      final matchesPlatform = platformKeywords.any(
        (keyword) => platform.contains(keyword),
      );
      final matchesUrl = urlKeywords.any(
        (keyword) => url.toLowerCase().contains(keyword),
      );

      if (matchesPlatform || matchesUrl) {
        return url;
      }
    }

    return null;
  }

  Future<void> _showSocialUrlDialog({
    required String title,
    required String? initialValue,
    required ValueChanged<String?>? onChanged,
  }) async {
    if (onChanged == null) {
      return;
    }

    final updatedUrl = await showPortfolioUrlInputDialog(
      context,
      title: '$title URL',
      label: '$title URL',
      initialValue: initialValue,
    );

    if (updatedUrl == null) {
      return;
    }

    onChanged(updatedUrl);
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final bool isTemplatePreview = widget.cvData == null;
    final bool isPreviewMode = isTemplatePreview || widget.forcePreviewMode;

    final String initialGreeting = _getGreeting();
    final String initialFullName =
        widget.nameOverride?.trim().isNotEmpty == true
        ? widget.nameOverride!.trim()
        : _getName();
    final String initialProfession = _getProfession();

    final socialLinksData = _getSocialLinks();
    List<String> socialUrls = [];
    List<String> socialIcons = [];
    List<String> socialLabels = [];

    final githubUrl =
        widget.githubUrlOverride ??
        _extractSocialUrl(
          socialLinks: socialLinksData,
          platformKeywords: const ['github'],
          urlKeywords: const ['github.com'],
        );
    final linkedinUrl =
        widget.linkedinUrlOverride ??
        _extractSocialUrl(
          socialLinks: socialLinksData,
          platformKeywords: const ['linkedin'],
          urlKeywords: const ['linkedin.com'],
        );

    void addSocialEntry({
      required String label,
      required String asset,
      required String? url,
    }) {
      socialLabels.add(label);
      socialIcons.add(asset);
      socialUrls.add(_isValidExternalUrl(url) ? url!.trim() : '');
    }

    final showEditableSocialPlaceholders = !isPreviewMode;
    final showTemplateSocialPlaceholders = isTemplatePreview;

    if (_isValidExternalUrl(githubUrl) ||
        showEditableSocialPlaceholders ||
        showTemplateSocialPlaceholders) {
      addSocialEntry(label: 'GitHub', asset: AppAsset.github, url: githubUrl);
    }

    if (_isValidExternalUrl(linkedinUrl) ||
        showEditableSocialPlaceholders ||
        showTemplateSocialPlaceholders) {
      addSocialEntry(
        label: 'LinkedIn',
        asset: AppAsset.linked,
        url: linkedinUrl,
      );
    }

    final rootProvider = Provider.of<HomeScreenProvider>(
      context,
      listen: false,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final r = Provider.of<HomeScreenProvider>(context, listen: false);
      r.initialize(
        greeting: initialGreeting,
        fullName: initialFullName,
        profession: initialProfession,
      );
    });

    return Consumer<HomeScreenProvider>(
      builder: (context, provider, child) {
        final String greeting = provider.greeting;
        final String fullName = provider.fullName;
        final String profession = provider.profession;

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 40.0,
              horizontal: 40.0,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final bool isDesktop = constraints.maxWidth >= 830;

                if (isDesktop) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: _buildLeftContent(
                          size: size,
                          fullName: fullName,
                          profession: profession,
                          greeting: greeting,
                          socialUrls: socialUrls,
                          socialIcons: socialIcons,
                          socialLabels: socialLabels,
                          isPreviewMode: isPreviewMode,
                        ),
                      ),
                      const SizedBox(width: 40.0),
                      _buildProfileImage(isPreviewMode),
                    ],
                  );
                }

                return Column(
                  children: [
                    _buildLeftContent(
                      size: size,
                      fullName: fullName,
                      profession: profession,
                      greeting: greeting,
                      socialUrls: socialUrls,
                      socialIcons: socialIcons,
                      socialLabels: socialLabels,
                      isPreviewMode: isPreviewMode,
                    ),
                    const SizedBox(height: 40.0),
                    _buildMobileProfileImage(size, isPreviewMode),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileImage(bool isPreviewMode) {
    return SizedBox(
      height: 300.0,
      width: 300.0,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 3.0),
                borderRadius: BorderRadius.circular(200.0),
                image: DecorationImage(
                  image: getProfileImage(),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          if (!isPreviewMode)
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xffFF6500),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  splashRadius: 22,
                  icon: const Icon(Icons.edit, color: Colors.white, size: 20),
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
                        removeImage: _removeImage,
                      );
                    } else {
                      await showImageSourceDialog(
                        context,
                        pickFromGallery: _pickImageFromGallery,
                        takePhoto: _takePhotoWithCamera,
                      );
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMobileProfileImage(Size size, bool isPreviewMode) {
    return SizedBox(
      height: size.width * 0.4,
      width: size.width * 0.4,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 3.0),
                borderRadius: BorderRadius.circular(300.0),
                image: DecorationImage(
                  image: getProfileImage(),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          if (!isPreviewMode)
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xffFF6500),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  splashRadius: 20,
                  icon: const Icon(Icons.edit, color: Colors.white, size: 18),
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
                        removeImage: _removeImage,
                      );
                    } else {
                      await showImageSourceDialog(
                        context,
                        pickFromGallery: _pickImageFromGallery,
                        takePhoto: _takePhotoWithCamera,
                      );
                    }
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLeftContent({
    required Size size,
    required String fullName,
    required String profession,
    required String greeting,
    required List<String> socialUrls,
    required List<String> socialIcons,
    required List<String> socialLabels,
    required bool isPreviewMode,
  }) {
    final bool isWide = size.width > 436;

    Widget buildCompactEditButton({
      required VoidCallback onPressed,
      required String tooltip,
    }) {
      return SizedBox(
        width: 18,
        height: 18,
        child: IconButton(
          onPressed: onPressed,
          icon: const Icon(Icons.edit, color: Color(0xffFF6500), size: 14),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
          splashRadius: 12,
          tooltip: tooltip,
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Greeting with Edit Icon
        FadeInDown(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  greeting,
                  softWrap: true,
                  style: AppTextStyles.monteseratTextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontsize: size.width < 830 ? 20.0 : 40.0,
                  ),
                ),
              ),
              if (!isPreviewMode) ...[
                buildCompactEditButton(
                  onPressed: _showGreetingEditDialog,
                  tooltip: 'Edit Greeting',
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8.0),

        // Name with Edit Icon
        FadeInRight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  "I'm $fullName",
                  softWrap: true,
                  overflow: TextOverflow.visible,
                  style: AppTextStyles.HeadingStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontsize: size.width < 830 ? 22.0 : 40.0,
                  ),
                ),
              ),
              if (!isPreviewMode) ...[
                buildCompactEditButton(
                  onPressed: _showNameEditDialog,
                  tooltip: 'Edit Name',
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10.0),

        // Profession with Blue Box (No edit inside blue box anymore)
        FadeInLeft(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: isWide
                    ? Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: [
                          Text(
                            "I'm into ",
                            style: AppTextStyles.NormalStyle(
                              color: AppColors.white,
                              fontsize: 30.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            color: const Color(0xff0066CC),
                            padding: const EdgeInsets.all(8.0),
                            child: IgnorePointer(
                              child: ClipRect(
                                child: AnimatedTextKit(
                                  key: ValueKey(profession),
                                  isRepeatingAnimation: true,
                                  repeatForever: true,
                                  animatedTexts: [
                                    TyperAnimatedText(
                                      profession,
                                      textStyle: const TextStyle(
                                        fontSize: 32.0,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                      speed: const Duration(milliseconds: 400),
                                    ),
                                  ],
                                  displayFullTextOnTap: true,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "I'm into ",
                            style: AppTextStyles.NormalStyle(
                              color: AppColors.white,
                              fontsize: 20.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6.0),
                          Container(
                            color: const Color(0xff0066CC),
                            padding: const EdgeInsets.all(8.0),
                            child: AnimatedTextKit(
                              key: ValueKey(profession),
                              animatedTexts: [
                                TyperAnimatedText(
                                  profession,
                                  textStyle: AppTextStyles.monteseratStyle(
                                    color: AppColors.light,
                                    fontsize: 18.0,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                              repeatForever: true,
                            ),
                          ),
                        ],
                      ),
              ),
              if (!isPreviewMode) ...[
                buildCompactEditButton(
                  onPressed: _showProfessionEditDialog,
                  tooltip: 'Edit Profession',
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20.0),

        // Social Links
        if (socialUrls.isNotEmpty)
          SizedBox(
            height: 47.0,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: socialUrls.length,
              separatorBuilder: (_, __) => WSize(width: 10.0),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    final label = socialLabels[index];
                    if (!isPreviewMode) {
                      _showSocialUrlDialog(
                        title: label,
                        initialValue: socialUrls[index],
                        onChanged: label == 'GitHub'
                            ? widget.onGithubUrlChanged
                            : widget.onLinkedinUrlChanged,
                      );
                      return;
                    }

                    if (socialUrls[index].isNotEmpty) {
                      _launchURL(socialUrls[index]);
                    }
                  },
                  onHover: (v) {
                    final nextIndex = v ? index : null;
                    if (!mounted || socialBI == nextIndex) return;
                    setState(() => socialBI = nextIndex);
                  },
                  borderRadius: BorderRadius.circular(100.0),
                  child: _buildSocialButton(
                    asset: socialIcons[index],
                    hover: socialBI == index,
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Ink _buildSocialButton({required String asset, required bool hover}) {
    return Ink(
      width: 45.0,
      height: 45.0,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.bg1, width: 5.0),
        color: AppColors.white,
        shape: BoxShape.circle,
      ),
      padding: const EdgeInsets.all(6.0),
      child: Image.asset(
        asset,
        width: 10.0,
        height: 12.0,
        color: hover ? AppColors.light : AppColors.bg1,
      ),
    );
  }
}
