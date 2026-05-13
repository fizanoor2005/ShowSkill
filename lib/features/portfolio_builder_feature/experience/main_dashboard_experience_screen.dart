import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

final RegExp _dashboardCompanyReg = RegExp(r'^[A-Za-z0-9 .,&()/-]{2,100}$');
final RegExp _dashboardRoleReg = RegExp(r'^[A-Za-z0-9 .,&()/-]{2,100}$');

class MainDashboardExperienceScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const MainDashboardExperienceScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<MainDashboardExperienceScreen> createState() =>
      _MainDashboardExperienceScreenState();
}

class _MainDashboardExperienceScreenState
    extends State<MainDashboardExperienceScreen> {
  bool _didInitialize = false;
  List<Map<String, String>> _experienceList = [];

  void _notifyChanged() {
    final payload = _experienceList
        .map(
          (experience) => {
            'company': experience['company'] ?? '',
            'role': experience['role'] ?? '',
            'duration': experience['duration'] ?? '',
            'description': experience['description'] ?? '',
          },
        )
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onChanged?.call(payload);
    });
  }

  @override
  void didUpdateWidget(covariant MainDashboardExperienceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData) {
      _didInitialize = false;
    }
  }

  void _initializeExperience() {
    if (_didInitialize) return;
    _experienceList = _extractInitialExperience();
    _didInitialize = true;
    _notifyChanged();
  }

  List<Map<String, String>> _defaultExperience() {
    return [
      {
        "company": "Devsinn Technologies",
        "role": "Flutter Developer",
        "duration": "March 2025 - Present",
        "description":
            "Developed cross-platform mobile apps using Flutter with Provider for state management. Designed clean, responsive UIs in collaboration with the design team. Integrated APIs to display and manage real-time data. Focused on creating fast, user-friendly apps for Android and iOS.",
      },
    ];
  }

  List<Map<String, String>> _extractInitialExperience() {
    if (widget.cvData?.isNotEmpty == true) {
      final rawExperience = widget.cvData![0]['experience'] as List?;
      if (rawExperience != null && rawExperience.isNotEmpty) {
        return rawExperience
            .where((exp) {
              if (exp is Map) {
                return (exp['company'] ?? '').toString().trim().isNotEmpty;
              }
              return false;
            })
            .map((exp) {
              return {
                'company': (exp['company'] ?? '').toString().trim(),
                'role': (exp['role'] ?? '').toString().trim(),
                'duration': (exp['duration'] ?? '').toString().trim(),
                'description': (exp['description'] ?? '').toString().trim(),
              };
            })
            .toList();
      }
      return [];
    }

    return _defaultExperience();
  }

  void _showExperienceDialog({int? index}) {
    final isEdit = index != null;
    final initial = isEdit ? _experienceList[index] : null;
    final companyController = TextEditingController(
      text: initial?['company'] ?? '',
    );
    final roleController = TextEditingController(text: initial?['role'] ?? '');
    final durationController = TextEditingController(
      text: initial?['duration'] ?? '',
    );
    final descriptionController = TextEditingController(
      text: initial?['description'] ?? '',
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            isEdit ? "Edit Experience" : "Add New Experience",
            style: const TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: companyController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[A-Za-z0-9 .,&()/\-]"),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Company Name ',
                              style: kFormLabelStyle,
                            ),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: const OutlineInputBorder(),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Company required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (trimmed.length > 100) {
                        return 'Too long (max 100 chars)';
                      }
                      if (!_dashboardCompanyReg.hasMatch(trimmed)) {
                        return 'Invalid characters in company name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: roleController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[A-Za-z0-9 .,&()/\-]"),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Role/Position ',
                              style: kFormLabelStyle,
                            ),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: const OutlineInputBorder(),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Role required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (trimmed.length > 100) {
                        return 'Too long (max 100 chars)';
                      }
                      if (!_dashboardRoleReg.hasMatch(trimmed)) {
                        return 'Invalid characters in role';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: durationController,
                    decoration: const InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: 'Duration',
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      hintText: 'March 2025 - Present',
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Duration required';
                      }
                      if (value.trim().length > 100) {
                        return 'Too long (max 100 chars)';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: descriptionController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Description ',
                              style: kFormLabelStyle,
                            ),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: const OutlineInputBorder(),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                    ),
                    maxLength: 600,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Description required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 20) {
                        return 'Too short (min 20 chars)';
                      }
                      if (trimmed.length > 600) {
                        return 'Too long (max 600 chars)';
                      }
                      if (trimmed.contains('<') || trimmed.contains('>')) {
                        return 'Invalid characters in description';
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
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFF6500),
              ),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final updatedExperience = {
                    'company': companyController.text.trim(),
                    'role': roleController.text.trim(),
                    'duration': durationController.text.trim(),
                    'description': descriptionController.text.trim(),
                  };

                  setState(() {
                    if (isEdit) {
                      _experienceList[index] = updatedExperience;
                    } else {
                      _experienceList.add(updatedExperience);
                    }
                  });
                  _notifyChanged();
                  Navigator.of(context).pop();
                }
              },
              child: Text(
                isEdit ? "Save" : "Add",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteExperience(int index) {
    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Delete Experience",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: const Text(
            "Are you sure you want to delete this experience entry?",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  _experienceList.removeAt(index);
                });
                _notifyChanged();
                Navigator.of(context).pop();
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _cardWidth(double width) {
    if (width < 500) return width * 0.9;
    if (width < 900) return width * 0.45;
    return width * 0.3;
  }

  @override
  Widget build(BuildContext context) {
    _initializeExperience();

    final size = MediaQuery.of(context).size;
    final isPreviewMode = widget.cvData == null || widget.forcePreviewMode;
    final sectionVerticalPadding = size.width < 172 ? 10.0 : 16.0;

    return SingleChildScrollView(
      child: Container(
        color: AppColors.white,
        child: Column(
          children: [
            SizedBox(height: sectionVerticalPadding),
            CustomTextAlart(
              "Experience",
              textAlign: TextAlign.center,
              style: AppTextStyles.HeadingStyle(
                color: AppColors.black,
                fontsize: size.width < 500 ? 30.0 : 40.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20.0),
            if (_experienceList.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Text(
                  isPreviewMode
                      ? 'No experience available'
                      : 'No experience added yet',
                  style: AppTextStyles.HeadingStyle(
                    color: Colors.grey,
                    fontsize: 18,
                  ),
                ),
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 18,
                runSpacing: 18,
                children: List.generate(_experienceList.length, (index) {
                  final item = _experienceList[index];
                  final company = item['company'] ?? '';
                  final role = item['role'] ?? '';
                  final duration = item['duration'] ?? '';
                  final description = item['description'] ?? '';

                  return SizedBox(
                    width: _cardWidth(size.width),
                    child: Stack(
                      children: [
                        Card(
                          clipBehavior: Clip.antiAlias,
                          margin: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.0),
                            side: const BorderSide(
                              color: Color(0x26FF6500),
                              width: 1.1,
                            ),
                          ),
                          elevation: 2,
                          shadowColor: Colors.black.withOpacity(0.12),
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0xffFFFFFF), Color(0xffFFF8F3)],
                              ),
                            ),
                            padding: const EdgeInsets.fromLTRB(16, 26, 16, 26),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 24.0,
                                      backgroundColor: AppColors.Theme,
                                      child: Text(
                                        company.isNotEmpty ? company[0] : "E",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 19.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: CustomTextAlart(
                                        company,
                                        style: AppTextStyles.headerTextStyle(
                                          color: AppColors.Theme,
                                          fontWeight: FontWeight.bold,
                                          fontsize: size.width < 500
                                              ? (size.width < 296 ? 16.0 : 18.0)
                                              : 21.0,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12.0),
                                CustomTextAlart(
                                  role,
                                  style: AppTextStyles.simpletextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w600,
                                    fontsize: size.width < 500
                                        ? (size.width < 296 ? 13.0 : 15.0)
                                        : 17.0,
                                  ),
                                ),
                                const SizedBox(height: 6.0),
                                if (duration.isNotEmpty)
                                  Wrap(
                                    spacing: 6,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.calendar_month_rounded,
                                        size: 14,
                                        color: Color(0xffFF6500),
                                      ),
                                      CustomTextAlart(
                                        duration,
                                        style: AppTextStyles.monteseratStyle(
                                          color: AppColors.Theme,
                                          fontsize: size.width < 500
                                              ? 12.0
                                              : 14.0,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                const SizedBox(height: 10.0),
                                if (description.isNotEmpty)
                                  CustomTextAlart(
                                    description,
                                    style: AppTextStyles.monteseratStyle(
                                      color: Colors.black87,
                                      fontsize: size.width < 500
                                          ? (size.width < 296 ? 11.0 : 12.5)
                                          : 13.5,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        if (!isPreviewMode)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints.tightFor(
                                    width: 28,
                                    height: 28,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () =>
                                      _showExperienceDialog(index: index),
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Color(0xffFF6500),
                                    size: 16,
                                  ),
                                  tooltip: "Edit",
                                ),
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints.tightFor(
                                    width: 28,
                                    height: 28,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () => _deleteExperience(index),
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                    size: 16,
                                  ),
                                  tooltip: "Delete",
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ),
            if (!isPreviewMode) ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(right: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () => _showExperienceDialog(),
                      tooltip: "Add Experience",
                      backgroundColor: const Color(0xffFF6500),
                      child: const Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
            SizedBox(height: sectionVerticalPadding),
          ],
        ),
      ),
    );
  }
}
