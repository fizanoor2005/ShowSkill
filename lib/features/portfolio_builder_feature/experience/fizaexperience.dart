import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/fizaexperience_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb, mapEquals;
import 'package:image_picker/image_picker.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/image_actions_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';
import 'package:showskill/features/shared/cropper_widget.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_media_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:async';
import 'package:intl/intl.dart';

// Validation regexes
// Name/short fields: allow letters and common punctuation, disallow digits
final RegExp _expNameReg = RegExp(
  r"^[\p{L}\s\.,'&()\-/]{1,200}$",
  unicode: true,
);
final RegExp _expShortReg = RegExp(
  r"^[\p{L}\s\.,'()\-/]{1,100}$",
  unicode: true,
);
// Duration format: "March 2007 - June 2019" or "March 2007 - Present"
final RegExp _durationReg = RegExp(
  r'^[A-Za-z]+ \d{4} - (?:[A-Za-z]+ \d{4}|Present)$',
);
// Recommended specific validators
final RegExp _companyReg = RegExp(r'^[A-Za-z0-9 .,&]{2,100}$');
final RegExp _roleReg = RegExp(r'^[A-Za-z0-9 .,&()\-]{2,100}$');
final RegExp _expAboutReg = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,600}$');

class FizaExperienceSection extends StatefulWidget {
  final Size size;
  final GlobalKey experienceKey;
  final List<Map<String, dynamic>> experienceList;
  final bool isPreviewmode;

  const FizaExperienceSection({
    super.key,
    required this.size,
    required this.experienceKey,
    required this.experienceList,
    this.isPreviewmode = false,
  });

  @override
  State<FizaExperienceSection> createState() => _FizaExperienceSectionState();
}

class _FizaExperienceSectionState extends State<FizaExperienceSection> {
  final ImagePicker _picker = ImagePicker();
  final Map<int, Uint8List?> _webImages = {};
  final Map<int, File?> _mobileImages = {};
  int? _currentEditIndex;

  @override
  void initState() {
    super.initState();
    // Initialize the global/root provider so edits are visible to snapshot builder
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        Provider.of<FizaExperienceProvider>(
          context,
          listen: false,
        ).initializeExperience(widget.experienceList);
      } catch (_) {}
    });
  }

  @override
  void didUpdateWidget(covariant FizaExperienceSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_experienceListsEqual(oldWidget.experienceList, widget.experienceList)) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      try {
        Provider.of<FizaExperienceProvider>(
          context,
          listen: false,
        ).initializeExperience(widget.experienceList);
      } catch (_) {}
    });
  }

  bool _experienceListsEqual(
    List<Map<String, dynamic>> left,
    List<Map<String, dynamic>> right,
  ) {
    if (left.length != right.length) {
      return false;
    }

    for (var index = 0; index < left.length; index++) {
      if (!mapEquals(left[index], right[index])) {
        return false;
      }
    }

    return true;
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

  Future<void> _pickImage() async {
    if (widget.isPreviewmode) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (kIsWeb) {
        final bytes = await image.readAsBytes();
        setState(() {
          _webImages[_currentEditIndex ?? -1] = bytes;
        });
      } else {
        setState(() {
          _mobileImages[_currentEditIndex ?? -1] = File(image.path);
        });
      }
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

    // Use shared media util which supports data: URLs, remote URLs and assets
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

  String? _getImagePath() {
    if (kIsWeb) {
      final bytes = _currentEditIndex != null
          ? _webImages[_currentEditIndex]
          : _webImages[-1];
      return bytes != null
          ? 'web_image_${DateTime.now().millisecondsSinceEpoch}'
          : null;
    } else {
      final file = _currentEditIndex != null
          ? _mobileImages[_currentEditIndex]
          : _mobileImages[-1];
      return file?.path;
    }
  }

  String? _getSelectedImageSource() {
    if (kIsWeb) {
      final bytes = _currentEditIndex != null
          ? _webImages[_currentEditIndex]
          : _webImages[-1];
      if (bytes != null) {
        final mime = PortfolioMediaUtils.detectMimeType(
          'image.jpg',
          fallback: 'image/jpeg',
        );
        return PortfolioMediaUtils.bytesToDataUrl(bytes, mimeType: mime);
      }
      return null;
    } else {
      final file = _currentEditIndex != null
          ? _mobileImages[_currentEditIndex]
          : _mobileImages[-1];
      return file?.path;
    }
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
                              pickFromGallery: _pickImageFromGallery,
                              takePhoto: _takePhotoWithCamera,
                              cropImage: _cropCurrentImage,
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
                              pickFromGallery: _pickImageFromGallery,
                              takePhoto: _takePhotoWithCamera,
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

                      // Description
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

                      // Website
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
                      final rawImagePath = _getSelectedImageSource() ?? '';
                      String imagePathToStore = rawImagePath;
                      if (!kIsWeb && rawImagePath.isNotEmpty) {
                        try {
                          final file =
                              _mobileImages[_currentEditIndex ?? -1] ??
                              File(rawImagePath);
                          if (file != null && file.existsSync()) {
                            final bytes = await file.readAsBytes();
                            final mime = PortfolioMediaUtils.detectMimeType(
                              file.path,
                              fallback: 'image/jpeg',
                            );
                            imagePathToStore =
                                PortfolioMediaUtils.bytesToDataUrl(
                                  bytes,
                                  mimeType: mime,
                                );
                          }
                        } catch (_) {}
                      }

                      Provider.of<FizaExperienceProvider>(
                        context,
                        listen: false,
                      ).addExperience(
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
    final experiences = Provider.of<FizaExperienceProvider>(
      context,
      listen: false,
    ).experienceList;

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
                              pickFromGallery: _pickImageFromGallery,
                              takePhoto: _takePhotoWithCamera,
                              cropImage: _cropCurrentImage,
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
                              pickFromGallery: _pickImageFromGallery,
                              takePhoto: _takePhotoWithCamera,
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
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final rawImagePath =
                          _getSelectedImageSource() ??
                          experiences[index]['companyLogo'];
                      String imagePathToStore = rawImagePath ?? '';
                      if (!kIsWeb &&
                          (rawImagePath != null && rawImagePath.isNotEmpty)) {
                        try {
                          final file =
                              _mobileImages[_currentEditIndex ?? -1] ??
                              File(rawImagePath);
                          if (file != null && file.existsSync()) {
                            final bytes = file.readAsBytesSync();
                            final mime = PortfolioMediaUtils.detectMimeType(
                              file.path,
                              fallback: 'image/jpeg',
                            );
                            imagePathToStore =
                                PortfolioMediaUtils.bytesToDataUrl(
                                  bytes,
                                  mimeType: mime,
                                );
                          }
                        } catch (_) {}
                      }

                      Provider.of<FizaExperienceProvider>(
                        context,
                        listen: false,
                      ).editExperience(
                        index,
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
                Provider.of<FizaExperienceProvider>(
                  context,
                  listen: false,
                ).deleteExperience(index);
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
    return Stack(
      children: [
        Container(
          width: widget.size.width >= 768
              ? widget.size.width * 0.60
              : widget.size.width * 0.88,
          margin: EdgeInsets.only(bottom: 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: Colors.white,
            border: Border.all(color: Color(0xFF344C36)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 3,
                blurRadius: 2,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: widget.size.width >= 768
              ? Row(
                  children: [
                    SizedBox(
                      width: widget.size.width * 0.20,
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: widget.size.height * 0.05,
                          bottom: widget.size.height * 0.05,
                          left: widget.size.width * 0.02,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildExperienceLogoAvatar(
                              index: index,
                              logoPath: experience['companyLogo'] as String?,
                              radius: 60,
                              iconSize: 48,
                            ),
                            SizedBox(height: 20),
                            InkWell(
                              onTap:
                                  experience['companyWebsite'] != null &&
                                      experience['companyWebsite']!.isNotEmpty
                                  ? () async {
                                      final url = Uri.parse(
                                        experience['companyWebsite']!,
                                      );
                                      if (await canLaunchUrl(url)) {
                                        await launchUrl(url);
                                      }
                                    }
                                  : null,
                              child: Tooltip(
                                message:
                                    experience['companyWebsite'] != null &&
                                        experience['companyWebsite']!.isNotEmpty
                                    ? "View Company Website"
                                    : "No website available",
                                child: Column(
                                  children: [
                                    Text(
                                      experience['company']!,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color:
                                            experience['companyWebsite'] !=
                                                    null &&
                                                experience['companyWebsite']!
                                                    .isNotEmpty
                                            ? Colors.blue
                                            : Color(0xFF344C36),
                                        fontFamily: "font1",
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
                    SizedBox(
                      width: widget.size.width * 0.35,
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: widget.size.height * 0.05,
                          bottom: widget.size.height * 0.05,
                          left: widget.size.width * 0.02,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                experience['role']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Color(0xFFFAAD1A),
                                  fontFamily: "font1",
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                experience['duration']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Color(0xFFFAAD1A),
                                  fontFamily: "font1",
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                top: widget.size.height * 0.02,
                              ),
                              child: Align(
                                alignment: Alignment.topLeft,

                                child: Text(
                                  experience['description']!,
                                  style: TextStyle(
                                    color: Color(0xFF344C36),
                                    fontFamily: "font1",
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: widget.size.height * 0.04,
                        ),
                        child: _buildExperienceLogoAvatar(
                          index: index,
                          logoPath: experience['companyLogo'] as String?,
                          radius: 60,
                          iconSize: 48,
                        ),
                      ),
                      SizedBox(height: 20),
                      InkWell(
                        onTap:
                            experience['companyWebsite'] != null &&
                                experience['companyWebsite']!.isNotEmpty
                            ? () async {
                                final url = Uri.parse(
                                  experience['companyWebsite']!,
                                );
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              }
                            : null,
                        child: Tooltip(
                          message:
                              experience['companyWebsite'] != null &&
                                  experience['companyWebsite']!.isNotEmpty
                              ? "View Company Website"
                              : "No website available",
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: widget.size.width * 0.04,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  experience['company']!,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color:
                                        experience['companyWebsite'] != null &&
                                            experience['companyWebsite']!
                                                .isNotEmpty
                                        ? Colors.blue
                                        : Color(0xFF344C36),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: widget.size.width * 0.05,
                          right: widget.size.width * 0.05,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 20),
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                experience['role']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Color(0xFFFAAD1A),
                                  fontFamily: "font1",
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                experience['duration']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Color(0xFFFAAD1A),
                                  fontFamily: "font1",
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                right: widget.size.width * 0.05,
                                top: widget.size.height * 0.02,
                              ),
                              child: Align(
                                alignment: Alignment.topLeft,

                                child: Text(
                                  experience['description']!,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: "font1",
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: widget.size.height * 0.04),
                    ],
                  ),
                ),
        ),

        if (!widget.isPreviewmode)
          Positioned(
            top: 10,
            right: 10,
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

  @override
  Widget build(BuildContext context) {
    return Consumer<FizaExperienceProvider>(
      builder: (context, provider, child) {
        final experiences = provider.experienceList;

        return Padding(
          padding: EdgeInsets.only(top: 0),
          child: Container(
            color: Colors.grey[200],
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: widget.size.height * 0.05,
                    bottom: widget.size.height * 0.05,
                  ),
                  child: Container(
                    key: widget.experienceKey,
                    color: Colors.grey[200],
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.work, size: 60, color: Color(0xFF344C36)),
                        Text(
                          " Experience ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 40,
                            color: Color(0xFF344C36),
                            fontFamily: "font",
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
                  ),
                  child: Column(
                    children: List.generate(experiences.length, (index) {
                      return _buildExperienceCard(index, experiences[index]);
                    }),
                  ),
                ),
                SizedBox(height: widget.size.height * 0.00),
                if (!widget.isPreviewmode)
                  Padding(
                    padding: EdgeInsets.only(right: widget.size.width * 0.05),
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
            ),
          ),
        );
      },
    );
  }
}
