import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_education_card.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

final RegExp _dashboardEducationLevelReg = RegExp(
  r'^[A-Za-z0-9 .,&()-]{2,100}$',
);
final RegExp _dashboardEducationInstituteReg = RegExp(
  r'^[A-Za-z0-9 ,.&()-]{2,150}$',
);

class MainDashboardEducationScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const MainDashboardEducationScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<MainDashboardEducationScreen> createState() =>
      _MainDashboardEducationScreenState();
}

class _MainDashboardEducationScreenState
    extends State<MainDashboardEducationScreen> {
  bool _didInitialize = false;
  List<Map<String, String>> _educationList = [];

  void _notifyChanged() {
    final payload = _educationList
        .map(
          (education) => {
            'title': education['title'] ?? '',
            'school': education['school'] ?? '',
            'year': education['year'] ?? '',
          },
        )
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onChanged?.call(payload);
    });
  }

  @override
  void didUpdateWidget(covariant MainDashboardEducationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData) {
      _didInitialize = false;
    }
  }

  void _initializeEducation() {
    if (_didInitialize) return;
    _educationList = _extractInitialEducation();
    _didInitialize = true;
    _notifyChanged();
  }

  List<Map<String, String>> _defaultEducation() {
    return [
      {
        "title": "Matric",
        "school": "Govt Girls High School Lahore",
        "year": "2020-2022 | Completed",
      },
      {
        "title": "F.Sc Pre Medical",
        "school": "Govt Graduate College Samanabad Lahore",
        "year": "2022-2024 | Completed",
      },
      {
        "title": "BS Microbiology",
        "school": "University of Veterinary and Animal Sciences (UVAS), Lahore",
        "year": "2025 - Present | Ongoing",
      },
    ];
  }

  List<Map<String, String>> _extractInitialEducation() {
    if (widget.cvData?.isNotEmpty == true) {
      final educationSection = widget.cvData![0]['education_section'] as Map?;
      if (educationSection != null &&
          educationSection['education_list'] != null) {
        final rawEducation = educationSection['education_list'] as List?;
        if (rawEducation != null && rawEducation.isNotEmpty) {
          return rawEducation
              .where((edu) {
                if (edu is Map) {
                  final title = (edu['level'] ?? edu['title'] ?? '')
                      .toString()
                      .trim();
                  return title.isNotEmpty;
                }
                return false;
              })
              .map((edu) {
                return {
                  "title": (edu['level'] ?? edu['title'] ?? '')
                      .toString()
                      .trim(),
                  "school": (edu['institution'] ?? edu['school'] ?? '')
                      .toString()
                      .trim(),
                  "year": (edu['years'] ?? edu['year'] ?? '').toString().trim(),
                };
              })
              .toList();
        }
      }
      return [];
    }

    return _defaultEducation();
  }

  double _cardWidth(double width) {
    if (width < 500) return width * 0.9;
    if (width < 900) return width * 0.45;
    return width * 0.3;
  }

  void _showEducationDialog({int? index}) {
    final isEdit = index != null;
    final initial = isEdit ? _educationList[index] : null;
    final titleController = TextEditingController(
      text: initial?['title'] ?? '',
    );
    final schoolController = TextEditingController(
      text: initial?['school'] ?? '',
    );
    final yearController = TextEditingController(text: initial?['year'] ?? '');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            isEdit ? "Edit Education" : "Add New Education",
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
                    controller: titleController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[A-Za-z0-9 .,&()\-]"),
                      ),
                    ],
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Degree / Level ',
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
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Level required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (trimmed.length > 100) {
                        return 'Too long (max 100 chars)';
                      }
                      if (!_dashboardEducationLevelReg.hasMatch(trimmed)) {
                        return 'Invalid characters in degree name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: yearController,
                    style: const TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: 'Years',
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      hintText: '2022-2024 | Completed',
                    ),
                    maxLength: 60,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Years required';
                      }
                      if (value.trim().length > 60) {
                        return 'Too long (max 60 chars)';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: schoolController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[A-Za-z0-9 ,.&()\-]"),
                      ),
                    ],
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Institution ',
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
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 150,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Institution required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (trimmed.length > 150) {
                        return 'Too long (max 150 chars)';
                      }
                      if (!_dashboardEducationInstituteReg.hasMatch(trimmed)) {
                        return 'Invalid characters in institution name';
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
                  final updatedEducation = {
                    'title': titleController.text.trim(),
                    'school': schoolController.text.trim(),
                    'year': yearController.text.trim(),
                  };

                  setState(() {
                    if (isEdit) {
                      _educationList[index] = updatedEducation;
                    } else {
                      _educationList.add(updatedEducation);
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

  void _deleteEducation(int index) {
    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Delete Education",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: const Text(
            "Are you sure you want to delete this education entry?",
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
                  _educationList.removeAt(index);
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

  @override
  Widget build(BuildContext context) {
    _initializeEducation();

    final size = MediaQuery.of(context).size;
    final isPreviewMode = widget.cvData == null || widget.forcePreviewMode;
    final sectionVerticalPadding = size.width < 172 ? 10.0 : 16.0;

    return SingleChildScrollView(
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: sectionVerticalPadding),
            Wrap(
              children: [
                Icon(
                  Icons.school,
                  size: size.width < 220 ? 35.0 : 50.0,
                  color: AppColors.light,
                ),
                SizedBox(width: size.width < 220 ? 5.0 : 10.0),
                CustomTextAlart(
                  "Education",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.HeadingStyle(
                    color: AppColors.black,
                    fontsize: size.width < 500
                        ? size.width < 220
                              ? 25.0
                              : 30.0
                        : 50.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: size.width < 217 ? 10.0 : 20.0),
            CustomTextAlart(
              "Education is the foundation that builds the path to endless possibilities.",
              textAlign: TextAlign.center,
              style: AppTextStyles.HeadingStyle(
                color: AppColors.light,
                fontWeight: FontWeight.w400,
                fontsize: size.width < 500 ? 16.0 : 20.0,
              ),
            ),
            SizedBox(height: size.width < 217 ? 10.0 : 20.0),
            if (_educationList.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Text(
                  isPreviewMode
                      ? 'No education available'
                      : 'No education added yet',
                  style: AppTextStyles.HeadingStyle(
                    color: Colors.grey,
                    fontsize: 18,
                  ),
                ),
              )
            else
              Align(
                alignment: Alignment.center,
                child: Wrap(
                  spacing: 20.0,
                  runSpacing: 20.0,
                  alignment: WrapAlignment.center,
                  children: List.generate(_educationList.length, (index) {
                    final item = _educationList[index];
                    return Stack(
                      children: [
                        SizedBox(
                          width: _cardWidth(size.width),
                          child: CustomEducationCard(
                            title: item["title"] ?? '',
                            school: item["school"] ?? '',
                            year: item["year"] ?? '',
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
                                      _showEducationDialog(index: index),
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
                                  onPressed: () => _deleteEducation(index),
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
                    );
                  }),
                ),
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
                      onPressed: () => _showEducationDialog(),
                      tooltip: "Add Education",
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
