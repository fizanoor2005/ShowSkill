import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/portfolio_builder_feature/about/about_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/contacts_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/education/portfolio_editable_education_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/experience/portfolio_editable_experience_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_share_snapshot.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_template_keys.dart';
import 'package:showskill/features/portfolio_builder_feature/share/public_portfolio_link_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/skills/portfolio_editable_skill_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/work/portfolio_editable_project_screen.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class PortfolioScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool publicView;

  const PortfolioScreen({super.key, this.cvData, this.publicView = false});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  bool _isPreviewActive = false;
  bool _isPublishingPublicUrl = false;
  String? _publicPortfolioSlug;
  String? _greetingOverride;
  String? _nameOverride;
  String? _appBarNameOverride;
  String? _professionOverride;
  String? _appBarImageOverride;
  String? _homeImageOverride;
  String? _aboutNameOverride;
  String? _aboutProfessionOverride;
  String? _aboutDescriptionOverride;
  String? _aboutEmailOverride;
  String? _aboutLocationOverride;
  String? _aboutPhoneOverride;
  String? _aboutImageOverride;
  String? _resumeUrlOverride;
  String? _contactRecipientEmailOverride;
  String? _githubUrlOverride;
  String? _linkedinUrlOverride;
  List<Map<String, String>>? _skillsOverride;
  List<Map<String, String>>? _educationOverride;
  List<Map<String, String>>? _projectsOverride;
  List<Map<String, String>>? _experienceOverride;
  final ImagePicker _picker = ImagePicker();
  File? _appBarImageFile;
  Uint8List? _appBarWebImage;
  File? _homeImageFile;
  Uint8List? _homeWebImage;

  String _pickFirstNonEmptyString(List<dynamic> values, String fallback) {
    for (final value in values) {
      final candidate = value?.toString().trim();
      if (candidate != null &&
          candidate.isNotEmpty &&
          candidate.toLowerCase() != 'null') {
        return candidate;
      }
    }
    return fallback;
  }

  List<Map<String, String>> _copyStringMapList(
    List<Map<String, String>> values,
  ) {
    return values
        .map((item) => Map<String, String>.from(item))
        .toList(growable: false);
  }

  List<Map<String, dynamic>> _copyDynamicMapList(
    List<Map<String, String>> values,
  ) {
    return values
        .map((item) => Map<String, dynamic>.from(item))
        .toList(growable: false);
  }

  bool _stringMapListsEqual(
    List<Map<String, String>>? current,
    List<Map<String, String>> next,
  ) {
    if (current == null) {
      return false;
    }
    if (current.length != next.length) {
      return false;
    }

    for (var index = 0; index < current.length; index++) {
      final left = current[index];
      final right = next[index];
      if (left.length != right.length) {
        return false;
      }
      for (final entry in left.entries) {
        if (right[entry.key] != entry.value) {
          return false;
        }
      }
    }

    return true;
  }

  Map<String, dynamic>? _getFirstCvMap() {
    if (widget.cvData?.isNotEmpty != true) {
      return null;
    }

    return widget.cvData!.first;
  }

  Map<String, dynamic>? _getCommonMap() {
    final common = _getFirstCvMap()?['common'];
    if (common is Map<String, dynamic>) {
      return common;
    }
    if (common is Map) {
      return common.map((key, value) => MapEntry(key.toString(), value));
    }
    return null;
  }

  Map<String, dynamic>? _getAboutContactMap() {
    final aboutSection = _getFirstCvMap()?['about_section'];
    final contact = aboutSection is Map ? aboutSection['contact'] : null;
    if (contact is Map<String, dynamic>) {
      return contact;
    }
    if (contact is Map) {
      return contact.map((key, value) => MapEntry(key.toString(), value));
    }
    return null;
  }

  String? _getCommonImageSource(String fieldName) {
    final common = _getCommonMap();
    final first = _getFirstCvMap();
    final candidates = [
      common?[fieldName],
      common?[fieldName == 'profile_image1'
          ? 'profileImage1'
          : 'profileImage2'],
      first?[fieldName],
      first?[fieldName == 'profile_image1' ? 'profileImage1' : 'profileImage2'],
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

  String? _getAboutImageSource() {
    final aboutSection = _getFirstCvMap()?['about_section'];
    final candidates = [
      aboutSection is Map ? aboutSection['side_image1'] : null,
      _getCommonImageSource('profile_image1'),
      _getCommonImageSource('profile_image2'),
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

  bool _isValidExternalUrl(String? value) {
    if (value == null) return false;
    final url = value.trim();
    return url.startsWith('http://') || url.startsWith('https://');
  }

  String? _extractSocialUrl({
    required List<String> platformKeywords,
    required List<String> urlKeywords,
  }) {
    final socialLinks = _getCommonMap()?['social_links'];
    if (socialLinks is! List) {
      return null;
    }

    for (final link in socialLinks) {
      if (link is! Map) continue;

      final platform = link['platform']?.toString().toLowerCase() ?? '';
      final url = link['url']?.toString().trim() ?? '';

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

  String? _extractResumeUrl() {
    final common = _getCommonMap();
    final first = _getFirstCvMap();
    final homeResume = (first?['home_section'] is Map)
        ? ((first?['home_section'] as Map)['resume'] is Map
              ? ((first?['home_section'] as Map)['resume'])['url']
              : null)
        : null;

    final value = _pickFirstNonEmptyString([
      common?['resume_url'],
      common?['resumeUrl'],
      first?['resume_url'],
      first?['resumeUrl'],
      homeResume,
      first?['about_section'] is Map
          ? (first?['about_section'] as Map)['resume_url']
          : null,
    ], '');

    return _isValidExternalUrl(value) ? value : null;
  }

  String _getContactRecipientEmail() {
    return _pickFirstNonEmptyString([
      _contactRecipientEmailOverride,
      _getCommonMap()?['contact_form_email'],
      _getCommonMap()?['contactFormEmail'],
      _getAboutContactMap()?['contact_form_email'],
      _getAboutContactMap()?['contactFormEmail'],
      _aboutEmailOverride,
      _getCommonMap()?['email'],
      _getAboutContactMap()?['email'],
      _getFirstCvMap()?['email'],
    ], '');
  }

  Future<void> _showUrlEditDialog({
    required String title,
    required String label,
    required String? initialValue,
    required ValueChanged<String?> onChanged,
    String hintText = 'https://example.com',
  }) async {
    final updatedUrl = await showPortfolioUrlInputDialog(
      context,
      title: title,
      label: label,
      initialValue: initialValue,
      hintText: hintText,
    );

    if (updatedUrl == null) {
      return;
    }

    setState(() {
      onChanged(updatedUrl);
    });
  }

  ImageProvider<Object> _imageProvider({
    required Uint8List? webBytes,
    required File? file,
    String? source,
    required String fallbackAsset,
  }) {
    if (kIsWeb && webBytes != null) {
      return MemoryImage(webBytes);
    }
    if (!kIsWeb && file != null) {
      return FileImage(file);
    }
    return PortfolioMediaUtils.imageProviderFromSource(
      source: source,
      fallbackAsset: fallbackAsset,
    );
  }

  Future<void> _pickAppBarImageFromGallery() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (kIsWeb) {
      _appBarWebImage = bytes;
    } else {
      _appBarImageFile = File(image.path);
    }
    _appBarImageOverride = PortfolioMediaUtils.bytesToDataUrl(
      bytes,
      mimeType: PortfolioMediaUtils.detectMimeType(
        image.name,
        fallback: 'image/jpeg',
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _takeAppBarPhotoWithCamera() async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (kIsWeb) {
      _appBarWebImage = bytes;
    } else {
      _appBarImageFile = File(image.path);
    }
    _appBarImageOverride = PortfolioMediaUtils.bytesToDataUrl(
      bytes,
      mimeType: PortfolioMediaUtils.detectMimeType(
        image.name,
        fallback: 'image/jpeg',
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  Future<Uint8List?> _cropCurrentAppBarImage() async {
    final bytes = kIsWeb
        ? _appBarWebImage
        : (_appBarImageFile != null
              ? await _appBarImageFile!.readAsBytes()
              : null);
    if (bytes == null) return null;

    final result = await Navigator.of(context).push<Uint8List?>(
      MaterialPageRoute(builder: (_) => CropperScreen(imageBytes: bytes)),
    );

    if (result == null) return null;

    if (kIsWeb) {
      _appBarWebImage = result;
    } else {
      final appDir = await getApplicationDocumentsDirectory();
      final savePath =
          '${appDir.path}/portfolio_appbar_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final file = File(savePath);
      await file.writeAsBytes(result);
      _appBarImageFile = file;
    }
    _appBarImageOverride = PortfolioMediaUtils.bytesToDataUrl(
      result,
      mimeType: 'image/jpeg',
    );
    if (mounted) {
      setState(() {});
    }
    return result;
  }

  Future<void> _removeAppBarImage() async {
    _appBarWebImage = null;
    _appBarImageFile = null;
    _appBarImageOverride = '';
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _handleAppBarImageEdit() async {
    final hasImage = kIsWeb
        ? _appBarWebImage != null
        : _appBarImageFile != null;
    if (hasImage) {
      await showImageActionsDialog(
        context,
        pickFromGallery: _pickAppBarImageFromGallery,
        takePhoto: _takeAppBarPhotoWithCamera,
        cropImage: _cropCurrentAppBarImage,
        removeImage: _removeAppBarImage,
      );
      return;
    }

    await showImageSourceDialog(
      context,
      pickFromGallery: _pickAppBarImageFromGallery,
      takePhoto: _takeAppBarPhotoWithCamera,
    );
  }

  Future<void> _pickHomeImageFromGallery() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (kIsWeb) {
      _homeWebImage = bytes;
    } else {
      _homeImageFile = File(image.path);
    }
    _homeImageOverride = PortfolioMediaUtils.bytesToDataUrl(
      bytes,
      mimeType: PortfolioMediaUtils.detectMimeType(
        image.name,
        fallback: 'image/jpeg',
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _takeHomePhotoWithCamera() async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (kIsWeb) {
      _homeWebImage = bytes;
    } else {
      _homeImageFile = File(image.path);
    }
    _homeImageOverride = PortfolioMediaUtils.bytesToDataUrl(
      bytes,
      mimeType: PortfolioMediaUtils.detectMimeType(
        image.name,
        fallback: 'image/jpeg',
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  Future<Uint8List?> _cropCurrentHomeImage() async {
    final bytes = kIsWeb
        ? _homeWebImage
        : (_homeImageFile != null ? await _homeImageFile!.readAsBytes() : null);
    if (bytes == null) return null;

    final result = await Navigator.of(context).push<Uint8List?>(
      MaterialPageRoute(builder: (_) => CropperScreen(imageBytes: bytes)),
    );

    if (result == null) return null;

    if (kIsWeb) {
      _homeWebImage = result;
    } else {
      final appDir = await getApplicationDocumentsDirectory();
      final savePath =
          '${appDir.path}/portfolio_home_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final file = File(savePath);
      await file.writeAsBytes(result);
      _homeImageFile = file;
    }
    _homeImageOverride = PortfolioMediaUtils.bytesToDataUrl(
      result,
      mimeType: 'image/jpeg',
    );
    if (mounted) {
      setState(() {});
    }
    return result;
  }

  Future<void> _removeHomeImage() async {
    _homeWebImage = null;
    _homeImageFile = null;
    _homeImageOverride = '';
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _handleHomeImageEdit() async {
    final hasImage = kIsWeb ? _homeWebImage != null : _homeImageFile != null;
    if (hasImage) {
      await showImageActionsDialog(
        context,
        pickFromGallery: _pickHomeImageFromGallery,
        takePhoto: _takeHomePhotoWithCamera,
        cropImage: _cropCurrentHomeImage,
        removeImage: _removeHomeImage,
      );
      return;
    }

    await showImageSourceDialog(
      context,
      pickFromGallery: _pickHomeImageFromGallery,
      takePhoto: _takeHomePhotoWithCamera,
    );
  }

  void _showGreetingEditDialog(String greeting) {
    showCustomEditDialog(
      context,
      title: 'Edit Greeting',
      hintText: 'Enter greeting',
      initialText: greeting,
      onChanged: (value) {
        setState(() {
          _greetingOverride = value;
        });
      },
    );
  }

  void _showNameEditDialog(String name) {
    showCustomEditDialog(
      context,
      title: 'Edit Name',
      hintText: 'Enter name',
      initialText: name,
      onChanged: (value) {
        setState(() {
          _nameOverride = value;
        });
      },
    );
  }

  void _showAppBarNameEditDialog(String currentName) {
    final controller = TextEditingController(text: currentName);
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: AlertDialog(
            backgroundColor: Colors.white,
            title: const Text(
              'Change Name',
              style: TextStyle(
                color: Color(0xffFF6500),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            content: Form(
              key: formKey,
              child: TextFormField(
                controller: controller,
                autofocus: true,
                maxLines: 1,
                maxLength: 50,
                decoration: const InputDecoration(
                  hintText: 'Enter app bar name',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.all(12),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Name cannot be empty';
                  }
                  final v = value.trim();
                  if (v.length < 2) {
                    return 'Name too short (min 2 chars)';
                  }
                  if (v.length > 50) {
                    return 'Name too long (max 50 chars)';
                  }
                  if (!RegExp(r"^[A-Za-z .'-]+$").hasMatch(v)) {
                    return 'Invalid characters in name';
                  }
                  return null;
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffFF6500),
                ),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    setState(() {
                      _appBarNameOverride = controller.text.trim();
                    });
                    context.pop();
                  }
                },
                child: const Text(
                  'Save',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProfessionEditDialog(String profession) {
    showCustomEditDialog(
      context,
      title: 'Edit Profession',
      hintText: 'Enter profession',
      initialText: profession,
      onChanged: (value) {
        setState(() {
          _professionOverride = value;
        });
      },
    );
  }

  Future<void> _handleGeneratePublicUrl() async {
    if (widget.cvData == null || _isPublishingPublicUrl) {
      return;
    }

    setState(() {
      _isPublishingPublicUrl = true;
    });

    try {
      final snapshot = PortfolioShareSnapshot.buildPortfolioScreenSnapshot(
        baseCvData: widget.cvData!,
        greetingOverride: _greetingOverride,
        nameOverride: _nameOverride,
        appBarNameOverride: _appBarNameOverride,
        professionOverride: _professionOverride,
        profileImage1Override: _appBarImageOverride,
        profileImage2Override: _homeImageOverride,
        resumeUrlOverride: _resumeUrlOverride,
        githubUrlOverride: _githubUrlOverride,
        linkedinUrlOverride: _linkedinUrlOverride,
        aboutNameOverride: _aboutNameOverride,
        aboutProfessionOverride: _aboutProfessionOverride,
        aboutDescriptionOverride: _aboutDescriptionOverride,
        aboutEmailOverride: _aboutEmailOverride,
        aboutLocationOverride: _aboutLocationOverride,
        aboutPhoneOverride: _aboutPhoneOverride,
        aboutImageOverride: _aboutImageOverride,
        contactRecipientEmailOverride: _contactRecipientEmailOverride,
        skillsOverride: _skillsOverride,
        educationOverride: _educationOverride,
        projectsOverride: _projectsOverride,
        experienceOverride: _experienceOverride,
      );
      final response = await SupabaseService().savePublicPortfolio(
        existingSlug: _publicPortfolioSlug,
        templateKey: PortfolioTemplateKeys.portfolioScreen,
        portfolioData: snapshot,
        title: _nameOverride?.trim().isNotEmpty == true
            ? _nameOverride!.trim()
            : 'Classic Portfolio',
      );
      final slug = (response['slug'] ?? '').toString();
      final url = SupabaseService().buildPublicPortfolioUrl(slug);

      if (!mounted) {
        return;
      }

      setState(() {
        _publicPortfolioSlug = slug;
      });

      await showPublicPortfolioLinkDialog(
        context,
        title: 'Portfolio URL Ready',
        url: url,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString()), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPublishingPublicUrl = false;
        });
      }
    }
  }

  Future<bool> _confirmPreviewExit() async {
    if (widget.cvData == null || !_isPreviewActive) {
      return true;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Leave Preview Mode?',
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'If you go back now, your unsaved edits will be discarded. Do you want to continue?',
            style: TextStyle(color: Colors.black87, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'Stay Here',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFF6500),
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(
                'Discard & Leave',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );

    return shouldLeave ?? false;
  }

  Widget _buildInlineEditButton({
    required bool isPreviewMode,
    required VoidCallback onPressed,
    String tooltip = 'Edit',
    double size = 16,
  }) {
    if (isPreviewMode) {
      return const SizedBox.shrink();
    }

    return IconButton(
      onPressed: onPressed,
      icon: Icon(Icons.edit, color: const Color(0xffFF6500), size: size),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 22, height: 22),
      visualDensity: VisualDensity.compact,
      splashRadius: 16,
      tooltip: tooltip,
    );
  }

  Widget _buildEditableTextRow({
    required Widget child,
    required bool isPreviewMode,
    required VoidCallback onPressed,
    required String tooltip,
    double size = 16,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: child),
        if (!isPreviewMode) ...[
          const SizedBox(width: 2),
          _buildInlineEditButton(
            isPreviewMode: isPreviewMode,
            onPressed: onPressed,
            tooltip: tooltip,
            size: size,
          ),
        ],
      ],
    );
  }

  Widget _buildHeroActionButton({
    required String text,
    required VoidCallback onTap,
    IconData icon = Icons.arrow_circle_down_sharp,
    double width = 150,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(37),
      child: Container(
        height: 50,
        width: width,
        decoration: BoxDecoration(
          color: const Color(0xff0066CC),
          borderRadius: BorderRadius.circular(37),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 5),
            Icon(icon, color: Colors.white, size: 25),
          ],
        ),
      ),
    );
  }

  Widget _buildEditableHeroImage({
    required double height,
    required double width,
    required bool isPreviewMode,
    required double radius,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: _imageProvider(
                    webBytes: _homeWebImage,
                    file: _homeImageFile,
                    source:
                        _homeImageOverride ??
                        _getCommonImageSource('profile_image2'),
                    fallbackAsset: "assets/images/doll.png",
                  ),
                  fit: BoxFit.cover,
                ),
                color: const Color(0xff0066CC),
                borderRadius: BorderRadius.circular(radius),
              ),
            ),
          ),
          if (!isPreviewMode)
            Positioned(
              bottom: 12,
              right: 12,
              child: InkWell(
                onTap: _handleHomeImageEdit,
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  width: 42,
                  height: 42,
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
                  child: const Icon(Icons.edit, color: Colors.white, size: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void showCustomEditDialog(
    BuildContext context, {
    String title = 'Edit Text',
    String hintText = 'Enter text',
    required String initialText,
    required Function(String) onChanged,
  }) {
    final controller = TextEditingController(text: initialText);
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: AlertDialog(
            backgroundColor: Colors.white,
            title: Text(
              title,
              style: const TextStyle(
                color: Color(0xffFF6500),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            content: Form(
              key: formKey,
              child: TextFormField(
                controller: controller,
                autofocus: true,
                maxLines: 3,
                maxLength: 120,
                decoration: InputDecoration(
                  hintText: hintText,
                  border: const OutlineInputBorder(),
                  contentPadding: const EdgeInsets.all(12),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Value cannot be empty';
                  }
                  if (value.trim().length < 2) {
                    return 'Too short (min 2 chars)';
                  }
                  if (value.trim().length > 120) {
                    return 'Too long (max 120 chars)';
                  }
                  return null;
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => context.pop(),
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
                  backgroundColor: const Color(0xffFF6500),
                ),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    onChanged(controller.text.trim());
                    context.pop();
                  }
                },
                child: const Text(
                  "Save",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _educationKey = GlobalKey();
  final GlobalKey projectKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  Future<void> _launchURL(String? url) async {
    if (url == null || url.isEmpty) {
      return;
    }

    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final canTogglePreview = widget.cvData != null && !widget.publicView;
    final canPublishUrl = widget.cvData != null && !widget.publicView;
    final isTemplatePreview = !widget.publicView && widget.cvData == null;

    final common = _getCommonMap();
    final first = _getFirstCvMap();

    final extractedName = _pickFirstNonEmptyString([
      common?['name'],
      common?['full_name'],
      first?['name'],
      first?['full_name'],
      first?['fullName'],
    ], 'Zainab Batool');
    final name = _nameOverride ?? extractedName;

    final extractedAppBarName = _pickFirstNonEmptyString([
      common?['appbarname'],
      common?['appBarName'],
      first?['appbarname'],
      first?['appBarName'],
      common?['name'],
      first?['name'],
    ], extractedName);
    final appBarName = _pickFirstNonEmptyString([
      _appBarNameOverride,
    ], extractedAppBarName);
    final compactAppBarName = appBarName.length > 4
        ? '${appBarName.substring(0, 4)}...'
        : appBarName;

    final prefix = _pickFirstNonEmptyString([
      common?['prefix'],
      first?['prefix'],
    ], "I'm ");

    final greeting = _pickFirstNonEmptyString([
      _greetingOverride,
      common?['greeting'],
      first?['greeting'],
    ], 'Hi There,');

    final extractedProfession = _pickFirstNonEmptyString([
      common?['profession'],
      first?['profession'],
    ], 'Flutter Developer');
    final profession = _professionOverride ?? extractedProfession;

    String? githubUrl = _githubUrlOverride != null
        ? (_isValidExternalUrl(_githubUrlOverride)
              ? _githubUrlOverride!.trim()
              : null)
        : _extractSocialUrl(
            platformKeywords: const ['github'],
            urlKeywords: const ['github.com'],
          );
    String? linkedinUrl = _linkedinUrlOverride != null
        ? (_isValidExternalUrl(_linkedinUrlOverride)
              ? _linkedinUrlOverride!.trim()
              : null)
        : _extractSocialUrl(
            platformKeywords: const ['linkedin'],
            urlKeywords: const ['linkedin.com'],
          );
    String? resumeUrl = _resumeUrlOverride != null
        ? (_isValidExternalUrl(_resumeUrlOverride)
              ? _resumeUrlOverride!.trim()
              : null)
        : _extractResumeUrl();

    final isPreviewMode =
        widget.publicView || isTemplatePreview || _isPreviewActive;
    final effectiveAboutImageSource =
        (_aboutImageOverride?.trim().isNotEmpty ?? false)
        ? _aboutImageOverride
        : (widget.publicView
              ? _getAboutImageSource()
              : (_appBarImageOverride?.trim().isNotEmpty ?? false)
              ? _appBarImageOverride
              : (_getCommonImageSource('profile_image1') ??
                    _homeImageOverride ??
                    _getCommonImageSource('profile_image2')));

    // Preview mode میں default URLs (only for in-app/template preview, not public)
    if (isTemplatePreview) {
      githubUrl ??= '';
      linkedinUrl ??= '';
      resumeUrl ??= '';
    }

    final showResumeButton = resumeUrl != null || !isPreviewMode;
    final showGithubIcon = githubUrl != null || !isPreviewMode;
    final showLinkedinIcon = linkedinUrl != null || !isPreviewMode;
    final showSocialIcons = showGithubIcon || showLinkedinIcon;

    // Extract education data in PortfolioScreen
    final educationSection = widget.cvData?.isNotEmpty == true
        ? widget.cvData![0]['education_section'] ?? {}
        : {};

    List<Map<String, dynamic>> educations =
        (educationSection['education_list'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        [
          {
            "level": "BSCS",
            "years": "2022-2026",
            "institution": "Lahore College for Women University",
            "image": "assets/uni.jpeg",
          },
          {
            "level": "ICS",
            "years": "2020-2022",
            "institution": "Govt. Graduate College for Women",
            "image": "assets/college.png",
          },
          {
            "level": "Matric",
            "years": "2018-2020",
            "institution": "Govt. Girls High School, Lahore",
            "image": "assets/school.png",
          },
        ];

    // Check if education has data
    bool hasEducation =
        educations.isNotEmpty &&
        (isTemplatePreview ||
            (widget.cvData?.isNotEmpty == true &&
                educationSection['education_list'] != null));

    final defaultProjects = [
      {
        "name": "Weather App",
        "description":
            "A weather forecasting application built with Flutter and OpenWeatherMap API. Features real-time weather updates, 5-day forecast, location-based weather, and beautiful UI with animations.",
        "technologies": ["Flutter", "REST API", "Provider", "Animations"],
        "preview_url": "",
        "github_url": "",
      },
      {
        "name": "To-Do App",
        "description":
            "A productivity application for managing daily tasks. Features include task categorization, priority levels, reminders, dark mode, and local data persistence.",
        "technologies": [
          "Flutter",
          "SQLite",
          "Provider",
          "Local Notifications",
        ],
        "preview_url": "",
        "github_url": "",
      },
    ];

    bool hasProjects = false;
    List<Map<String, dynamic>> projectsList = [];

    if (widget.cvData?.isNotEmpty == true) {
      final projectsData = widget.cvData![0]['projects_section'] as Map?;
      if (projectsData != null && projectsData['projects'] != null) {
        final rawProjects = projectsData['projects'] as List?;
        if (rawProjects != null && rawProjects.isNotEmpty) {
          projectsList = rawProjects
              .map((project) {
                if (project is Map) {
                  return {
                    'name': (project['name'] ?? '').toString(),
                    'description': (project['description'] ?? '').toString(),
                    'preview_url': (project['preview_url'] ?? '').toString(),
                    'github_url': (project['github_url'] ?? '').toString(),
                    'technologies': project['technologies'] is List
                        ? (project['technologies'] as List)
                              .map((e) => e.toString())
                              .toList()
                        : [],
                  };
                }
                return {
                  'name': '',
                  'description': '',
                  'preview_url': '',
                  'github_url': '',
                  'technologies': [],
                };
              })
              .where((project) {
                final name = project['name'] as String;
                return name.isNotEmpty;
              })
              .toList();

          hasProjects = projectsList.isNotEmpty;
        }
      }
    } else {
      if (isTemplatePreview) {
        hasProjects = true;
        projectsList = defaultProjects;
      }
    }

    // Default experience data for Zainab
    final defaultExperience = [
      {
        "company": "Devsinn Technologies",
        "role": "Flutter Developer",
        "duration": "March 2025 - Present",
        "description":
            "Developed cross-platform mobile apps using Flutter with Provider for state management. Designed clean, responsive UIs in collaboration with the design team. Integrated APIs to display and manage real-time data. Focused on creating fast, user-friendly apps for Android and iOS.",
        "companyLogo": "assets/images/devsinn.png",
        "companyWebsite": "",
      },
    ];

    // Data extraction logic for experience

    bool hasExperience = false;
    List<Map<String, dynamic>> experienceList = [];

    if (widget.cvData?.isNotEmpty == true) {
      final rawExperience = widget.cvData![0]['experience'] as List?;
      if (rawExperience != null && rawExperience.isNotEmpty) {
        experienceList = rawExperience
            .map((exp) {
              if (exp is Map) {
                return {
                  'company': (exp['company'] ?? '').toString(),
                  'role': (exp['role'] ?? '').toString(),
                  'duration': (exp['duration'] ?? '').toString(),
                  'description': (exp['description'] ?? '').toString(),
                  'companyLogo':
                      (exp['companyLogo'] ?? 'assets/images/devsinn.png')
                          .toString(),
                  'companyWebsite': (exp['companyWebsite'] ?? '').toString(),
                };
              }
              return {
                'company': '',
                'role': '',
                'duration': '',
                'description': '',
                'companyLogo': '',
                'companyWebsite': '',
              };
            })
            .where((exp) => exp['company'].toString().isNotEmpty)
            .toList();

        hasExperience = experienceList.isNotEmpty;
      }

      if (!hasExperience) {
        hasExperience = false;
        experienceList = [];
      }
    } else {
      if (isTemplatePreview) {
        // Fixed variable name - should be isPreviewMode not isPreviewmode
        hasExperience = true;
        experienceList = defaultExperience;
      } else {
        hasExperience = false;
        experienceList = [];
      }
    }

    // Skills extraction logic
    bool hasSkills = false;
    List<Map<String, dynamic>> skillsList = [];

    if (widget.cvData?.isNotEmpty == true) {
      final skillsSection = widget.cvData![0]['skills_section'] as Map?;
      if (skillsSection != null && skillsSection['skills'] != null) {
        final rawSkills = skillsSection['skills'] as List?;
        if (rawSkills != null && rawSkills.isNotEmpty) {
          skillsList = rawSkills
              .map((skill) {
                if (skill is Map) {
                  return {
                    'name': (skill['name'] ?? '').toString(),
                    'icon': (skill['icon'] ?? '').toString(),
                    'percentage': (skill['percentage'] ?? 0).toString(),
                  };
                }
                return {'name': '', 'icon': '', 'percentage': '0'};
              })
              .where((skill) => skill['name'].toString().isNotEmpty)
              .toList();

          hasSkills = skillsList.isNotEmpty;
        }
      }
    } else {
      if (isTemplatePreview) {
        hasSkills = true;
        skillsList = [
          {
            "name": "Flutter",
            "icon": "assets/images/flutter.png",
            "percentage": "90",
          },
          {
            "name": "Dart",
            "icon": "assets/images/dart.png",
            "percentage": "85",
          },
          {
            "name": "Firebase",
            "icon": "assets/images/firebase.png",
            "percentage": "80",
          },
        ];
      }
    }

    // Helper function to build navigation items conditionally
    List<Widget> buildNavigationItems() {
      List<Widget> items = [];

      // Always show About
      items.add(
        InkWell(
          onTap: () {
            _scrollToSection(_aboutKey);
          },
          child: Text(
            "About",
            style: TextStyle(
              color: Colors.black,
              fontSize: size.width <= 1035 ? 14 : 17,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      );

      if (hasSkills) {
        items.add(SizedBox(width: size.width <= 888 ? 20 : 40));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(_skillsKey);
            },
            child: Text(
              "Skills",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      if (hasEducation) {
        items.add(SizedBox(width: size.width <= 888 ? 20 : 40));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(_educationKey);
            },
            child: Text(
              "Education",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      if (hasProjects) {
        items.add(SizedBox(width: size.width <= 888 ? 20 : 40));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(projectKey);
            },
            child: Text(
              "Projects",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      if (hasExperience) {
        items.add(SizedBox(width: size.width <= 888 ? 20 : 40));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(_experienceKey);
            },
            child: Text(
              "Experience",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      // Always show Contact
      items.add(SizedBox(width: size.width <= 888 ? 20 : 40));
      items.add(
        InkWell(
          onTap: () {
            _scrollToSection(_contactKey);
          },
          child: Text(
            "Contact",
            style: TextStyle(
              color: Colors.black,
              fontSize: size.width <= 1035 ? 14 : 17,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      );

      return items;
    }

    // Helper function to build drawer items conditionally
    List<Widget> buildDrawerItems() {
      List<Widget> items = [];

      items.add(
        InkWell(
          onTap: () {
            _scrollToSection(_aboutKey);
            context.pop(); // Close drawer
          },
          child: Text(
            "About",
            style: TextStyle(
              color: Colors.black,
              fontSize: size.width <= 1035 ? 14 : 17,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      );

      if (hasSkills) {
        items.add(SizedBox(height: 20));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(_skillsKey);
              context.pop();
            },
            child: Text(
              "Skills",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      if (hasEducation) {
        items.add(SizedBox(height: 20));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(_educationKey);
              context.pop();
            },
            child: Text(
              "Education",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      if (hasProjects) {
        items.add(SizedBox(height: 20));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(projectKey);
              context.pop();
            },
            child: Text(
              "Projects",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      if (hasExperience) {
        items.add(SizedBox(height: 20));
        items.add(
          InkWell(
            onTap: () {
              _scrollToSection(_experienceKey);
              context.pop();
            },
            child: Text(
              "Experience",
              style: TextStyle(
                color: Colors.black,
                fontSize: size.width <= 1035 ? 14 : 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }

      items.add(SizedBox(height: 20));
      items.add(
        InkWell(
          onTap: () {
            _scrollToSection(_contactKey);
            context.pop();
          },
          child: Text(
            "Contact",
            style: TextStyle(
              color: Colors.black,
              fontSize: size.width <= 1035 ? 14 : 17,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      );

      return items;
    }

    return WillPopScope(
      onWillPop: _confirmPreviewExit,
      child: Scaffold(
        backgroundColor: const Color(0xffF4F8FF),
        // Scaffold ke context se hi drawer open karenge, no GlobalKey needed
        endDrawer: size.width < 926
            ? Drawer(
                child: ListView(
                  padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
                  children: buildDrawerItems(), // About, Skills, etc
                ),
              )
            : null,

        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              final shouldLeave = await _confirmPreviewExit();
              if (!shouldLeave || !context.mounted) {
                return;
              }
              context.pop();
            },
          ),
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          toolbarHeight: size.width < 926 ? 64 : 60,
          actions: [
            if (canPublishUrl)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: size.width < 926
                    ? IconButton(
                        onPressed: _handleGeneratePublicUrl,
                        tooltip: _isPublishingPublicUrl
                            ? 'Getting URL...'
                            : 'Get URL',
                        icon: const Icon(Icons.link, color: Color(0xff0066CC)),
                      )
                    : TextButton(
                        onPressed: _handleGeneratePublicUrl,
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xff0066CC),
                          side: const BorderSide(color: Color(0xff0066CC)),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          _isPublishingPublicUrl ? 'Getting URL...' : 'Get URL',
                        ),
                      ),
              ),
            if (canTogglePreview)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _isPreviewActive = !_isPreviewActive;
                    });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xffFF6500),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width < 926 ? 10 : 12,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    _isPreviewActive ? 'Edit Mode' : 'Preview',
                    style: TextStyle(fontSize: size.width < 926 ? 12 : 14),
                  ),
                ),
              ),
            if (size.width < 926)
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu, color: Colors.black),
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                ),
              ),
          ],
          title: LayoutBuilder(
            builder: (context, constraints) {
              double width = constraints.maxWidth;
              final avatarSize = width < 270 ? 32.0 : 56.0;

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: width > 600 ? 20 : 8),
                child: Row(
                  children: [
                    // Logo
                    if (size.width > 122)
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: avatarSize,
                            width: avatarSize,
                            decoration: BoxDecoration(
                              color: const Color(0xff0066CC),
                              image: DecorationImage(
                                image: _imageProvider(
                                  webBytes: _appBarWebImage,
                                  file: _appBarImageFile,
                                  source:
                                      _appBarImageOverride ??
                                      _getCommonImageSource('profile_image1'),
                                  fallbackAsset: "assets/images/doll.png",
                                ),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(
                                avatarSize / 2,
                              ),
                            ),
                          ),
                          if (!isPreviewMode)
                            Positioned(
                              right: -7,
                              bottom: -7,
                              child: InkWell(
                                onTap: _handleAppBarImageEdit,
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    color: Color(0xffFF6500),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 13,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),

                    const SizedBox(width: 10),

                    // Name (Expanded so it shrinks properly)
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: Text(
                              width < 926 ? compactAppBarName : appBarName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width < 450
                                    ? 16
                                    : width < 900
                                    ? 19
                                    : 22,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                          if (!isPreviewMode) ...[
                            const SizedBox(width: 2),
                            _buildInlineEditButton(
                              isPreviewMode: isPreviewMode,
                              onPressed: () =>
                                  _showAppBarNameEditDialog(appBarName),
                              tooltip: 'Edit Name',
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Desktop Navigation
                    if (width >= 926)
                      Wrap(spacing: 20, children: buildNavigationItems()),
                  ],
                ),
              );
            },
          ),
        ),

        //   appBar: AppBar(
        //     automaticallyImplyLeading: false, // default drawer icon disable
        //     backgroundColor: Colors.white,
        //     title: Padding(
        //       padding:  EdgeInsets.symmetric(horizontal:size.width>410? 60:10),
        //       child:
        //       //  Row(
        //       //   children: [
        //       //     Container(
        //       //       key: _PortfolioKey,
        //       //       height: 40,
        //       //       width: 40,
        //       //       decoration: BoxDecoration(
        //       //         color: const Color(0xff0066CC),
        //       //         image: const DecorationImage(
        //       //           image: AssetImage("assets/images/doll.png"),
        //       //         ),
        //       //         borderRadius: BorderRadius.circular(20),
        //       //       ),
        //       //     ),
        //       //     const SizedBox(width: 15),
        //       //     Text(
        //       //       name,
        //       //       style: TextStyle(
        //       //         color: Colors.black,
        //       //         fontSize: size.width <= 963 ? size.width<458?13:18 : 22,
        //       //         fontWeight: FontWeight.bold,
        //       //         letterSpacing: 1,
        //       //       ),
        //       //     ),
        //       //    if(size.width=410)
        //       //     Spacer(),

        //       //     SizedBox(width: size.width <= 888 ? 20 : 40),

        //       //     // Desktop: show navigation items
        //       //     if (size.width >= 926) ...buildNavigationItems(),

        //       //   ],
        //       // ),

        //   Row(
        //   children: [
        //     Container(
        //       key: _PortfolioKey,
        //       height:size.width<270? 20:40,
        //       width: size.width<270? 20:40,
        //       decoration: BoxDecoration(
        //         color: const Color(0xff0066CC),
        //         image: const DecorationImage(
        //           image: AssetImage("assets/images/doll.png"),
        //         ),
        //         borderRadius: BorderRadius.circular(20),
        //       ),
        //     ),
        //     const SizedBox(width: 15),
        //     Text(
        //       name,
        //       style: TextStyle(
        //         color: Colors.black,
        //         fontSize: size.width <= 963
        //             ? (size.width < 458 ? 12 : 18)
        //             : 22,
        //         fontWeight: FontWeight.bold,
        //         letterSpacing: 1,
        //       ),
        //     ),

        //     // Spacer will appear only if width > 410
        //      size.width > 310 ? Spacer() : Container(),

        //     SizedBox(width: size.width <= 888 ? 20 : 40),

        //     // Desktop: show navigation items
        //     if (size.width >= 926) ...buildNavigationItems(),
        //   ],
        // ),

        //     ),
        //   ),

        // appBar: AppBar(
        //     automaticallyImplyLeading: false,
        //   backgroundColor: Colors.white,
        //   title: Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 60),
        //     child: Row(
        //       children: [
        //         Container(
        //           key: _PortfolioKey,
        //           height: 40,
        //           width: 40,
        //           decoration: BoxDecoration(
        //             color: Color(0xff0066CC),
        //             image: DecorationImage(image: AssetImage("assets/images/doll.png")),
        //             borderRadius: BorderRadius.circular(20),
        //           ),
        //         ),
        //         SizedBox(width: 15),
        //         Text(
        //           name,
        //           style: TextStyle(
        //             color: Colors.black,
        //             fontSize:size.width<=963?18: 22,
        //             fontWeight: FontWeight.bold,
        //             letterSpacing: 1,
        //           ),
        //         ),
        //         Spacer(),

        //         SizedBox(width: size.width <= 888 ? 20 : 40),

        //         if (size.width <= 870) ...[
        //           // Mobile view - show hamburger menu
        //           IconButton(
        //             icon: Icon(Icons.menu, color: Colors.black),
        //             onPressed: () {
        //               Scaffold.of(context).openEndDrawer();
        //             },
        //           ),
        //         ] else ...[
        //           // Desktop view - show navigation items conditionally
        //           ...buildNavigationItems(),
        //         ],
        //       ],
        //     ),
        //   ),
        // ),

        // endDrawer: size.width < 926
        //     ? Drawer(
        //         child: ListView(
        //           padding: EdgeInsets.only(top: 50, left: 20, right: 20),
        //           children: buildDrawerItems(),
        //         ),
        //       )
        //     : null,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // ... (Rest of your body content remains the same)
              Container(
                width: double.infinity,
                color: const Color(0xffF4F8FF),
                child: Column(
                  children: [
                    size.width <= 895
                        ? Padding(
                            padding: const EdgeInsets.only(
                              top: 30,
                              left: 60,
                              right: 60,
                            ),
                            child: Wrap(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildEditableTextRow(
                                      isPreviewMode: isPreviewMode,
                                      onPressed: () =>
                                          _showGreetingEditDialog(greeting),
                                      tooltip: 'Edit Greeting',
                                      child: CustomTextAlart(
                                        greeting,
                                        style: TextStyle(
                                          color: Color(0xff002057),
                                          fontSize: size.width <= 489 ? 25 : 40,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    _buildEditableTextRow(
                                      isPreviewMode: isPreviewMode,
                                      onPressed: () =>
                                          _showNameEditDialog(name),
                                      tooltip: 'Edit Name',
                                      child: CustomTextAlart(
                                        "$name ",
                                        style: TextStyle(
                                          color: Color(0xff002057),
                                          fontSize: size.width <= 522 ? 27 : 40,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    // if (size.width < 344)
                                    //   Column(
                                    //     children: [
                                    //     CustomTextAlart(
                                    //         "$prefix $name ",
                                    //         style: TextStyle(
                                    //           color: Color(0xff002057),
                                    //           fontSize: size.width <= 522 ? 27 : 40,
                                    //           fontWeight: FontWeight.bold,
                                    //         ),
                                    //       ),
                                    //     ],
                                    //   ),
                                    if (size.width > 530)
                                      _buildEditableTextRow(
                                        isPreviewMode: isPreviewMode,
                                        onPressed: () =>
                                            _showProfessionEditDialog(
                                              profession,
                                            ),
                                        tooltip: 'Edit Profession',
                                        child: Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          children: [
                                            CustomTextAlart(
                                              "I,m into ",
                                              style: TextStyle(
                                                fontSize: 23,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Container(
                                              color: const Color(0xff0066CC),
                                              padding: const EdgeInsets.all(8),
                                              child: GestureDetector(
                                                behavior:
                                                    HitTestBehavior.opaque,
                                                onTap: () {
                                                  if (isPreviewMode) return;
                                                  _showProfessionEditDialog(
                                                    profession,
                                                  );
                                                },
                                                child: IgnorePointer(
                                                  child: AnimatedTextKit(
                                                    key: ValueKey<String>(
                                                      profession,
                                                    ),
                                                    repeatForever: true,
                                                    animatedTexts: [
                                                      TyperAnimatedText(
                                                        profession,
                                                        textStyle:
                                                            const TextStyle(
                                                              fontSize: 32,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                        speed: const Duration(
                                                          milliseconds: 400,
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

                                    if (size.width < 530)
                                      _buildEditableTextRow(
                                        isPreviewMode: isPreviewMode,
                                        onPressed: () =>
                                            _showProfessionEditDialog(
                                              profession,
                                            ),
                                        tooltip: 'Edit Profession',
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CustomTextAlart(
                                              "I,m into ",
                                              style: TextStyle(
                                                fontSize: 23,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              color: const Color(0xff0066CC),
                                              padding: const EdgeInsets.all(8),
                                              child: GestureDetector(
                                                behavior:
                                                    HitTestBehavior.opaque,
                                                onTap: () {
                                                  if (isPreviewMode) return;
                                                  _showProfessionEditDialog(
                                                    profession,
                                                  );
                                                },
                                                child: IgnorePointer(
                                                  child: AnimatedTextKit(
                                                    key: ValueKey<String>(
                                                      profession,
                                                    ),
                                                    repeatForever: true,
                                                    animatedTexts: [
                                                      TyperAnimatedText(
                                                        profession,
                                                        textStyle:
                                                            const TextStyle(
                                                              fontSize: 32,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                        speed: const Duration(
                                                          milliseconds: 400,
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

                                    SizedBox(height: 10),

                                    if (size.width > 250)
                                      Wrap(
                                        spacing: 12,
                                        runSpacing: 12,
                                        children: [
                                          _buildHeroActionButton(
                                            text: 'About Me',
                                            onTap: () {
                                              _scrollToSection(_aboutKey);
                                            },
                                          ),
                                          if (showResumeButton)
                                            _buildHeroActionButton(
                                              text: 'Resume',
                                              width: 145,
                                              icon: Icons.download_rounded,
                                              onTap: () {
                                                if (!isPreviewMode) {
                                                  _showUrlEditDialog(
                                                    title: 'Resume URL',
                                                    label: 'Resume URL',
                                                    initialValue: resumeUrl,
                                                    hintText:
                                                        'https://example.com/resume.pdf',
                                                    onChanged: (value) {
                                                      _resumeUrlOverride =
                                                          value;
                                                    },
                                                  );
                                                  return;
                                                }
                                                _launchURL(resumeUrl);
                                              },
                                            ),
                                        ],
                                      ),

                                    if (showSocialIcons) ...[
                                      SizedBox(height: 30),
                                      if (size.width > 250)
                                        Row(
                                          children: [
                                            if (showGithubIcon)
                                              InkWell(
                                                onTap: () {
                                                  if (!isPreviewMode) {
                                                    _showUrlEditDialog(
                                                      title: 'GitHub URL',
                                                      label: 'GitHub URL',
                                                      initialValue: githubUrl,
                                                      onChanged: (value) {
                                                        _githubUrlOverride =
                                                            value;
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  _launchURL(githubUrl);
                                                },
                                                child: CircleAvatar(
                                                  radius: 22,
                                                  backgroundColor: Color(
                                                    0xff0066CC,
                                                  ),
                                                  child: Image.asset(
                                                    'assets/images/github.png',
                                                  ),
                                                ),
                                              ),

                                            if (showGithubIcon)
                                              SizedBox(width: 15),

                                            if (showLinkedinIcon)
                                              InkWell(
                                                onTap: () {
                                                  if (!isPreviewMode) {
                                                    _showUrlEditDialog(
                                                      title: 'LinkedIn URL',
                                                      label: 'LinkedIn URL',
                                                      initialValue: linkedinUrl,
                                                      onChanged: (value) {
                                                        _linkedinUrlOverride =
                                                            value;
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  _launchURL(linkedinUrl);
                                                },
                                                child: CircleAvatar(
                                                  radius: 20,
                                                  backgroundColor: Color(
                                                    0xff2187DF,
                                                  ),
                                                  child: Container(
                                                    height: 20,
                                                    width: 20,
                                                    color: Colors.white,
                                                    child: Center(
                                                      child: Text(
                                                        "in",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xff2187DF,
                                                          ),
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),

                                      if (size.width < 250)
                                        Wrap(
                                          children: [
                                            if (showGithubIcon)
                                              InkWell(
                                                onTap: () {
                                                  if (!isPreviewMode) {
                                                    _showUrlEditDialog(
                                                      title: 'GitHub URL',
                                                      label: 'GitHub URL',
                                                      initialValue: githubUrl,
                                                      onChanged: (value) {
                                                        _githubUrlOverride =
                                                            value;
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  _launchURL(githubUrl);
                                                },
                                                child: CircleAvatar(
                                                  radius: 22,
                                                  backgroundColor: Color(
                                                    0xff0066CC,
                                                  ),
                                                  child: Image.asset(
                                                    'assets/images/github.png',
                                                  ),
                                                ),
                                              ),

                                            if (showGithubIcon)
                                              SizedBox(width: 15),

                                            if (showLinkedinIcon)
                                              InkWell(
                                                onTap: () {
                                                  if (!isPreviewMode) {
                                                    _showUrlEditDialog(
                                                      title: 'LinkedIn URL',
                                                      label: 'LinkedIn URL',
                                                      initialValue: linkedinUrl,
                                                      onChanged: (value) {
                                                        _linkedinUrlOverride =
                                                            value;
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  _launchURL(linkedinUrl);
                                                },
                                                child: CircleAvatar(
                                                  radius: 20,
                                                  backgroundColor: Color(
                                                    0xff2187DF,
                                                  ),
                                                  child: Container(
                                                    height: 20,
                                                    width: 20,
                                                    color: Colors.white,
                                                    child: Center(
                                                      child: Text(
                                                        "in",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xff2187DF,
                                                          ),
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                    ],
                                  ],
                                ),
                                SizedBox(width: 40, height: 20),
                                Column(
                                  children: [
                                    _buildEditableHeroImage(
                                      height: 380,
                                      width: 380,
                                      isPreviewMode: isPreviewMode,
                                      radius: 190,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        :
                          // Row(
                          //   crossAxisAlignment: CrossAxisAlignment.center,
                          //   children: [
                          //     /// LEFT SIDE (TEXT)
                          //     Expanded(
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           CustomTextAlart(
                          //             "Hi There,",
                          //             style: TextStyle(
                          //               color: Color(0xff002057),
                          //               fontSize: size.width < 1019 ? 40 : 50,
                          //               fontWeight: FontWeight.bold,
                          //             ),
                          //           ),
                          //           /// 🔥 LONG PREFIX + NAME (SAFE)
                          //           Wrap(
                          //             children: [
                          //               CustomTextAlart(
                          //                 "$prefix $name",
                          //                 style: TextStyle(
                          //                   color: Color(0xff002057),
                          //                   fontSize: size.width < 1019 ? 40 : 50,
                          //                   fontWeight: FontWeight.bold,
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //           const SizedBox(height: 12),
                          //           /// I'M INTO + ANIMATION (SAFE)
                          //           Wrap(
                          //             crossAxisAlignment: WrapCrossAlignment.center,
                          //             children: [
                          //               Text(
                          //                 "I'm into ",
                          //                 style: TextStyle(
                          //                   fontSize: 23,
                          //                   fontWeight: FontWeight.w600,
                          //                 ),
                          //               ),
                          //               Container(
                          //                 padding: const EdgeInsets.all(6),
                          //                 color: Color(0xff0066CC),
                          //                 child: AnimatedTextKit(
                          //                   repeatForever: true,
                          //                   animatedTexts: [
                          //                     TyperAnimatedText(
                          //                       profession,
                          //                       textStyle: const TextStyle(
                          //                         fontSize: 32,
                          //                         fontWeight: FontWeight.bold,
                          //                         color: Colors.white,
                          //                       ),
                          //                       speed: const Duration(milliseconds: 200),
                          //                     ),
                          //                   ],
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //     const SizedBox(width: 40),
                          //     /// RIGHT SIDE (AVATAR FIXED)
                          //     Container(
                          //       height: size.width < 1116 ? 300 : 380,
                          //       width: size.width < 1116 ? 300 : 380,
                          //       decoration: BoxDecoration(
                          //         image: DecorationImage(
                          //           image: AssetImage("assets/images/doll.png"),
                          //           fit: BoxFit.cover,
                          //         ),
                          //         color: Color(0xff0066CC),
                          //         borderRadius: BorderRadius.circular(190),
                          //       ),
                          //     ),
                          //   ],
                          // )
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 80,
                              left: 60,
                              right: 60,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildEditableTextRow(
                                        isPreviewMode: isPreviewMode,
                                        onPressed: () =>
                                            _showGreetingEditDialog(greeting),
                                        tooltip: 'Edit Greeting',
                                        child: CustomTextAlart(
                                          greeting,
                                          style: TextStyle(
                                            color: Color(0xff002057),
                                            fontSize: size.width < 1019
                                                ? 40
                                                : 50,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      _buildEditableTextRow(
                                        isPreviewMode: isPreviewMode,
                                        onPressed: () =>
                                            _showNameEditDialog(name),
                                        tooltip: 'Edit Name',
                                        child: CustomTextAlart(
                                          "$prefix $name ",
                                          style: TextStyle(
                                            color: Color(0xff002057),
                                            fontSize: size.width < 1019
                                                ? 40
                                                : 50,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      _buildEditableTextRow(
                                        isPreviewMode: isPreviewMode,
                                        onPressed: () =>
                                            _showProfessionEditDialog(
                                              profession,
                                            ),
                                        tooltip: 'Edit Profession',
                                        child: Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          children: [
                                            CustomTextAlart(
                                              "I,m into ",
                                              style: TextStyle(
                                                fontSize: 23,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Container(
                                              color: const Color(0xff0066CC),
                                              padding: const EdgeInsets.all(8),
                                              child: GestureDetector(
                                                behavior:
                                                    HitTestBehavior.opaque,
                                                onTap: () {
                                                  if (isPreviewMode) return;
                                                  _showProfessionEditDialog(
                                                    profession,
                                                  );
                                                },
                                                child: IgnorePointer(
                                                  child: AnimatedTextKit(
                                                    key: ValueKey<String>(
                                                      profession,
                                                    ),
                                                    repeatForever: true,
                                                    animatedTexts: [
                                                      TyperAnimatedText(
                                                        profession,
                                                        textStyle:
                                                            const TextStyle(
                                                              fontSize: 32,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                        speed: const Duration(
                                                          milliseconds: 400,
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
                                      SizedBox(height: 10),
                                      Wrap(
                                        spacing: 12,
                                        runSpacing: 12,
                                        children: [
                                          _buildHeroActionButton(
                                            text: 'About Me',
                                            onTap: () {
                                              _scrollToSection(_aboutKey);
                                            },
                                          ),
                                          if (showResumeButton)
                                            _buildHeroActionButton(
                                              text: 'Resume',
                                              width: 145,
                                              icon: Icons.download_rounded,
                                              onTap: () {
                                                if (!isPreviewMode) {
                                                  _showUrlEditDialog(
                                                    title: 'Resume URL',
                                                    label: 'Resume URL',
                                                    initialValue: resumeUrl,
                                                    hintText:
                                                        'https://example.com/resume.pdf',
                                                    onChanged: (value) {
                                                      _resumeUrlOverride =
                                                          value;
                                                    },
                                                  );
                                                  return;
                                                }
                                                _launchURL(resumeUrl);
                                              },
                                            ),
                                        ],
                                      ),

                                      if (showSocialIcons) ...[
                                        SizedBox(height: 30),
                                        Wrap(
                                          children: [
                                            if (showGithubIcon)
                                              InkWell(
                                                onTap: () {
                                                  if (!isPreviewMode) {
                                                    _showUrlEditDialog(
                                                      title: 'GitHub URL',
                                                      label: 'GitHub URL',
                                                      initialValue: githubUrl,
                                                      onChanged: (value) {
                                                        _githubUrlOverride =
                                                            value;
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  _launchURL(githubUrl);
                                                },
                                                child: CircleAvatar(
                                                  radius: 22,
                                                  backgroundColor: Color(
                                                    0xff0066CC,
                                                  ),
                                                  child: Image.asset(
                                                    'assets/images/github.png',
                                                  ),
                                                ),
                                              ),

                                            if (showGithubIcon)
                                              SizedBox(width: 15),

                                            if (showLinkedinIcon)
                                              InkWell(
                                                onTap: () {
                                                  if (!isPreviewMode) {
                                                    _showUrlEditDialog(
                                                      title: 'LinkedIn URL',
                                                      label: 'LinkedIn URL',
                                                      initialValue: linkedinUrl,
                                                      onChanged: (value) {
                                                        _linkedinUrlOverride =
                                                            value;
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  _launchURL(linkedinUrl);
                                                },
                                                child: CircleAvatar(
                                                  radius: 20,
                                                  backgroundColor: Color(
                                                    0xff2187DF,
                                                  ),
                                                  child: Container(
                                                    height: 20,
                                                    width: 20,
                                                    color: Colors.white,
                                                    child: Center(
                                                      child: Text(
                                                        "in",
                                                        style: TextStyle(
                                                          color: Color(
                                                            0xff2187DF,
                                                          ),
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                SizedBox(width: 40),
                                _buildEditableHeroImage(
                                  height: size.width < 1116 ? 300 : 380,
                                  width: size.width < 1116 ? 300 : 380,
                                  isPreviewMode: isPreviewMode,
                                  radius: 190,
                                ),
                              ],
                            ),
                          ),
                  ],
                ),
              ),

              Column(
                children: [
                  const SizedBox(height: 16),
                  AboutScreen(
                    key: _aboutKey,
                    cvData: widget.cvData,
                    profileImageSource: effectiveAboutImageSource,
                    onNameChanged: (value) {
                      setState(() {
                        _aboutNameOverride = value.trim();
                      });
                    },
                    onProfessionChanged: (value) {
                      setState(() {
                        _aboutProfessionOverride = value.trim();
                      });
                    },
                    onAboutChanged: (value) {
                      setState(() {
                        _aboutDescriptionOverride = value.trim();
                      });
                    },
                    onEmailChanged: (value) {
                      setState(() {
                        _aboutEmailOverride = value.trim();
                      });
                    },
                    onLocationChanged: (value) {
                      setState(() {
                        _aboutLocationOverride = value.trim();
                      });
                    },
                    onPhoneChanged: (value) {
                      setState(() {
                        _aboutPhoneOverride = value.trim();
                      });
                    },
                    onProfileImageChanged: (value) {
                      setState(() {
                        _aboutImageOverride = value;
                      });
                    },
                    forcePreviewMode: isPreviewMode,
                  ),

                  if (hasSkills)
                    PortfolioEditableSkillScreen(
                      key: _skillsKey,
                      cvData: widget.cvData,
                      skillsData: _skillsOverride,
                      onChanged: (value) {
                        if (_stringMapListsEqual(_skillsOverride, value)) {
                          return;
                        }
                        setState(() {
                          _skillsOverride = _copyStringMapList(value);
                        });
                      },
                      forcePreviewMode: isPreviewMode,
                    ),

                  if (hasEducation)
                    PortfolioEditableEducationScreen(
                      key: _educationKey,
                      educationData: _educationOverride != null
                          ? _copyDynamicMapList(_educationOverride!)
                          : (hasEducation
                                ? educations
                                : <Map<String, dynamic>>[]),
                      onChanged: (value) {
                        if (_stringMapListsEqual(_educationOverride, value)) {
                          return;
                        }
                        setState(() {
                          _educationOverride = _copyStringMapList(value);
                        });
                      },
                      forcePreviewMode: isPreviewMode,
                    ),

                  if (hasProjects)
                    PortfolioEditableProjectScreen(
                      key: projectKey,
                      projectsList: _projectsOverride != null
                          ? _copyDynamicMapList(_projectsOverride!)
                          : (hasProjects
                                ? projectsList
                                : <Map<String, dynamic>>[]),
                      hasProjects: hasProjects,
                      onChanged: (value) {
                        if (_stringMapListsEqual(_projectsOverride, value)) {
                          return;
                        }
                        setState(() {
                          _projectsOverride = _copyStringMapList(value);
                        });
                      },
                      forcePreviewMode: isPreviewMode,
                    ),

                  // WorkScreen(cvData: widget.cvData),
                  if (hasExperience)
                    PortfolioEditableExperienceScreen(
                      key: _experienceKey,
                      cvData: widget.cvData,
                      experienceData: _experienceOverride,
                      onChanged: (value) {
                        if (_stringMapListsEqual(_experienceOverride, value)) {
                          return;
                        }
                        setState(() {
                          _experienceOverride = _copyStringMapList(value);
                        });
                      },
                      forcePreviewMode: isPreviewMode,
                    ),

                  ContactScreen(
                    key: _contactKey,
                    isPreviewMode: isPreviewMode,
                    recipientEmail: _getContactRecipientEmail(),
                    onRecipientEmailChanged: (value) {
                      setState(() {
                        _contactRecipientEmailOverride = value.trim();
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
