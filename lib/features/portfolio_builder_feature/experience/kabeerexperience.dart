import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/kabeerexperience_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb, listEquals;
import 'package:image_picker/image_picker.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:async';
import 'package:intl/intl.dart';

// Validation regexes
final RegExp _expNameReg = RegExp(
  r"^[\p{L}\s\.,'&()\-/]{1,200}$",
  unicode: true,
);
final RegExp _expShortReg = RegExp(
  r"^[\p{L}\s\.,'()\-/]{1,100}$",
  unicode: true,
);
final RegExp _durationReg = RegExp(
  r'^[A-Za-z]+ \d{4} - (?:[A-Za-z]+ \d{4}|Present)$',
);
final RegExp _companyReg = RegExp(r'^[A-Za-z0-9 .,&]{2,100}$');
final RegExp _roleReg = RegExp(r'^[A-Za-z0-9 .,&()\-]{2,100}$');
final RegExp _expAboutReg = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,600}$');

class ExperienceSection extends StatefulWidget {
  final Size size;
  final GlobalKey experienceKey;
  final List<Map<String, dynamic>> experienceList;
  final bool isPreviewmode;

  const ExperienceSection({
    super.key,
    required this.size,
    required this.experienceKey,
    required this.experienceList,
    this.isPreviewmode = false,
  });

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  late KabeerExperienceProvider _provider;
  final ImagePicker _picker = ImagePicker();
  final Map<int, Uint8List?> _webImages = {};
  final Map<int, File?> _mobileImages = {};
  int? _currentEditIndex;

  @override
  void initState() {
    super.initState();
    _provider = Provider.of<KabeerExperienceProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _provider.initializeExperience(widget.experienceList);
    });
  }

  @override
  void didUpdateWidget(covariant ExperienceSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(oldWidget.experienceList, widget.experienceList)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _provider.initializeExperience(widget.experienceList);
      });
    }
  }

  Future<void> _selectDuration(TextEditingController controller) async {
    final now = DateTime.now();
    final initialStart = DateTime(now.year - 1, now.month, 1);
    final initialEnd = now;

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime(now.year + 5),
      initialDateRange: DateTimeRange(start: initialStart, end: initialEnd),
      helpText: 'Select duration',
      builder: (context, child) {
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320, maxHeight: 400),
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xffFF6500),
                  onPrimary: Colors.white,
                  surface: Colors.white,
                  onSurface: Color(0xff1F2937),
                  onSurfaceVariant: Color(0xff6B7280),
                  outline: Color(0xffE5E7EB),
                ),
                datePickerTheme: DatePickerThemeData(
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.white,
                  headerBackgroundColor: Color(0xffFFF2E9),
                  headerForegroundColor: Color(0xff1F2937),
                  rangePickerBackgroundColor: Colors.white,
                  rangePickerHeaderBackgroundColor: Color(0xffFFF2E9),
                  rangePickerHeaderForegroundColor: Color(0xff1F2937),
                  dividerColor: Color(0xffE5E7EB),
                  dayForegroundColor: WidgetStateProperty.resolveWith<Color?>((
                    states,
                  ) {
                    if (states.contains(WidgetState.selected)) {
                      return Colors.white;
                    }
                    if (states.contains(WidgetState.disabled)) {
                      return Color(0xff9CA3AF);
                    }
                    return Color(0xff1F2937);
                  }),
                  dayBackgroundColor: WidgetStateProperty.resolveWith<Color?>((
                    states,
                  ) {
                    if (states.contains(WidgetState.selected)) {
                      return Color(0xffFF6500);
                    }
                    return Colors.transparent;
                  }),
                  todayForegroundColor: WidgetStatePropertyAll<Color>(
                    Color(0xffFF6500),
                  ),
                  todayBackgroundColor: WidgetStatePropertyAll<Color>(
                    Colors.transparent,
                  ),
                  yearForegroundColor: WidgetStateProperty.resolveWith<Color?>((
                    states,
                  ) {
                    if (states.contains(WidgetState.selected)) {
                      return Colors.white;
                    }
                    return Color(0xff1F2937);
                  }),
                  yearBackgroundColor: WidgetStateProperty.resolveWith<Color?>((
                    states,
                  ) {
                    if (states.contains(WidgetState.selected)) {
                      return Color(0xffFF6500);
                    }
                    return Colors.transparent;
                  }),
                  rangeSelectionBackgroundColor: Color(0xffFFE6D5),
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: Color(0xffFF6500),
                    textStyle: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              child: child!,
            ),
          ),
        );
      },
    );

    if (picked != null) {
      final start = picked.start;
      final end = picked.end;
      final formatted =
          '${DateFormat('MMMM yyyy').format(start)} - ${DateFormat('MMMM yyyy').format(end)}';
      controller.text = formatted;
    }
  }

  Future<void> _pickImageFromGallery() async {
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (kIsWeb) {
        final bytes = await image.readAsBytes();
        setState(() => _webImages[_currentEditIndex ?? -1] = bytes);
      } else {
        setState(
          () => _mobileImages[_currentEditIndex ?? -1] = File(image.path),
        );
      }
    }
  }

  Future<void> _takePhotoWithCamera() async {
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      if (kIsWeb) {
        final bytes = await image.readAsBytes();
        setState(() => _webImages[_currentEditIndex ?? -1] = bytes);
      } else {
        setState(
          () => _mobileImages[_currentEditIndex ?? -1] = File(image.path),
        );
      }
    }
  }

  Future<Uint8List?> _cropCurrentImage() async {
    try {
      final bytes = kIsWeb
          ? _webImages[_currentEditIndex ?? -1]
          : (await (_mobileImages[_currentEditIndex ?? -1]?.readAsBytes()));
      if (bytes == null) return null;
      final result = await Navigator.of(context).push<Uint8List?>(
        MaterialPageRoute(builder: (_) => CropperScreen(imageBytes: bytes)),
      );
      if (result != null) {
        if (kIsWeb) {
          setState(() => _webImages[_currentEditIndex ?? -1] = result);
        } else {
          final appDir = await getApplicationDocumentsDirectory();
          final savePath =
              '${appDir.path}/exp_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final file = File(savePath);
          await file.writeAsBytes(result);
          setState(() => _mobileImages[_currentEditIndex ?? -1] = file);
        }
      }
      return result;
    } catch (_) {
      return null;
    }
  }

  ImageProvider<Object>? _resolveExperienceImage(int index, String? logoPath) {
    if (kIsWeb && _webImages.containsKey(index) && _webImages[index] != null) {
      return MemoryImage(_webImages[index]!);
    }

    if (!kIsWeb &&
        _mobileImages.containsKey(index) &&
        _mobileImages[index] != null) {
      return FileImage(_mobileImages[index]!);
    }
    if (index == -1) {
      if (kIsWeb && _webImages.containsKey(-1) && _webImages[-1] != null) {
        return MemoryImage(_webImages[-1]!);
      }

      if (!kIsWeb &&
          _mobileImages.containsKey(-1) &&
          _mobileImages[-1] != null) {
        return FileImage(_mobileImages[-1]!);
      }
    }

    final normalizedLogo = logoPath?.trim();
    if (_isDefaultCompanyLogo(normalizedLogo)) {
      return null;
    }

    if (normalizedLogo == null) {
      return null;
    }

    if (!kIsWeb &&
        !PortfolioMediaUtils.isDataUrl(normalizedLogo) &&
        !PortfolioMediaUtils.isRemoteUrl(normalizedLogo) &&
        !normalizedLogo.startsWith('assets/')) {
      return FileImage(File(normalizedLogo));
    }

    return PortfolioMediaUtils.imageProviderFromSource(
      source: normalizedLogo,
      fallbackAsset: 'assets/images/company.png',
    );
  }

  bool _isDefaultCompanyLogo(String? logoPath) {
    final normalized = logoPath?.trim().toLowerCase() ?? '';
    return normalized.isEmpty ||
        normalized == 'assets/images/devsinn.png' ||
        normalized == 'assets/images/devsinn.jpg' ||
        normalized == 'assets/images/devsinn.jpeg' ||
        normalized == 'assets/images/company.png' ||
        normalized == 'assets/images/company.jpg' ||
        normalized == 'assets/images/company.jpeg' ||
        normalized.startsWith('web_image_');
  }

  Widget _buildExperienceLogoAvatar({
    required int index,
    required String? logoPath,
    required double radius,
    required double iconSize,
  }) {
    final image = _resolveExperienceImage(index, logoPath);
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[200],
      backgroundImage: image,
      child: image == null
          ? Icon(Icons.location_city, size: iconSize, color: Color(0xFF344C36))
          : null,
    );
  }

  void _resetImageSelection() {
    setState(() {
      if (_currentEditIndex != null) {
        _webImages.remove(_currentEditIndex);
        _mobileImages.remove(_currentEditIndex);
      }
      _webImages.remove(-1);
      _mobileImages.remove(-1);
      _currentEditIndex = null;
    });
  }

  Future<String?> _getImageSource() async {
    if (kIsWeb) {
      final bytes = _currentEditIndex != null
          ? _webImages[_currentEditIndex]
          : _webImages[-1];
      if (bytes == null) {
        return null;
      }
      final mimeType = PortfolioMediaUtils.detectMimeType(
        'experience_logo.jpg',
        fallback: 'image/jpeg',
      );
      return PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mimeType);
    }

    final file = _currentEditIndex != null
        ? _mobileImages[_currentEditIndex]
        : _mobileImages[-1];
    if (file == null) {
      return null;
    }

    final bytes = await file.readAsBytes();
    final mimeType = PortfolioMediaUtils.detectMimeType(
      file.path,
      fallback: 'image/jpeg',
    );
    return PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mimeType);
  }

  void _showAddDialog() {
    final companyController = TextEditingController();
    final roleController = TextEditingController();
    final durationController = TextEditingController();
    final descController = TextEditingController();
    final websiteController = TextEditingController();

    final _formKey = GlobalKey<FormState>();
    _resetImageSelection();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return wrapWithFixedAlert(
            AlertDialog(
              backgroundColor: Colors.white,
              title: Text(
                "Add New Experience",
                style: TextStyle(
                  color: Color(0xffFF6500),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Image Picker Section
                      GestureDetector(
                        onTap: () async {
                          final idx = _currentEditIndex ?? -1;
                          final hasUserImage = kIsWeb
                              ? (_webImages.containsKey(idx) &&
                                    _webImages[idx] != null)
                              : (_mobileImages.containsKey(idx) &&
                                    _mobileImages[idx] != null);
                          if (hasUserImage) {
                            await showImageActionsDialog(
                              context,
                              pickFromGallery: () async {
                                await _pickImageFromGallery();
                                setState(() {});
                              },
                              takePhoto: () async {
                                await _takePhotoWithCamera();
                                setState(() {});
                              },
                              cropImage: () async {
                                final result = await _cropCurrentImage();
                                setState(() {});
                                return result;
                              },
                              removeImage: () async {
                                setState(() {
                                  _webImages.remove(_currentEditIndex ?? -1);
                                  _mobileImages.remove(_currentEditIndex ?? -1);
                                });
                              },
                            );
                          } else {
                            await showImageSourceDialog(
                              context,
                              pickFromGallery: () async {
                                await _pickImageFromGallery();
                                setState(() {});
                              },
                              takePhoto: () async {
                                await _takePhotoWithCamera();
                                setState(() {});
                              },
                            );
                          }
                        },
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[200],
                            border: Border.all(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                          child: _buildExperienceLogoAvatar(
                            index: -1,
                            logoPath: null,
                            radius: 58,
                            iconSize: 34,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Tap to change logo",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      SizedBox(height: 20),

                      TextFormField(
                        controller: companyController,
                        autofocus: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r"[\p{L}\s\.,'&()\-/]", unicode: true),
                          ),
                        ],
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Company Name ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 100,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Company required';
                          final v = value.trim();
                          if (v.length < 2) return 'Too short (min 2 chars)';
                          if (v.length > 100) return 'Too long (max 100 chars)';
                          if (!_companyReg.hasMatch(v))
                            return 'Invalid characters in company name';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),

                      TextFormField(
                        controller: roleController,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r"[\p{L}0-9 .,&()\-]", unicode: true),
                          ),
                        ],
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Role/Position ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 100,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Role required';
                          final v = value.trim();
                          if (v.length < 2) return 'Too short (min 2 chars)';
                          if (v.length > 100) return 'Too long (max 100 chars)';
                          if (!_roleReg.hasMatch(v))
                            return 'Invalid characters in role';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: durationController,
                        readOnly: true,
                        onTap: () => _selectDuration(durationController),
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      'Duration (e.g., March 2025 - Present) ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              Icons.calendar_month,
                              color: Color(0xffFF6500),
                              size: 18,
                            ),
                            onPressed: () =>
                                _selectDuration(durationController),
                          ),
                        ),
                        maxLength: 100,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Duration required';
                          final v = value.trim();
                          if (v.length > 100) return 'Too long (max 100 chars)';
                          if (!_durationReg.hasMatch(v))
                            return 'Invalid duration format';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),

                      TextFormField(
                        controller: descController,
                        maxLines: 3,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r"[\p{L}0-9\.,!\?\-() ]", unicode: true),
                          ),
                        ],
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Description ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 600,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Description required';
                          final v = value.trim();
                          if (v.length < 20) return 'Too short (min 20 chars)';
                          if (v.length > 600) return 'Too long (max 600 chars)';
                          if (v.contains('<') || v.contains('>'))
                            return 'Invalid characters in description';
                          if (!_expAboutReg.hasMatch(v))
                            return 'Invalid characters in description';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),

                      TextFormField(
                        controller: websiteController,
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          labelText: "Company Website (optional)",
                          labelStyle: kFormLabelStyle,
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 200,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return null;
                          final v = value.trim();
                          if (v.length > 200)
                            return 'URL too long (max 200 chars)';
                          final uri = Uri.tryParse(v);
                          if (uri == null ||
                              !(uri.isAbsolute &&
                                  (uri.scheme == 'http' ||
                                      uri.scheme == 'https'))) {
                            return 'Enter a valid URL (http/https)';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _resetImageSelection();
                    context.pop();
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFF6500),
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      String imagePathToStore = '';

                      if (kIsWeb) {
                        final bytes = _webImages[-1];
                        if (bytes != null) {
                          final mime = PortfolioMediaUtils.detectMimeType(
                            'exp_image.jpg',
                            fallback: 'image/jpeg',
                          );
                          imagePathToStore = PortfolioMediaUtils.bytesToDataUrl(
                            bytes,
                            mimeType: mime,
                          );
                        }
                      } else {
                        final file = _mobileImages[-1];
                        if (file != null) {
                          final bytes = await file.readAsBytes();
                          final mime = PortfolioMediaUtils.detectMimeType(
                            file.path,
                            fallback: 'image/jpeg',
                          );
                          imagePathToStore = PortfolioMediaUtils.bytesToDataUrl(
                            bytes,
                            mimeType: mime,
                          );
                        }
                      }

                      _provider.addExperience(
                        companyController.text.trim(),
                        roleController.text.trim(),
                        durationController.text.trim(),
                        descController.text.trim(),
                        imagePathToStore,
                        websiteController.text.trim(),
                      );
                      _resetImageSelection();
                      context.pop();
                    }
                  },
                  child: Text("Add", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showEditDialog(int index) {
    final experiences = _provider.experienceList;

    if (index < 0 || index >= experiences.length) return;

    final companyController = TextEditingController(
      text: experiences[index]['company'],
    );
    final roleController = TextEditingController(
      text: experiences[index]['role'],
    );
    final durationController = TextEditingController(
      text: experiences[index]['duration'],
    );
    final descController = TextEditingController(
      text: experiences[index]['description'],
    );
    final websiteController = TextEditingController(
      text: experiences[index]['companyWebsite'] ?? '',
    );

    _currentEditIndex = index;
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return wrapWithFixedAlert(
            AlertDialog(
              backgroundColor: Colors.white,
              title: Text(
                "Edit Experience",
                style: TextStyle(
                  color: Color(0xffFF6500),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final idx = _currentEditIndex ?? -1;
                          final hasUserImage = kIsWeb
                              ? (_webImages.containsKey(idx) &&
                                    _webImages[idx] != null)
                              : (_mobileImages.containsKey(idx) &&
                                    _mobileImages[idx] != null);
                          if (hasUserImage) {
                            await showImageActionsDialog(
                              context,
                              pickFromGallery: () async {
                                await _pickImageFromGallery();
                                setState(() {});
                              },
                              takePhoto: () async {
                                await _takePhotoWithCamera();
                                setState(() {});
                              },
                              cropImage: () async {
                                final result = await _cropCurrentImage();
                                setState(() {});
                                return result;
                              },
                              removeImage: () async {
                                setState(() {
                                  _webImages.remove(_currentEditIndex ?? -1);
                                  _mobileImages.remove(_currentEditIndex ?? -1);
                                });
                              },
                            );
                          } else {
                            await showImageSourceDialog(
                              context,
                              pickFromGallery: () async {
                                await _pickImageFromGallery();
                                setState(() {});
                              },
                              takePhoto: () async {
                                await _takePhotoWithCamera();
                                setState(() {});
                              },
                            );
                          }
                        },
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[200],
                            border: Border.all(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                          child: _buildExperienceLogoAvatar(
                            index: index,
                            logoPath:
                                experiences[index]['companyLogo'] as String?,
                            radius: 58,
                            iconSize: 34,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Tap to change logo",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: companyController,
                        autofocus: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r"[\p{L}\s\.,'&()\-/]", unicode: true),
                          ),
                        ],
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Company Name ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 100,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Company required';
                          final v = value.trim();
                          if (v.length < 2) return 'Too short (min 2 chars)';
                          if (v.length > 100) return 'Too long (max 100 chars)';
                          if (!_companyReg.hasMatch(v))
                            return 'Invalid characters in company name';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: roleController,
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Role/Position ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 100,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Role required';
                          final v = value.trim();
                          if (v.length < 2) return 'Too short (min 2 chars)';
                          if (v.length > 100) return 'Too long (max 100 chars)';
                          if (!_roleReg.hasMatch(v))
                            return 'Invalid characters in role';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: durationController,
                        readOnly: true,
                        onTap: () => _selectDuration(durationController),
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Duration ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              Icons.calendar_month,
                              color: Color(0xffFF6500),
                              size: 18,
                            ),
                            onPressed: () =>
                                _selectDuration(durationController),
                          ),
                        ),
                        maxLength: 100,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Duration required';
                          final v = value.trim();
                          if (v.length > 100) return 'Too long (max 100 chars)';
                          if (!_durationReg.hasMatch(v))
                            return 'Invalid duration format';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: descController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          label: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Description ',
                                  style: kFormLabelStyle,
                                ),
                                TextSpan(text: '*', style: kFormRequiredStyle),
                              ],
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 600,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return 'Description required';
                          final v = value.trim();
                          if (v.length < 20) return 'Too short (min 20 chars)';
                          if (v.length > 600) return 'Too long (max 600 chars)';
                          if (v.contains('<') || v.contains('>'))
                            return 'Invalid characters in description';
                          if (!_expAboutReg.hasMatch(v))
                            return 'Invalid characters in description';
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: websiteController,
                        decoration: InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          labelText: "Company Website",
                          labelStyle: kFormLabelStyle,
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xffFF6500),
                              width: 2,
                            ),
                          ),
                        ),
                        maxLength: 200,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty)
                            return null;
                          final v = value.trim();
                          if (v.length > 200)
                            return 'URL too long (max 200 chars)';
                          final uri = Uri.tryParse(v);
                          if (uri == null ||
                              !(uri.isAbsolute &&
                                  (uri.scheme == 'http' ||
                                      uri.scheme == 'https'))) {
                            return 'Enter a valid URL (http/https)';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _resetImageSelection();
                    context.pop();
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFF6500),
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final imagePath =
                          await _getImageSource() ??
                          experiences[index]['companyLogo'];

                      _provider.editExperience(
                        index,
                        companyController.text.trim(),
                        roleController.text.trim(),
                        durationController.text.trim(),
                        descController.text.trim(),
                        imagePath,
                        websiteController.text.trim(),
                      );

                      _resetImageSelection();
                      context.pop();
                    }
                  },
                  child: Text("Save", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _deleteExperience(int index) {
    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Delete Experience",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Text(
            "Are you sure you want to delete this experience?",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey[700])),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                _provider.deleteExperience(index);
                _webImages.remove(index);
                _mobileImages.remove(index);
                context.pop();
              },
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperienceCard(int index, Map<String, dynamic> experience) {
    String companyWebsite = experience['companyWebsite']?.toString() ?? '';
    bool hasCompanyWebsite = companyWebsite.isNotEmpty;

    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(
            bottom: 30,
            left: widget.size.width * 0.05,
            right: widget.size.width * 0.05,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 8,
                offset: Offset(6, 6),
              ),
            ],
            borderRadius: BorderRadius.circular(20),
          ),
          child: widget.size.width >= 826
              ? _buildDesktopLayout(
                  index,
                  experience,
                  hasCompanyWebsite,
                  companyWebsite,
                )
              : _buildMobileLayout(
                  index,
                  experience,
                  hasCompanyWebsite,
                  companyWebsite,
                ),
        ),
        if (!widget.isPreviewmode)
          Positioned(
            top: 10,
            right: widget.size.width > 826 ? 70 : 20,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tight(Size(28, 28)),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _showEditDialog(index),
                  icon: Icon(Icons.edit, color: Color(0xffFF6500), size: 16),
                  tooltip: "Edit",
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tight(Size(28, 28)),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _deleteExperience(index),
                  icon: Icon(Icons.delete, color: Colors.red, size: 16),
                  tooltip: "Delete",
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildDesktopLayout(
    int index,
    Map<String, dynamic> experience,
    bool hasCompanyWebsite,
    String companyWebsite,
  ) {
    return Row(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: widget.size.width * 0.04,
            top: widget.size.height * 0.04,
            bottom: widget.size.height * 0.04,
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Color(0xff7c2824), width: 2),
            ),
            child: widget.isPreviewmode
                ? _buildExperienceLogoAvatar(
                    index: index,
                    logoPath: experience['companyLogo'] as String?,
                    radius: 80,
                    iconSize: 48,
                  )
                : _buildExperienceLogoAvatar(
                    index: index,
                    logoPath: experience['companyLogo'] as String?,
                    radius: 80,
                    iconSize: 48,
                  ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            left: widget.size.width * 0.03,
            right: widget.size.width * 0.03,
            top: widget.size.height * 0.08,
            bottom: widget.size.height * 0.08,
          ),
          child: SizedBox(
            width: widget.size.width * 0.45,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      experience['company'] ?? 'DevsInn Technology',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        color: Color(0xff7c2824),
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: widget.size.height * 0.01),
                  child: Row(
                    children: [
                      Text(
                        experience['role'] ?? "I'm Flutter Developer",
                        style: TextStyle(fontFamily: 'opensans', fontSize: 16),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Text(
                      experience['duration'] ?? '',
                      style: TextStyle(
                        fontFamily: 'opensans',
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: widget.size.width * 0.07,
                          top: widget.size.height * 0.02,
                        ),
                        child: Text(
                          experience['description'] ?? '',
                          style: TextStyle(
                            fontFamily: 'opensans',
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (hasCompanyWebsite)
                  Padding(
                    padding: EdgeInsets.only(
                      top: widget.size.height * 0.02,
                      left: widget.size.width * 0.32,
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 40,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Color(0xffFDEDCD),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Center(
                            child: InkWell(
                              onTap: () {
                                launchUrl(Uri.parse(companyWebsite));
                              },
                              child: Text(
                                'View =>',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff7c2824),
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
      ],
    );
  }

  Widget _buildMobileLayout(
    int index,
    Map<String, dynamic> experience,
    bool hasCompanyWebsite,
    String companyWebsite,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(
            bottom: widget.size.height * 0.02,
            top: widget.size.height * 0.02,
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Color(0xff7c2824), width: 2),
            ),
            child: widget.isPreviewmode
                ? _buildExperienceLogoAvatar(
                    index: index,
                    logoPath: experience['companyLogo'] as String?,
                    radius: 40,
                    iconSize: 24,
                  )
                : _buildExperienceLogoAvatar(
                    index: index,
                    logoPath: experience['companyLogo'] as String?,
                    radius: 40,
                    iconSize: 24,
                  ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            left: widget.size.width * 0.06,
            right: widget.size.width * 0.06,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      experience['company'] ?? '',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        color: Color(0xff7c2824),
                        fontSize: 20,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: widget.size.height * 0.01),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        experience['role'] ?? '',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xff7c2824),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Text(
                    experience['duration'] ?? '',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xff7c2824),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: widget.size.width * 0.07,
                        top: widget.size.height * 0.02,
                      ),
                      child: Text(
                        experience['description'] ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'opensans',
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: widget.size.height * 0.02),
              if (hasCompanyWebsite)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: widget.size.height * 0.02,
                        top: widget.size.height * 0.02,
                      ),
                      child: Container(
                        height: 30,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Color(0xffFDEDCD),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Center(
                          child: InkWell(
                            onTap: () {
                              launchUrl(Uri.parse(companyWebsite));
                            },
                            child: Text(
                              'View =>',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                                color: Color(0xff7c2824),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KabeerExperienceProvider>(
      builder: (context, provider, child) {
        final experiences = provider.experienceList;

        return Column(
          children: [
            // Header Section
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.04),
              child: Container(
                key: widget.experienceKey,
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
                  padding: EdgeInsets.only(top: widget.size.height * 0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.workspaces_outline,
                        size: 40,
                        color: Color(0xff7c2824),
                      ),
                      SizedBox(width: widget.size.width * 0.03),
                      Text(
                        "Experience",
                        style: TextStyle(
                          color: Color(0xff7c2824),
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          fontSize: widget.size.width >= 826 ? 30 : 26,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Experience Cards Container
            Container(
              width: widget.size.width >= 826
                  ? widget.size.width * 0.95
                  : double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(widget.size.width * 0.05),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xff7c2824).withOpacity(0.8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: widget.size.height * 0.04,
                    ),
                    child: Column(
                      children: List.generate(experiences.length, (index) {
                        return _buildExperienceCard(index, experiences[index]);
                      }),
                    ),
                  ),
                ),
              ),
            ),

            // Add Button
            if (!widget.isPreviewmode)
              Padding(
                padding: EdgeInsets.only(
                  top: widget.size.height * 0.02,
                  right: widget.size.width * 0.05,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: _showAddDialog,
                      tooltip: "Add Experience",
                      backgroundColor: Color(0xffFF6500),
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
            SizedBox(height: widget.size.height * 0.05),
          ],
        );
      },
    );
  }
}
