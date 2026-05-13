import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/shared/cropper_widget.dart';

class AboutScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final String? profileImageSource;
  final ValueChanged<String>? onNameChanged;
  final ValueChanged<String>? onProfessionChanged;
  final ValueChanged<String>? onAboutChanged;
  final ValueChanged<String>? onEmailChanged;
  final ValueChanged<String>? onLocationChanged;
  final ValueChanged<String>? onPhoneChanged;
  final ValueChanged<String?>? onProfileImageChanged;

  const AboutScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.profileImageSource,
    this.onNameChanged,
    this.onProfessionChanged,
    this.onAboutChanged,
    this.onEmailChanged,
    this.onLocationChanged,
    this.onPhoneChanged,
    this.onProfileImageChanged,
  });

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  File? selectedImage;
  Uint8List? webImage;
  bool _removedSavedProfileImage = false;
  final ImagePicker _picker = ImagePicker();
  bool _didInitialize = false;
  late String _name;
  late String _profession;
  late String _email;
  late String _phone;
  late String _location;
  late String _aboutDescription;

  static const String _defaultName = 'Zainab Batool';
  static const String _defaultProfession = 'Flutter Developer';
  static const String _defaultEmail = 'example@gmail.com';
  static const String _defaultPhone = '30000000';
  static const String _defaultLocation = 'Lahore, Pakistan';
  static const String _defaultAboutDescription =
      'I am an enthusiastic and dedicated Flutter developer, starting my professional journey with a deep passion for mobile app development. As a fresher, I bring strong knowledge of Dart and Flutter, along with a curious mindset and the ability to quickly learn and adapt to new technologies. During my academic journey and personal projects, I have gained hands-on experience in building cross-platform mobile applications, implementing modern UI/UX principles, and ensuring smooth functionality across Android and iOS platforms. What excites me the most about Flutter is the flexibility and creativity it providesâ€”I enjoy experimenting with widgets, animations, and layouts to bring ideas to life. I strongly believe in writing clean, maintainable, and scalable code, while also focusing on performance optimization to deliver a seamless user experience. In addition, I have explored integration with APIs, Firebase, and state management techniques, which has strengthened my practical knowledge. Beyond technical skills, I see myself as a problem-solver who thrives on challenges. I am committed to continuous growth, keeping up with the latest updates in Flutter and other mobile technologies. My career goal is to work on impactful projects, collaborate with talented teams, and contribute to applications that not only solve problems but also enhance peopleâ€™s daily lives. With every project I undertake, I aim to sharpen my skills, embrace new learning opportunities, and establish myself as a creative and reliable Flutter developer in the tech industry.';

  @override
  void didUpdateWidget(covariant AboutScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData) {
      _didInitialize = false;
      _removedSavedProfileImage = false;
      selectedImage = null;
      webImage = null;
    }
  }

  void _initializeTextState({
    required String name,
    required String profession,
    required String email,
    required String phone,
    required String location,
    required String aboutDescription,
  }) {
    if (_didInitialize) return;

    _name = name;
    _profession = profession;
    _email = email;
    _phone = phone;
    _location = location;
    _aboutDescription = aboutDescription;
    _didInitialize = true;
  }

  String? _pickFirstSource(List<dynamic> values) {
    for (final value in values) {
      final normalized = value?.toString().trim();
      if (normalized != null &&
          normalized.isNotEmpty &&
          normalized.toLowerCase() != 'null') {
        return normalized;
      }
    }
    return null;
  }

  String? _getSavedProfileImageSource() {
    if (widget.profileImageSource != null) {
      final directSource = widget.profileImageSource!.trim();
      if (directSource.isNotEmpty) {
        return directSource;
      }
    }

    if (widget.cvData?.isNotEmpty != true) {
      return null;
    }

    final first = widget.cvData!.first;
    final common = first['common'];
    final aboutSection = first['about_section'];

    if (widget.forcePreviewMode) {
      return _pickFirstSource([
        aboutSection is Map ? aboutSection['side_image1'] : null,
        common is Map ? common['profile_image2'] : null,
        common is Map ? common['profileImage2'] : null,
        first['profile_image2'],
        first['profileImage2'],
      ]);
    }

    return _pickFirstSource([
      common is Map ? common['profile_image2'] : null,
      common is Map ? common['profileImage2'] : null,
      first['profile_image2'],
      first['profileImage2'],
    ]);
  }

  Future<void> _notifyProfileImageChanged(
    Uint8List bytes, {
    required String mimeType,
  }) async {
    widget.onProfileImageChanged?.call(
      PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mimeType),
    );
  }

  Widget _wrapAlert(Widget alert) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: alert,
      ),
    );
  }

  InputDecoration _dialogDecoration(String label, String hintText) {
    return InputDecoration(
      floatingLabelBehavior: FloatingLabelBehavior.always,
      label: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const TextSpan(
              text: ' *',
              style: TextStyle(color: Colors.red, fontSize: 14),
            ),
          ],
        ),
      ),
      hintText: hintText,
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
      contentPadding: const EdgeInsets.all(12),
    );
  }

  String? _validateRequired(
    String? value,
    String label, {
    int minLength = 2,
    int maxLength = 120,
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$label cannot be empty';
    }

    final trimmed = value.trim();
    if (trimmed.length < minLength) {
      return '$label must be at least $minLength characters';
    }
    if (trimmed.length > maxLength) {
      return '$label must be less than $maxLength characters';
    }
    return null;
  }

  String? _validateName(String? value) {
    final baseValidation = _validateRequired(
      value,
      'Name',
      minLength: 2,
      maxLength: 50,
    );
    if (baseValidation != null) return baseValidation;

    if (!RegExp(r"^[A-Za-z ]+$").hasMatch(value!.trim())) {
      return 'Name can only contain letters and spaces';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final baseValidation = _validateRequired(
      value,
      'Email',
      minLength: 5,
      maxLength: 80,
    );
    if (baseValidation != null) return baseValidation;

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final baseValidation = _validateRequired(
      value,
      'Phone number',
      minLength: 7,
      maxLength: 20,
    );
    if (baseValidation != null) return baseValidation;

    final normalized = value!.trim().replaceAll(RegExp(r'[\s-]'), '');
    if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(normalized)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  Future<void> _showSingleFieldEditDialog({
    required String title,
    required String label,
    required String initialValue,
    required void Function(String value) onSave,
    required String? Function(String?) validator,
    int maxLength = 80,
    int maxLines = 1,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? hintText,
  }) async {
    final controller = TextEditingController(text: initialValue);
    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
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
              maxLength: maxLength,
              maxLines: maxLines,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,
              decoration: _dialogDecoration(label, hintText ?? 'Enter $label'),
              validator: validator,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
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
                  setState(() {
                    onSave(controller.text.trim());
                  });
                  Navigator.of(context).pop();
                }
              },
              child: const Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNameEditDialog() {
    return _showSingleFieldEditDialog(
      title: 'Edit Name',
      label: 'Full Name',
      initialValue: _name,
      hintText: 'Enter full name',
      maxLength: 50,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z ]")),
      ],
      validator: _validateName,
      onSave: (value) {
        _name = value;
        widget.onNameChanged?.call(value);
      },
    );
  }

  Future<void> _showProfessionEditDialog() {
    return _showSingleFieldEditDialog(
      title: 'Edit Profession',
      label: 'Profession',
      initialValue: _profession,
      hintText: 'Enter profession',
      maxLength: 60,
      validator: (value) =>
          _validateRequired(value, 'Profession', minLength: 2, maxLength: 60),
      onSave: (value) {
        _profession = value;
        widget.onProfessionChanged?.call(value);
      },
    );
  }

  Future<void> _showEmailEditDialog() {
    return _showSingleFieldEditDialog(
      title: 'Edit Email',
      label: 'Email',
      initialValue: _email,
      hintText: 'Enter email',
      maxLength: 80,
      keyboardType: TextInputType.emailAddress,
      validator: _validateEmail,
      onSave: (value) {
        _email = value;
        widget.onEmailChanged?.call(value);
      },
    );
  }

  Future<void> _showLocationEditDialog() {
    return _showSingleFieldEditDialog(
      title: 'Edit Location',
      label: 'Location',
      initialValue: _location,
      hintText: 'Enter location',
      maxLength: 60,
      validator: (value) =>
          _validateRequired(value, 'Location', minLength: 2, maxLength: 60),
      onSave: (value) {
        _location = value;
        widget.onLocationChanged?.call(value);
      },
    );
  }

  Future<void> _showPhoneEditDialog() {
    final controller = TextEditingController(text: _phone);
    final formKey = GlobalKey<FormState>();

    return showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Edit Phone Number',
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: formKey,
            child: IntlPhoneField(
              controller: controller,
              initialCountryCode: 'PK',
              initialValue: controller.text,
              disableLengthCheck: true,
              decoration: _dialogDecoration(
                'Phone Number',
                'Enter phone number',
              ),
              validator: (value) {
                final normalized = controller.text
                    .replaceAll(RegExp(r'[^0-9+]'), '')
                    .trim();
                return _validatePhone(normalized);
              },
              onCountryChanged: (country) {},
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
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
                final normalized = controller.text
                    .replaceAll(RegExp(r'[^0-9+]'), '')
                    .trim();
                controller.text = normalized;
                if (formKey.currentState!.validate()) {
                  setState(() {
                    _phone = controller.text;
                  });
                  widget.onPhoneChanged?.call(controller.text);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInlineEditButton({
    required VoidCallback onPressed,
    required String tooltip,
    double size = 16,
  }) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      splashRadius: 14,
      // tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      constraints: const BoxConstraints.tightFor(width: 20, height: 20),
      icon: Icon(Icons.edit, color: const Color(0xffFF6500), size: size),
    );
  }

  Widget _buildEditableTrailingRow({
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
          const SizedBox(width: 4),
          _buildInlineEditButton(
            onPressed: onPressed,
            tooltip: tooltip,
            size: size,
          ),
        ],
      ],
    );
  }

  Widget _buildAboutDetailWrap({
    required String label,
    required String value,
    required TextStyle labelStyle,
    required TextStyle valueStyle,
    IconData? leadingIcon,
    TextAlign valueTextAlign = TextAlign.left,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.72),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xffD9E7FA)),
      ),
      child: Wrap(
        spacing: 5,
        runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (leadingIcon != null)
            Icon(leadingIcon, size: 14, color: const Color(0xff0066CC)),
          CustomTextAlart(label, style: labelStyle),
          CustomTextAlart(value, style: valueStyle, textAlign: valueTextAlign),
        ],
      ),
    );
  }

  Future<void> _showAboutEditDialog() {
    return _showSingleFieldEditDialog(
      title: 'Edit About Text',
      label: 'About Description',
      initialValue: _aboutDescription,
      hintText: 'Write about yourself',
      maxLength: 900,
      maxLines: 6,
      validator: (value) => _validateRequired(
        value,
        'About description',
        minLength: 20,
        maxLength: 900,
      ),
      onSave: (value) {
        _aboutDescription = value;
        widget.onAboutChanged?.call(value);
      },
    );
  }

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

  ImageProvider<Object> getProfileImage() {
    if (kIsWeb) {
      if (webImage != null) {
        return MemoryImage(webImage!);
      }
    } else if (selectedImage != null) {
      return FileImage(selectedImage!);
    }

    return PortfolioMediaUtils.imageProviderFromSource(
      source: _removedSavedProfileImage ? '' : _getSavedProfileImageSource(),
      fallbackAsset: "assets/images/doll.png",
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final bool isPreviewMode = widget.cvData == null || widget.forcePreviewMode;
    final hasCvData = widget.cvData?.isNotEmpty == true;
    final commonData = hasCvData
        ? (widget.cvData![0]['common'] as Map?) ?? const {}
        : const {};
    final aboutSection = hasCvData
        ? (widget.cvData![0]['about_section'] as Map?) ?? const {}
        : const {};

    _initializeTextState(
      name:
          _pickFirstSource([aboutSection['name'], commonData['name']]) ??
          _defaultName,
      profession:
          _pickFirstSource([
            aboutSection['profession'],
            commonData['profession'],
          ]) ??
          _defaultProfession,
      email: commonData['email']?.toString() ?? _defaultEmail,
      phone: commonData['phone']?.toString() ?? _defaultPhone,
      location: commonData['location']?.toString() ?? _defaultLocation,
      aboutDescription:
          aboutSection['description']?.toString() ?? _defaultAboutDescription,
    );

    final name = _name;
    final profession = _profession;
    final email = _email;
    final phone = _phone;
    final location = _location;
    final aboutDescription = _aboutDescription; /*
        ? widget.cvData![0]['about_section']['description'] ??
              'I am an enthusiastic and dedicated Flutter developer, starting my professional journey with a deep passion for mobile app development. As a fresher, I bring strong knowledge of Dart and Flutter, along with a curious mindset and the ability to quickly learn and adapt to new technologies. During my academic journey and personal projects, I have gained hands-on experience in building cross-platform mobile applications, implementing modern UI/UX principles, and ensuring smooth functionality across Android and iOS platforms. What excites me the most about Flutter is the flexibility and creativity it provides—I enjoy experimenting with widgets, animations, and layouts to bring ideas to life. I strongly believe in writing clean, maintainable, and scalable code, while also focusing on performance optimization to deliver a seamless user experience. In addition, I have explored integration with APIs, Firebase, and state management techniques, which has strengthened my practical knowledge. Beyond technical skills, I see myself as a problem-solver who thrives on challenges. I am committed to continuous growth, keeping up with the latest updates in Flutter and other mobile technologies. My career goal is to work on impactful projects, collaborate with talented teams, and contribute to applications that not only solve problems but also enhance people’s daily lives. With every project I undertake, I aim to sharpen my skills, embrace new learning opportunities, and establish myself as a creative and reliable Flutter developer in the tech industry.'
        : 'I am an enthusiastic and dedicated Flutter developer, starting my professional journey with a deep passion for mobile app development. As a fresher, I bring strong knowledge of Dart and Flutter, along with a curious mindset and the ability to quickly learn and adapt to new technologies. During my academic journey and personal projects, I have gained hands-on experience in building cross-platform mobile applications, implementing modern UI/UX principles, and ensuring smooth functionality across Android and iOS platforms. What excites me the most about Flutter is the flexibility and creativity it provides—I enjoy experimenting with widgets, animations, and layouts to bring ideas to life. I strongly believe in writing clean, maintainable, and scalable code, while also focusing on performance optimization to deliver a seamless user experience. In addition, I have explored integration with APIs, Firebase, and state management techniques, which has strengthened my practical knowledge. Beyond technical skills, I see myself as a problem-solver who thrives on challenges. I am committed to continuous growth, keeping up with the latest updates in Flutter and other mobile technologies. My career goal is to work on impactful projects, collaborate with talented teams, and contribute to applications that not only solve problems but also enhance people’s daily lives. With every project I undertake, I aim to sharpen my skills, embrace new learning opportunities, and establish myself as a creative and reliable Flutter developer in the tech industry.';

    */
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: size.width < 500 ? 8 : 14,
          vertical: size.width < 500 ? 8 : 10,
        ),
        padding: EdgeInsets.only(
          top: size.width < 485
              ? size.width < 162
                    ? 8
                    : 18
              : 24,
          left: size.width < 340
              ? size.width < 220
                    ? size.width < 220
                          ? 0
                          : 5
                    : 16
              : 32,
          right: size.width < 340
              ? size.width < 220
                    ? size.width < 220
                          ? 0
                          : 5
                    : 16
              : 32,
        ),
        // height: size.width < 1115
        //     ? size.width < 794
        //           ? size.width < 734
        //                 ? size.width < 469
        //                       ? size.width < 357
        //                             ? size.width < 170
        //                                   ? size.height * 5
        //                                   : size.height * 3.8
        //                             : size.height * 3.5
        //                       : size.height * 2.8
        //                 : size.height * 2.4
        //           : size.height * 2.1
        //     : size.height * 2,
        width: size.width,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xffF4F8FF), Color(0xffEDF5FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(size.width < 500 ? 18 : 24),
          border: Border.all(color: const Color(0xffD7E4F8)),
        ),
        child: Column(
          children: [
            Column(
              children: [
                if (size.width > 110)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.78),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: const Color(0xffD7E4F8)),
                    ),
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(
                          Icons.person_outline_rounded,
                          size: 30,
                          color: Color(0xff002057),
                        ),
                        const SizedBox(width: 8),
                        CustomTextAlart(
                          "About",
                          style: TextStyle(
                            color: const Color(0xff002057),
                            fontSize: size.width <= 375
                                ? size.width < 159
                                      ? 10
                                      : 20
                                : 38,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        CustomTextAlart(
                          "Me",
                          style: TextStyle(
                            color: const Color(0xff2187DF),
                            fontSize: size.width < 375
                                ? size.width < 159
                                      ? 10
                                      : 20
                                : 38,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                SizedBox(height: size.width < 162 ? 6 : 8),
                size.width < 1115
                    ? Wrap(
                        children: [
                          SizedBox(
                            height: size.width < 340
                                ? size.width < 162
                                      ? 200
                                      : 300
                                : 400,
                            width: size.width < 340
                                ? size.width < 162
                                      ? 200
                                      : 300
                                : 400,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: getProfileImage(),
                                        fit: BoxFit.cover,
                                      ),
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(20),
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
                                            color: Colors.black.withOpacity(
                                              0.2,
                                            ),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        splashRadius: 22,
                                        icon: const Icon(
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
                                                _removedSavedProfileImage =
                                                    true;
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
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildEditableTrailingRow(
                                  isPreviewMode: isPreviewMode,
                                  onPressed: _showNameEditDialog,
                                  tooltip: 'Edit Name',
                                  child: CustomTextAlart(
                                    "I'm $name",
                                    style: TextStyle(
                                      fontSize: size.width < 159
                                          ? size.width < 159
                                                ? 10
                                                : 20
                                          : 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                _buildEditableTrailingRow(
                                  isPreviewMode: isPreviewMode,
                                  onPressed: _showProfessionEditDialog,
                                  tooltip: 'Edit Profession',
                                  size: 16,
                                  child: Wrap(
                                    spacing: 5,
                                    runSpacing: 5,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      CustomTextAlart(
                                        profession,
                                        style: TextStyle(
                                          fontSize: 22,

                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                SizedBox(
                                  child: _buildEditableTrailingRow(
                                    isPreviewMode: isPreviewMode,
                                    onPressed: _showAboutEditDialog,
                                    tooltip: 'Edit About',
                                    size: 14,
                                    child: CustomTextAlart(
                                      aboutDescription,
                                      style: TextStyle(
                                        color: const Color(0xff1A2D4A),
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                // if (size.width > 250) ...[
                                //   Wrap(
                                //     // mainAxisAlignment: MainAxisAlignment.start,
                                //     // crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //    CustomTextAlart(
                                //         "Email:",
                                //         style: TextStyle(
                                //           color: Color(0xff0066CC),
                                //           fontSize: size.width < 425
                                //               ? size.width < 340
                                //                     ? 12
                                //                     : 17
                                //               : 20,
                                //           fontWeight: FontWeight.w500,
                                //         ),
                                //       ),
                                //       SizedBox(width: 5),
                                //    CustomTextAlart(
                                //         email, // Using dynamic email
                                //         style: TextStyle(
                                //           color: Colors.black,
                                //           fontSize: size.width <= 551
                                //               ? size.width <= 414
                                //                     ? size.width <= 375
                                //                           ? 12
                                //                           : 14
                                //                     : 16
                                //               : 18,
                                //           fontWeight: FontWeight.w500,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                //   SizedBox(height: 10),
                                //   Wrap(
                                //     // mainAxisAlignment: MainAxisAlignment.start,
                                //     // crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //    CustomTextAlart(
                                //         "Place:",
                                //         style: TextStyle(
                                //           color: Color(0xff0066CC),
                                //           fontSize: size.width < 425
                                //               ? size.width < 340
                                //                     ? 12
                                //                     : 17
                                //               : 20,
                                //           fontWeight: FontWeight.w500,
                                //         ),
                                //       ),
                                //       SizedBox(width: 5),
                                //    CustomTextAlart(
                                //         location, // Using dynamic location
                                //         style: TextStyle(
                                //           color: Colors.black,
                                //           fontSize: size.width <= 551
                                //               ? size.width <= 414
                                //                     ? size.width <= 375
                                //                           ? 12
                                //                           : 14
                                //                     : 16
                                //               : 18,
                                //           fontWeight: FontWeight.w500,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                //   SizedBox(height: 10),
                                //   Wrap(
                                //     // mainAxisAlignment: MainAxisAlignment.start,
                                //     // crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //    CustomTextAlart(
                                //         "Phone Number:",
                                //         style: TextStyle(
                                //           color: Color(0xff0066CC),
                                //           fontSize: size.width < 425
                                //               ? size.width < 340
                                //                     ? 12
                                //                     : 17
                                //               : 20,
                                //           fontWeight: FontWeight.w500,
                                //         ),
                                //       ),
                                //       SizedBox(width: 5),
                                //    CustomTextAlart(
                                //         phone, // Using dynamic phone
                                //         style: TextStyle(
                                //           color: Colors.black,
                                //           fontSize: size.width <= 551
                                //               ? size.width <= 414
                                //                     ? size.width <= 375
                                //                           ? 12
                                //                           : 14
                                //                     : 16
                                //               : 18,
                                //           fontWeight: FontWeight.w500,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ],
                                // if (size.width < 250)
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildEditableTrailingRow(
                                      isPreviewMode: isPreviewMode,
                                      onPressed: _showEmailEditDialog,
                                      tooltip: 'Edit Email',
                                      child: _buildAboutDetailWrap(
                                        label: 'Email:',
                                        value: email,
                                        labelStyle: TextStyle(
                                          color: const Color(0xff0066CC),
                                          fontSize: size.width < 425
                                              ? size.width < 340
                                                    ? size.width < 167
                                                          ? 7
                                                          : 12
                                                    : 17
                                              : 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        valueStyle: TextStyle(
                                          color: Colors.black,
                                          fontSize: size.width < 375
                                              ? size.width < 167
                                                    ? 7
                                                    : 12
                                              : 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    if (size.width < 170)
                                      const SizedBox(height: 10),
                                    _buildEditableTrailingRow(
                                      isPreviewMode: isPreviewMode,
                                      onPressed: _showLocationEditDialog,
                                      tooltip: 'Edit Location',
                                      child: _buildAboutDetailWrap(
                                        label: 'Place:',
                                        value: location,
                                        labelStyle: TextStyle(
                                          color: const Color(0xff0066CC),
                                          fontSize: size.width < 425
                                              ? size.width < 340
                                                    ? size.width < 167
                                                          ? 7
                                                          : 12
                                                    : 17
                                              : 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        valueStyle: TextStyle(
                                          color: Colors.black,
                                          fontSize: size.width < 375
                                              ? size.width < 167
                                                    ? 7
                                                    : 12
                                              : 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    if (size.width < 170)
                                      const SizedBox(height: 10),
                                    _buildEditableTrailingRow(
                                      isPreviewMode: isPreviewMode,
                                      onPressed: _showPhoneEditDialog,
                                      tooltip: 'Edit Phone',
                                      child: _buildAboutDetailWrap(
                                        label: 'Phone Number:',
                                        value: phone,
                                        leadingIcon: Icons.phone_rounded,
                                        labelStyle: TextStyle(
                                          color: const Color(0xff0066CC),
                                          fontSize: size.width < 425
                                              ? size.width < 340
                                                    ? size.width < 167
                                                          ? 7
                                                          : 12
                                                    : 17
                                              : 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        valueStyle: TextStyle(
                                          color: Colors.black,
                                          fontSize: size.width < 375
                                              ? size.width < 167
                                                    ? 7
                                                    : 12
                                              : 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          SizedBox(
                            height: size.width < 1250 ? 340 : 400,
                            width: size.width < 1250 ? 340 : 400,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: getProfileImage(),
                                        fit: BoxFit.cover,
                                      ),
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(20),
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
                                            color: Colors.black.withOpacity(
                                              0.2,
                                            ),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        splashRadius: 22,
                                        icon: const Icon(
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
                                                _removedSavedProfileImage =
                                                    true;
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
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // Spacer(),
                          SizedBox(width: size.width < 1154 ? 100 : 130),
                          if (size.width > 340)
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildEditableTrailingRow(
                                    isPreviewMode: isPreviewMode,
                                    onPressed: _showNameEditDialog,
                                    tooltip: 'Edit Name',
                                    child: CustomTextAlart(
                                      "I'm $name",
                                      style: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  _buildEditableTrailingRow(
                                    isPreviewMode: isPreviewMode,
                                    onPressed: _showProfessionEditDialog,
                                    tooltip: 'Edit Profession',
                                    size: 16,
                                    child: Wrap(
                                      spacing: 5,
                                      runSpacing: 5,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        CustomTextAlart(
                                          profession,
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        CustomTextAlart(
                                          "(1 year)",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  SizedBox(
                                    width: 500,
                                    child: _buildEditableTrailingRow(
                                      isPreviewMode: isPreviewMode,
                                      onPressed: _showAboutEditDialog,
                                      tooltip: 'Edit About',
                                      size: 14,
                                      child: CustomTextAlart(
                                        aboutDescription,
                                        style: TextStyle(
                                          color: const Color(0xff1A2D4A),
                                          fontSize: 17,
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  _buildEditableTrailingRow(
                                    isPreviewMode: isPreviewMode,
                                    onPressed: _showEmailEditDialog,
                                    tooltip: 'Edit Email',
                                    child: _buildAboutDetailWrap(
                                      label: 'Email:',
                                      value: email,
                                      labelStyle: TextStyle(
                                        color: const Color(0xff0066CC),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      valueStyle: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  _buildEditableTrailingRow(
                                    isPreviewMode: isPreviewMode,
                                    onPressed: _showLocationEditDialog,
                                    tooltip: 'Edit Location',
                                    child: _buildAboutDetailWrap(
                                      label: 'Place:',
                                      value: location,
                                      labelStyle: TextStyle(
                                        color: const Color(0xff0066CC),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      valueStyle: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  _buildEditableTrailingRow(
                                    isPreviewMode: isPreviewMode,
                                    onPressed: _showPhoneEditDialog,
                                    tooltip: 'Edit Phone',
                                    child: _buildAboutDetailWrap(
                                      label: 'Phone Number:',
                                      value: phone,
                                      leadingIcon: Icons.phone_rounded,
                                      labelStyle: TextStyle(
                                        color: const Color(0xff0066CC),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      valueStyle: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                const SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
