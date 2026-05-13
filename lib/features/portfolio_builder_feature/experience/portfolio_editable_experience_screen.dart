import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/models/fizaexperience_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

final RegExp _portfolioCompanyReg = RegExp(r'^[A-Za-z0-9 .,&()/-]{2,100}$');
final RegExp _portfolioRoleReg = RegExp(r'^[A-Za-z0-9 .,&()/-]{2,100}$');

class PortfolioEditableExperienceScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final List<Map<String, String>>? experienceData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const PortfolioEditableExperienceScreen({
    super.key,
    this.cvData,
    this.experienceData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<PortfolioEditableExperienceScreen> createState() =>
      _PortfolioEditableExperienceScreenState();
}

class _PortfolioEditableExperienceScreenState
    extends State<PortfolioEditableExperienceScreen> {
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
  void didUpdateWidget(covariant PortfolioEditableExperienceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData ||
        oldWidget.experienceData != widget.experienceData) {
      _didInitialize = false;
    }
  }

  void _initializeExperience() {
    if (_didInitialize) return;
    _experienceList = _extractInitialExperience();
    _didInitialize = true;
    // Sync initial list to provider
    try {
      final provider = Provider.of<FizaExperienceProvider>(context, listen: false);
      provider.initializeExperience(_experienceList);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to initialize experience provider: $e')),
        );
      }
    }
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
    if (widget.experienceData != null) {
      return widget.experienceData!
          .where((exp) => (exp['company'] ?? '').trim().isNotEmpty)
          .map((exp) => Map<String, String>.from(exp))
          .toList();
    }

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
                      if (trimmed.length < 2) return 'Too short (min 2 chars)';
                      if (trimmed.length > 100)
                        return 'Too long (max 100 chars)';
                      if (!_portfolioCompanyReg.hasMatch(trimmed)) {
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
                      if (trimmed.length < 2) return 'Too short (min 2 chars)';
                      if (trimmed.length > 100)
                        return 'Too long (max 100 chars)';
                      if (!_portfolioRoleReg.hasMatch(trimmed)) {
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
                  try {
                    final provider = Provider.of<FizaExperienceProvider>(context, listen: false);
                    if (isEdit) {
                      provider.editExperience(index, updatedExperience['company'] ?? '', updatedExperience['role'] ?? '', updatedExperience['duration'] ?? '', updatedExperience['description'] ?? '', '', '');
                    } else {
                      provider.addExperience(updatedExperience['company'] ?? '', updatedExperience['role'] ?? '', updatedExperience['duration'] ?? '', updatedExperience['description'] ?? '', '', '');
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to save experience: $e')),
                      );
                    }
                  }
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
                try {
                  final provider = Provider.of<FizaExperienceProvider>(context, listen: false);
                  provider.deleteExperience(index);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to delete experience: $e')),
                    );
                  }
                }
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
    _initializeExperience();
    final size = MediaQuery.of(context).size;
    final isPreviewMode = widget.cvData == null || widget.forcePreviewMode;
    final isMobile = size.width < 500;

    double cardWidth(double width) {
      if (width < 500) return width * 0.9;
      if (width < 900) return width * 0.45;
      return width * 0.3;
    }

    return SingleChildScrollView(
      child: Container(
        width: size.width,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 14 : 22,
          vertical: isMobile ? 24 : 32,
        ),
        decoration: const BoxDecoration(color: Color(0xffF6FAFF)),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: const Color(0xffD7E4F8)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff002057).withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  const Icon(
                    Icons.work_history_rounded,
                    color: Color(0xff0066CC),
                    size: 24,
                  ),
                  CustomTextAlart(
                    "Experience",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.HeadingStyle(
                      color: AppColors.black,
                      fontsize: size.width < 500 ? 32.0 : 42.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Professional roles and real-world contributions",
              style: TextStyle(
                color: Color(0xff5A6F91),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20.0),
            if (_experienceList.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 22,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xffD7E4F8)),
                ),
                child: Text(
                  isPreviewMode
                      ? 'No experience available'
                      : 'No experience added yet',
                  style: const TextStyle(
                    color: Color(0xff556987),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: isMobile ? 12 : 18,
                runSpacing: isMobile ? 12 : 18,
                children: List.generate(_experienceList.length, (index) {
                  final item = _experienceList[index];
                  final company = item['company'] ?? '';
                  final role = item['role'] ?? '';
                  final duration = item['duration'] ?? '';
                  final description = item['description'] ?? '';

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: SizedBox(
                      width: cardWidth(size.width),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xffFFFFFF), Color(0xffEDF5FF)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14.0),
                              border: Border.all(
                                color: const Color(0xffBFD9F8),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xff002057,
                                  ).withOpacity(0.12),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end
                                ,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                            radius: 23.0,
                                            backgroundColor: AppColors.Theme,
                                            child: Text(
                                              company.isNotEmpty
                                                  ? company[0]
                                                  : "E",
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 20.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: CustomTextAlart(
                                              company,
                                              style:
                                                  AppTextStyles.headerTextStyle(
                                                    color: AppColors.Theme,
                                                    fontWeight: FontWeight.bold,
                                                    fontsize: size.width < 500
                                                        ? (size.width < 296
                                                          ? 17.0
                                                          : 20.0)
                                                        : 22.0,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10.0),
                                      CustomTextAlart(
                                        role,
                                        style: AppTextStyles.simpletextStyle(
                                          color: AppColors.black,
                                          fontWeight: FontWeight.w600,
                                          fontsize: size.width < 500
                                              ? (size.width < 296 ? 15.0 : 17.0)
                                              : 19.0,
                                        ),
                                      ),
                                      if (duration.isNotEmpty) ...[
                                        const SizedBox(height: 8.0),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(
                                              0xffFF6500,
                                            ).withOpacity(0.12),
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                          ),
                                          child: Wrap(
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
                                                style:
                                                    AppTextStyles.monteseratStyle(
                                                      color: const Color(
                                                        0xff9B3F00,
                                                      ),
                                                      fontsize: 14.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                      if (description.isNotEmpty) ...[
                                        const SizedBox(height: 12.0),
                                        CustomTextAlart(
                                          description,
                                          style: AppTextStyles.monteseratStyle(
                                            color: const Color(0xff2F415C),
                                            fontsize: size.width < 500
                                                ? (size.width < 296
                                                      ? 13.0
                                                      : 15.0)
                                                : 16.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        ),
                                      ],
                                    ],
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
                    ),
                  );
                }),
              ),
            if (!isPreviewMode) ...[
              const SizedBox(height: 24),
              Row(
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
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
