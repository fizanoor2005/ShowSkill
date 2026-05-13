import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/models/fizaeducation_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

final RegExp _portfolioEducationLevelReg = RegExp(
  r'^[A-Za-z0-9 .,&()-]{2,100}$',
);
final RegExp _portfolioEducationInstituteReg = RegExp(
  r'^[A-Za-z0-9 ,.&()-]{2,150}$',
);

class PortfolioEditableEducationScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? educationData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const PortfolioEditableEducationScreen({
    super.key,
    this.educationData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<PortfolioEditableEducationScreen> createState() =>
      _PortfolioEditableEducationScreenState();
}

class _PortfolioEditableEducationScreenState
    extends State<PortfolioEditableEducationScreen> {
  bool _didInitialize = false;
  List<Map<String, String>> _educationList = [];

  void _notifyChanged() {
    final payload = _educationList
        .map(
          (education) => {
            'level': education['level'] ?? '',
            'institution': education['institution'] ?? '',
            'years': education['years'] ?? '',
          },
        )
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onChanged?.call(payload);
    });
  }

  @override
  void didUpdateWidget(covariant PortfolioEditableEducationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.educationData != widget.educationData) {
      _didInitialize = false;
    }
  }

  void _initializeEducation() {
    if (_didInitialize) return;
    _educationList = (widget.educationData ?? [])
        .map(
          (edu) => {
            'level': (edu['level'] ?? edu['title'] ?? '').toString().trim(),
            'institution': (edu['institution'] ?? edu['school'] ?? '')
                .toString()
                .trim(),
            'years': (edu['years'] ?? edu['year'] ?? '').toString().trim(),
          },
        )
        .where((edu) => (edu['level'] ?? '').isNotEmpty)
        .toList();
    _didInitialize = true;
    // Sync initial list into provider
    try {
      final provider = Provider.of<FizaEducationProvider>(context, listen: false);
      provider.initializeEducation(_educationList);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to initialize education provider: $e')),
        );
      }
    }
    _notifyChanged();
  }

  Future<void> _selectEducationDuration(
    TextEditingController controller,
  ) async {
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
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xffFF6500),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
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
      final formatted =
          '${DateFormat('MMMM yyyy').format(picked.start)} - ${DateFormat('MMMM yyyy').format(picked.end)}';
      controller.text = formatted;
    }
  }

  void _showEducationDialog({int? index}) {
    final isEdit = index != null;
    final initial = isEdit ? _educationList[index] : null;
    final levelController = TextEditingController(
      text: initial?['level'] ?? '',
    );
    final institutionController = TextEditingController(
      text: initial?['institution'] ?? '',
    );
    final yearsController = TextEditingController(
      text: initial?['years'] ?? '',
    );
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
                    controller: levelController,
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
                      if (trimmed.length < 2) return 'Too short (min 2 chars)';
                      if (trimmed.length > 100)
                        return 'Too long (max 100 chars)';
                      if (!_portfolioEducationLevelReg.hasMatch(trimmed)) {
                        return 'Invalid characters in degree name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: yearsController,
                    readOnly: true,
                    onTap: () =>
                        _selectEducationDuration(yearsController),
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Years",
                      labelStyle: kFormLabelStyle,
                      suffixIcon: IconButton(
                        icon: const Icon(
                          Icons.calendar_month,
                          color: Color(0xffFF6500),
                          size: 18,
                        ),
                        onPressed: () =>
                            _selectEducationDuration(yearsController),
                      ),
                      border: const OutlineInputBorder(),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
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
                    controller: institutionController,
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
                      if (trimmed.length < 2) return 'Too short (min 2 chars)';
                      if (trimmed.length > 150)
                        return 'Too long (max 150 chars)';
                      if (!_portfolioEducationInstituteReg.hasMatch(trimmed)) {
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
                    'level': levelController.text.trim(),
                    'institution': institutionController.text.trim(),
                    'years': yearsController.text.trim(),
                  };
                  setState(() {
                      if (isEdit) {
                        _educationList[index] = updatedEducation;
                      } else {
                        _educationList.add(updatedEducation);
                      }
                    });
                    try {
                      final provider = Provider.of<FizaEducationProvider>(context, listen: false);
                      if (isEdit) {
                        provider.editEducation(index, updatedEducation['level'] ?? '', updatedEducation['years'] ?? '', updatedEducation['institution'] ?? '');
                      } else {
                        provider.addEducation(updatedEducation['level'] ?? '', updatedEducation['years'] ?? '', updatedEducation['institution'] ?? '');
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to save education: $e')),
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
                try {
                  final provider = Provider.of<FizaEducationProvider>(context, listen: false);
                  provider.deleteEducation(index);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to delete education: $e')),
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
    _initializeEducation();
    final isPreviewMode = widget.forcePreviewMode;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isMobile = width < 600;
        final itemCardWidth = isMobile
            ? width * 0.92
            : (width < 1000 ? 390.0 : 430.0);

        return Container(
          width: width,
          padding: EdgeInsets.symmetric(
            vertical: isMobile ? 28 : 38,
            horizontal: isMobile ? 14 : 24,
          ),
          color: const Color(0xffF4F8FF),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: const Color(0xffD8E6FA)),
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
                  runSpacing: 8,
                  children: const [
                    SizedBox(
                      width: 34,
                      height: 34,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Color(0x1A0066CC),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.school_rounded,
                          size: 20,
                          color: Color(0xff0066CC),
                        ),
                      ),
                    ),
                    CustomTextAlart(
                      "My",
                      style: TextStyle(
                        color: Color(0xff002057),
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    CustomTextAlart(
                      "Education",
                      style: TextStyle(
                        color: Color(0xff0066CC),
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Every milestone shaped my learning journey.",
                style: TextStyle(
                  color: Color(0xff5A6F91),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (_educationList.isEmpty)
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 24,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xffD7E4F8)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.auto_stories_outlined,
                          color: Color(0xff0066CC),
                          size: 30,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isPreviewMode
                              ? 'No education available'
                              : 'No education added yet',
                          style: const TextStyle(
                            color: Color(0xff556987),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                Center(
                  child: Wrap(
                    spacing: isMobile ? 12 : 18,
                    runSpacing: isMobile ? 12 : 18,
                    alignment: WrapAlignment.center,
                    children: List.generate(_educationList.length, (index) {
                      final edu = _educationList[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Stack(
                          children: [
                            SizedBox(
                              width: itemCardWidth,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xffFFFFFF),
                                      Color(0xffF7FBFF),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xffD7E4F8),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xff002057,
                                      ).withOpacity(0.10),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        14,
                                        12,
                                        14,
                                        12,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 36,
                                            height: 36,
                                            decoration: BoxDecoration(
                                              color: const Color(0x1A0066CC),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: const Icon(
                                              Icons.school_rounded,
                                              color: Color(0xff0066CC),
                                              size: 20,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomTextAlart(
                                                  edu['level'] ?? '',
                                                  style:
                                                      AppTextStyles.headerTextStyle(
                                                        color: const Color(
                                                          0xff002057,
                                                        ),
                                                        fontsize: isMobile
                                                            ? 19
                                                            : 21,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                ),
                                                const SizedBox(height: 6),
                                                CustomTextAlart(
                                                  edu['institution'] ?? '',
                                                  style:
                                                      AppTextStyles.simpletextStyle(
                                                        color: const Color(
                                                          0xff2D3D57,
                                                        ),
                                                        fontsize: isMobile
                                                            ? 15
                                                            : 16,
                                                      ),
                                                ),
                                                const SizedBox(height: 10),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 5,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                      0xffFF6500,
                                                    ).withOpacity(0.12),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xffFF6500,
                                                      ).withOpacity(0.35),
                                                    ),
                                                  ),
                                                  child: Wrap(
                                                    crossAxisAlignment:
                                                        WrapCrossAlignment
                                                            .center,
                                                    spacing: 6,
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .calendar_month_rounded,
                                                        size: 14,
                                                        color: Color(
                                                          0xffFF6500,
                                                        ),
                                                      ),
                                                      CustomTextAlart(
                                                        edu['years'] ?? '',
                                                        style:
                                                            AppTextStyles.monteseratStyle(
                                                              color:
                                                                  const Color(
                                                                    0xff9B3F00,
                                                                  ),
                                                              fontsize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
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
                                      constraints:
                                          const BoxConstraints.tightFor(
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
                                      constraints:
                                          const BoxConstraints.tightFor(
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
                        ),
                      );
                    }),
                  ),
                ),
              if (!isPreviewMode) ...[
                const SizedBox(height: 18),
                Row(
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
              ],
            ],
          ),
        );
      },
    );
  }
}
