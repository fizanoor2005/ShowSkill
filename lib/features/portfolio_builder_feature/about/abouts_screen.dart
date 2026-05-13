import 'package:animate_do/animate_do.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_button.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:path_provider/path_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:provider/provider.dart';

// ==================== PROVIDER ====================
class AboutScreenProvider extends ChangeNotifier {
  String _name = '';
  String _profession = '';
  String _aboutDescription = '';
  String _email = '';
  String _location = '';
  String _phone = '';

  String get name => _name;
  String get profession => _profession;
  String get aboutDescription => _aboutDescription;
  String get email => _email;
  String get location => _location;
  String get phone => _phone;

  void updateName(String value) {
    _name = value;
    notifyListeners();
  }

  void updateProfession(String value) {
    _profession = value;
    notifyListeners();
  }

  void updateAboutDescription(String value) {
    _aboutDescription = value;
    notifyListeners();
  }

  void updateEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void updateLocation(String value) {
    _location = value;
    notifyListeners();
  }

  void updatePhone(String value) {
    _phone = value;
    notifyListeners();
  }

  void setInitialValues(
    String name,
    String profession,
    String aboutDescription,
    String email,
    String location,
    String phone,
  ) {
    if (_name.isEmpty) _name = name;
    if (_profession.isEmpty) _profession = profession;
    if (_aboutDescription.isEmpty) _aboutDescription = aboutDescription;
    if (_email.isEmpty) _email = email;
    if (_location.isEmpty) _location = location;
    if (_phone.isEmpty) _phone = phone;
    notifyListeners();
  }
}

// ==================== ABOUT SCREEN ====================
class AboutsScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final String? profileImageSource;
  final String? nameOverride;
  final ValueChanged<String>? onNameChanged;
  final ValueChanged<String>? onProfessionChanged;
  final ValueChanged<String>? onAboutChanged;
  final ValueChanged<String>? onEmailChanged;
  final ValueChanged<String>? onLocationChanged;
  final ValueChanged<String>? onPhoneChanged;
  final ValueChanged<String?>? onProfileImageChanged;
  final String? resumeUrlOverride;
  final ValueChanged<String?>? onResumeUrlChanged;

  const AboutsScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.profileImageSource,
    this.nameOverride,
    this.onNameChanged,
    this.onProfessionChanged,
    this.onAboutChanged,
    this.onEmailChanged,
    this.onLocationChanged,
    this.onPhoneChanged,
    this.onProfileImageChanged,
    this.resumeUrlOverride,
    this.onResumeUrlChanged,
  });

  @override
  State<AboutsScreen> createState() => _AboutsScreenState();
}

class _AboutsScreenState extends State<AboutsScreen> {
  final RegExp _phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');
  File? selectedImage;
  Uint8List? webImage;
  bool _removedSavedProfileImage = false;
  final ImagePicker _picker = ImagePicker();
  late AboutScreenProvider _provider;

  @override
  void didUpdateWidget(covariant AboutsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextName = widget.nameOverride?.trim();
    final previousName = oldWidget.nameOverride?.trim();

    if (nextName != previousName &&
        nextName != null &&
        nextName.isNotEmpty &&
        _provider.name != nextName) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _provider.updateName(nextName);
      });
    }

    if (oldWidget.cvData != widget.cvData) {
      _removedSavedProfileImage = false;
      selectedImage = null;
      webImage = null;
    }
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

  String? _getProfileImageSource() {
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
        aboutSection is Map ? aboutSection['image'] : null,
        aboutSection is Map ? aboutSection['profile_image'] : null,
        common is Map ? common['profile_image1'] : null,
        common is Map ? common['profileImage1'] : null,
        first['profile_image1'],
        first['profileImage1'],
      ]);
    }

    return _pickFirstSource([
      common is Map ? common['profile_image1'] : null,
      common is Map ? common['profileImage1'] : null,
      first['profile_image1'],
      first['profileImage1'],
      aboutSection is Map ? aboutSection['image'] : null,
      aboutSection is Map ? aboutSection['profile_image'] : null,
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

  // ==================== DATA EXTRACTION METHODS ====================
  String _getName() {
    if (widget.nameOverride?.trim().isNotEmpty == true) {
      return widget.nameOverride!.trim();
    }
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return 'MUQADAS';
    }
    try {
      final first = widget.cvData![0];
      final aboutSection = first is Map ? first['about_section'] : null;
      if (first is Map && first.containsKey('common')) {
        return _pickFirstSource([
              aboutSection is Map ? aboutSection['name'] : null,
              first['common']['name'],
            ]) ??
            'MUQADAS';
      }
      return first['name']?.toString() ?? 'MUQADAS';
    } catch (e) {
      return 'MUQADAS';
    }
  }

  String _getProfession() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return 'Flutter Developer';
    }
    try {
      final first = widget.cvData![0];
      final aboutSection = first is Map ? first['about_section'] : null;
      if (first is Map && first.containsKey('common')) {
        return _pickFirstSource([
              aboutSection is Map ? aboutSection['profession'] : null,
              first['common']['profession'],
            ]) ??
            'Flutter Developer';
      }
      return first['profession']?.toString() ?? 'Flutter Developer';
    } catch (e) {
      return 'Flutter Developer';
    }
  }

  String _getExperience() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return '(1 Year)';
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('common')) {
        return first['common']['experience']?.toString() ?? '(1 Year)';
      }
      return first['experience']?.toString() ?? '(1 Year)';
    } catch (e) {
      return '(1 Year)';
    }
  }

  String _getAboutDescription() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return "A passionate Flutter Developer from Lahore, Pakistan. I love transforming creative ideas into smooth, functional, and visually appealing mobile apps. With a strong foundation in Dart, APIs, and state management (Provider, etc.), I enjoy building apps that not only work flawlessly but also look amazing. I'm always learning new tools, improving my coding skills, and exploring modern UI/UX trends. My goal is simple – to create apps that people enjoy using and leave a lasting impression. When I'm not coding, you'll find me exploring new tech ideas or improving my design skills to make every project better than the last.";
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('about_section')) {
        return first['about_section']['description']?.toString() ??
            "A passionate Flutter Developer from Lahore, Pakistan.";
      }
      return first['about_description']?.toString() ??
          "A passionate Flutter Developer from Lahore, Pakistan.";
    } catch (e) {
      return "A passionate Flutter Developer from Lahore, Pakistan.";
    }
  }

  String _getEmail() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return 'example@gmail.com';
    }
    try {
      final first = widget.cvData![0];
      final common = first is Map ? first['common'] : null;
      final aboutSection = first is Map ? first['about_section'] : null;
      final contact = aboutSection is Map ? aboutSection['contact'] : null;
      if (first is Map && first.containsKey('common')) {
        return [
              common is Map ? common['email'] : null,
              contact is Map ? contact['email'] : null,
              first['email'],
            ]
            .map((value) => value?.toString().trim() ?? '')
            .firstWhere(
              (value) => value.isNotEmpty && value.toLowerCase() != 'null',
              orElse: () => '',
            );
      }
      return [contact is Map ? contact['email'] : null, first['email']]
          .map((value) => value?.toString().trim() ?? '')
          .firstWhere(
            (value) => value.isNotEmpty && value.toLowerCase() != 'null',
            orElse: () => '',
          );
    } catch (e) {
      return '';
    }
  }

  String _getLocation() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return 'Lahore, Pakistan';
    }
    try {
      final first = widget.cvData![0];
      final common = first is Map ? first['common'] : null;
      final aboutSection = first is Map ? first['about_section'] : null;
      final contact = aboutSection is Map ? aboutSection['contact'] : null;
      if (first is Map && first.containsKey('common')) {
        return [
              common is Map ? common['location'] : null,
              contact is Map ? contact['location'] : null,
              first['location'],
            ]
            .map((value) => value?.toString().trim() ?? '')
            .firstWhere(
              (value) => value.isNotEmpty && value.toLowerCase() != 'null',
              orElse: () => '',
            );
      }
      return [contact is Map ? contact['location'] : null, first['location']]
          .map((value) => value?.toString().trim() ?? '')
          .firstWhere(
            (value) => value.isNotEmpty && value.toLowerCase() != 'null',
            orElse: () => '',
          );
    } catch (e) {
      return '';
    }
  }

  String _getPhone() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return '30000000';
    }
    try {
      final first = widget.cvData![0];
      final common = first is Map ? first['common'] : null;
      final aboutSection = first is Map ? first['about_section'] : null;
      final contact = aboutSection is Map ? aboutSection['contact'] : null;
      if (first is Map && first.containsKey('common')) {
        return [
              common is Map ? common['phone'] : null,
              contact is Map ? contact['phone'] : null,
              first['phone'],
            ]
            .map((value) => value?.toString().trim() ?? '')
            .firstWhere(
              (value) => value.isNotEmpty && value.toLowerCase() != 'null',
              orElse: () => '',
            );
      }
      return [contact is Map ? contact['phone'] : null, first['phone']]
          .map((value) => value?.toString().trim() ?? '')
          .firstWhere(
            (value) => value.isNotEmpty && value.toLowerCase() != 'null',
            orElse: () => '',
          );
    } catch (e) {
      return '';
    }
  }

  String _getResumeUrl() {
    if (widget.resumeUrlOverride != null) {
      final override = widget.resumeUrlOverride!.trim();
      if (override.isEmpty) {
        return '';
      }
      return override;
    }

    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return '';
    }
    try {
      final first = widget.cvData![0];
      if (first is Map) {
        final common = first['common'];
        final homeSection = first['home_section'];
        final aboutSection = first['about_section'];
        final resumeUrl =
            [
                  common is Map ? common['resume_url'] : null,
                  common is Map ? common['resumeUrl'] : null,
                  common is Map && common['resume'] is Map
                      ? common['resume']['url']
                      : null,
                  homeSection is Map ? homeSection['resume_url'] : null,
                  homeSection is Map ? homeSection['resumeUrl'] : null,
                  homeSection is Map && homeSection['resume'] is Map
                      ? homeSection['resume']['url']
                      : null,
                  aboutSection is Map ? aboutSection['resume_url'] : null,
                  aboutSection is Map ? aboutSection['resumeUrl'] : null,
                  aboutSection is Map && aboutSection['resume'] is Map
                      ? aboutSection['resume']['url']
                      : null,
                  first['resume_url'],
                  first['resumeUrl'],
                  first['resume_link'],
                  first['resume'] is Map ? first['resume']['url'] : null,
                ]
                .map((value) => value?.toString().trim() ?? '')
                .firstWhere(
                  (value) =>
                      value.isNotEmpty &&
                      value != 'null' &&
                      (value.startsWith('http://') ||
                          value.startsWith('https://')),
                  orElse: () => '',
                );
        return resumeUrl;
      }
      return '';
    } catch (e) {
      return '';
    }
  }

  String _getTagline() {
    if (widget.cvData == null || widget.cvData!.isEmpty) {
      return "'Always learning. Always building. Always improving.'";
    }
    try {
      final first = widget.cvData![0];
      if (first is Map && first.containsKey('about_section')) {
        return first['about_section']['tagline']?.toString() ??
            "'Always learning. Always building. Always improving.'";
      }
      return first['tagline']?.toString() ??
          "'Always learning. Always building. Always improving.'";
    } catch (e) {
      return "'Always learning. Always building. Always improving.'";
    }
  }

  // ==================== HELPER ====================
  Widget _wrapAlert(Widget alert) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: alert,
      ),
    );
  }

  // ==================== EDIT DIALOGS ====================
  void _showNameEditDialog() {
    final controller = TextEditingController(text: _provider.name);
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
                  _provider.updateName(updatedName);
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

  void _showProfessionEditDialog() {
    final controller = TextEditingController(text: _provider.profession);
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
                  _provider.updateProfession(updatedProfession);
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

  void _showAboutEditDialog() {
    final controller = TextEditingController(text: _provider.aboutDescription);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Edit About",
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
              maxLines: 5,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'''[a-zA-Z0-9\s,.!?;:'"\-()&]'''),
                ),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'About Description',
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
                hintText: "Enter about description",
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
              maxLength: 500,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'About cannot be empty';
                }
                final v = value.trim();
                if (v.length < 20) return 'About too short (min 20 chars)';
                if (v.length > 500) return 'Too long (max 500 chars)';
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
                  final updatedAbout = controller.text.trim();
                  _provider.updateAboutDescription(updatedAbout);
                  widget.onAboutChanged?.call(updatedAbout);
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

  void _showEmailEditDialog() {
    final controller = TextEditingController(text: _provider.email);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Email",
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
              keyboardType: TextInputType.emailAddress,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'[a-zA-Z0-9._%+\-@]'),
                ),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Email',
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
                hintText: "Enter new email",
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
              maxLength: 100,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email cannot be empty';
                }
                final email = value.trim();
                final emailRegex = RegExp(
                  r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
                );
                if (!emailRegex.hasMatch(email)) {
                  return 'Enter a valid email address';
                }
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
                  final updatedEmail = controller.text.trim();
                  _provider.updateEmail(updatedEmail);
                  widget.onEmailChanged?.call(updatedEmail);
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

  void _showLocationEditDialog() {
    final controller = TextEditingController(text: _provider.location);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Location",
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
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z0-9, ]")),
              ],
              decoration: InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.always,
                label: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Location',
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
                hintText: "Enter new location",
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
              maxLength: 100,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Location cannot be empty';
                }
                final v = value.trim();
                if (v.length < 3) return 'Location too short (min 3 chars)';
                if (v.length > 100) return 'Too long (max 100 chars)';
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
                  final updatedLocation = controller.text.trim();
                  _provider.updateLocation(updatedLocation);
                  widget.onLocationChanged?.call(updatedLocation);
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

  void _showPhoneEditDialog() {
    final controller = TextEditingController(text: _provider.phone);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => _wrapAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Change Phone Number",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Form(
            key: _formKey,
            child: IntlPhoneField(
              controller: controller,
              initialCountryCode: 'PK',
              initialValue: controller.text,
              decoration: InputDecoration(
                hintText: "Enter new phone number",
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
              onCountryChanged: (country) {},
              validator: (value) {
                final v = controller.text.trim();
                if (v.isEmpty) return 'Phone cannot be empty';
                if (!_phoneRegex.hasMatch(v)) {
                  return 'Enter a valid phone number (10-15 digits)';
                }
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
                final normalized = controller.text.replaceAll(
                  RegExp(r'[^0-9+]'),
                  '',
                );
                controller.text = normalized;
                if (_formKey.currentState!.validate()) {
                  final updatedPhone = controller.text.trim();
                  _provider.updatePhone(updatedPhone);
                  widget.onPhoneChanged?.call(updatedPhone);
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

  Future<void> _showResumeUrlDialog(String currentUrl) async {
    if (widget.onResumeUrlChanged == null) {
      return;
    }

    final updatedUrl = await showPortfolioUrlInputDialog(
      context,
      title: 'Resume URL',
      label: 'Resume URL',
      initialValue: currentUrl,
      hintText: 'https://example.com/resume.pdf',
    );

    if (updatedUrl == null) {
      return;
    }

    widget.onResumeUrlChanged!(updatedUrl);
  }

  // ==================== IMAGE METHODS ====================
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

  // ==================== BUILD METHOD ====================
  @override
  Widget build(BuildContext context) {
    var s = MediaQuery.of(context).size;
    final bool isPreviewMode = widget.cvData == null || widget.forcePreviewMode;

    final String initialName = _getName();
    final String initialProfession = _getProfession();
    final String initialAboutDescription = _getAboutDescription();
    final String initialEmail = _getEmail();
    final String initialLocation = _getLocation();
    final String initialPhone = _getPhone();
    final String experience = _getExperience();
    final String resumeUrl = _getResumeUrl();
    final String tagline = _getTagline();

    return ChangeNotifierProvider(
      create: (_) {
        final provider = AboutScreenProvider();
        provider.setInitialValues(
          initialName,
          initialProfession,
          initialAboutDescription,
          initialEmail,
          initialLocation,
          initialPhone,
        );
        _provider = provider;
        return provider;
      },
      child: Consumer<AboutScreenProvider>(
        builder: (context, provider, child) {
          final String name = provider.name;
          final String profession = provider.profession;
          final String aboutDescription = provider.aboutDescription;
          final String email = provider.email;
          final String location = provider.location;
          final String phone = provider.phone;

          return Container(
            width: s.width,
            color: AppColors.white,
            child: LayoutBuilder(
              builder: (context, Constraints) {
                final double maxW = Constraints.maxWidth;
                final bool isDesktop = maxW >= 1025;
                final double horizontalPadding = maxW < 767 ? 10.0 : 60.0;
                final double imageWidth = isDesktop
                    ? 400.0
                    : (maxW * 0.9).clamp(200.0, 400.0);
                final double imageHeight = imageWidth;

                if (!isDesktop) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              "About",
                              style: AppTextStyles.HeadingStyle(
                                color: AppColors.black,
                                fontWeight: FontWeight.bold,
                                fontsize: s.width < 337 ? 30.0 : 40.0,
                              ),
                            ),
                            SizedBox(width: 5.0),
                            Text(
                              "Me",
                              style: AppTextStyles.monteseratStyle(
                                color: AppColors.Theme,
                                fontWeight: FontWeight.bold,
                                fontsize: s.width < 337 ? 30.0 : 40.0,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20.0),

                        // Image
                        SizedBox(
                          height: imageHeight,
                          width: imageWidth,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 3.0,
                                    ),
                                    borderRadius: BorderRadius.circular(20.0),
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
                                            removeImage: _removeImage,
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
                        const SizedBox(height: 20.0),

                        // Text Details
                        _buildAboutDetails(
                          s: s,
                          name: name,
                          profession: profession,
                          experience: experience,
                          aboutDescription: aboutDescription,
                          email: email,
                          location: location,
                          phone: phone,
                          resumeUrl: resumeUrl,
                          tagline: tagline,
                          isPreviewMode: isPreviewMode,
                        ),
                      ],
                    ),
                  );
                } else {
                  // Desktop
                  return Row(
                    children: [
                      const SizedBox(width: 50.0),
                      SizedBox(
                        height: imageHeight,
                        width: imageWidth,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 3.0,
                                  ),
                                  borderRadius: BorderRadius.circular(20.0),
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
                                          removeImage: _removeImage,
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
                      const SizedBox(width: 50.0),

                      // Text Expanded
                      Expanded(
                        child: _buildAboutDetails(
                          s: s,
                          name: name,
                          profession: profession,
                          experience: experience,
                          aboutDescription: aboutDescription,
                          email: email,
                          location: location,
                          phone: phone,
                          resumeUrl: resumeUrl,
                          tagline: tagline,
                          isPreviewMode: isPreviewMode,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }

  // ==================== BUILD ABOUT DETAILS ====================
  Widget _buildAboutDetails({
    required Size s,
    required String name,
    required String profession,
    required String experience,
    required String aboutDescription,
    required String email,
    required String location,
    required String phone,
    required String resumeUrl,
    required String tagline,
    required bool isPreviewMode,
  }) {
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20.0),

        // Name with Edit Icon
        Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              fit: FlexFit.loose,
              child: Text(
                "I'm $name",
                softWrap: true,
                style: AppTextStyles.HeadingStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                  fontsize: s.width < 207 ? 30.0 : 35.0,
                ),
              ),
            ),
            if (!isPreviewMode) ...[
              const SizedBox(width: 4.0),
              buildCompactEditButton(
                onPressed: _showNameEditDialog,
                tooltip: 'Edit Name',
              ),
            ],
          ],
        ),
        const SizedBox(height: 10.0),

        // Profession with Edit Icon
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                "$profession $experience",
                softWrap: true,
                style: AppTextStyles.HeadingStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w600,
                  fontsize: 16.0,
                ),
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
        const SizedBox(height: 10.0),

        // About Description with Edit Icon
        FadeInRight(
          duration: const Duration(milliseconds: 1200),
          delay: const Duration(milliseconds: 200),
          child: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    aboutDescription,
                    style: AppTextStyles.simpletextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontsize: 16.0,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                if (!isPreviewMode) ...[
                  buildCompactEditButton(
                    onPressed: _showAboutEditDialog,
                    tooltip: 'Edit About',
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20.0),

        // Animated Tagline
        AnimatedTextKit(
          isRepeatingAnimation: true,
          repeatForever: true,
          animatedTexts: [
            TyperAnimatedText(
              tagline,
              textStyle: AppTextStyles.HeadingStyle(
                color: AppColors.Theme,
                fontWeight: FontWeight.bold,
                fontsize: 30.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12.0),

        // Email with Edit Icon
        if (email.isNotEmpty && email != 'null') ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Email:",
                style: AppTextStyles.HeadingStyle(
                  color: const Color(0xff0066CC),
                  fontWeight: FontWeight.w500,
                  fontsize: 15.0,
                ),
              ),
              const SizedBox(width: 4.0),
              Expanded(
                child: Text(
                  email,
                  style: AppTextStyles.simpletextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontsize: 15.0,
                    letterSpacing: 1.0,
                    wordSpacing: 1.0,
                  ),
                ),
              ),
              if (!isPreviewMode) ...[
                buildCompactEditButton(
                  onPressed: _showEmailEditDialog,
                  tooltip: 'Edit Email',
                ),
              ],
            ],
          ),
          const SizedBox(height: 10.0),
        ],

        // Location with Edit Icon
        if (location.isNotEmpty && location != 'null') ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Place:",
                style: AppTextStyles.HeadingStyle(
                  color: const Color(0xff0066CC),
                  fontWeight: FontWeight.w500,
                  fontsize: 15.0,
                ),
              ),
              const SizedBox(width: 4.0),
              Expanded(
                child: Text(
                  location,
                  style: AppTextStyles.simpletextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontsize: 15.0,
                    letterSpacing: 1.0,
                    wordSpacing: 1.0,
                  ),
                ),
              ),
              if (!isPreviewMode) ...[
                buildCompactEditButton(
                  onPressed: _showLocationEditDialog,
                  tooltip: 'Edit Location',
                ),
              ],
            ],
          ),
          const SizedBox(height: 10.0),
        ],

        // Phone with Edit Icon
        if (phone.isNotEmpty && phone != 'null') ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.phone_rounded,
                color: Color(0xff0066CC),
                size: 16,
              ),
              const SizedBox(width: 4.0),
              Text(
                "Phone Number:",
                style: AppTextStyles.HeadingStyle(
                  color: const Color(0xff0066CC),
                  fontWeight: FontWeight.w500,
                  fontsize: 15.0,
                ),
              ),
              const SizedBox(width: 4.0),
              Expanded(
                child: Text(
                  phone,
                  style: AppTextStyles.simpletextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontsize: 15.0,
                    letterSpacing: 1.0,
                    wordSpacing: 1.0,
                  ),
                ),
              ),
              if (!isPreviewMode) ...[
                buildCompactEditButton(
                  onPressed: _showPhoneEditDialog,
                  tooltip: 'Edit Phone',
                ),
              ],
            ],
          ),
          const SizedBox(height: 10.0),
        ],

        // Resume Button
        if ((resumeUrl.isNotEmpty &&
                resumeUrl != 'null' &&
                (resumeUrl.startsWith('http://') ||
                    resumeUrl.startsWith('https://'))) ||
            !isPreviewMode ||
            widget.cvData == null) ...[
          AppButton(
            color: AppColors.Theme,
            text: "Resume > ",
            fontsize: 18.0,
            url: isPreviewMode ? resumeUrl : null,
            onTap: !isPreviewMode
                ? () => _showResumeUrlDialog(resumeUrl)
                : null,
          ),
          const SizedBox(height: 10.0),
        ],
      ],
    );
  }
}
