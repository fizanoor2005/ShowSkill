import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/fizaeducation_provider.dart';
import 'package:provider/provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';

import 'package:intl/intl.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

// Shared validators
final RegExp _degreeNameReg = RegExp(r'^[A-Za-z0-9 .]{2,100}$');
final RegExp _institutionReg = RegExp(r'^[A-Za-z0-9 ,.&]{3,120}$');

class FizaEducationSection extends StatelessWidget {
  final Size size;
  final GlobalKey educationKey;
  final List<Map<String, String>> educationList;
  final bool isPreviewmode;

  const FizaEducationSection({
    super.key,
    required this.size,
    required this.educationKey,
    required this.educationList,
    this.isPreviewmode = false,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize the root FizaEducationProvider with the provided list
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final provider = Provider.of<FizaEducationProvider>(context, listen: false);
        provider.initializeEducation(educationList);
      } catch (_) {}
    });

    return _EducationContent(
      size: size,
      educationKey: educationKey,
      isPreviewmode: isPreviewmode,
    );
  }
}

class _EducationContent extends StatelessWidget {
  final Size size;
  final GlobalKey educationKey;
  final bool isPreviewmode;

  const _EducationContent({
    required this.size,
    required this.educationKey,
    required this.isPreviewmode,
  });

  Future<void> _selectEducationDuration(
    BuildContext context,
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

  void _showAddDialog(BuildContext context) {
    final provider = Provider.of<FizaEducationProvider>(context, listen: false);
    final levelController = TextEditingController();
    final yearsController = TextEditingController();
    final institutionController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Add New Education",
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
                  TextFormField(
                    controller: levelController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 .]", unicode: true),
                      ),
                    ],
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Degree / Level ',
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
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty)
                        return 'Level required';
                      final v = value.trim();
                      if (v.length < 2) return 'Too short (min 2 chars)';
                      if (v.length > 100) return 'Too long (max 100 chars)';
                      if (!_degreeNameReg.hasMatch(v))
                        return 'Invalid characters in degree name';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: yearsController,
                    readOnly: true,
                    onTap: () =>
                        _selectEducationDuration(context, yearsController),
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Years",
                      labelStyle: kFormLabelStyle,
                      suffixIcon: Icon(
                        Icons.calendar_month,
                        color: Color(0xffFF6500),
                        size: 18,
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
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 50,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      if (value.trim().length > 50)
                        return 'Too long (max 50 chars)';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: institutionController,
                    style: TextStyle(color: Colors.black),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 ,.&]", unicode: true),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Institution ',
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
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 120,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty)
                        return 'Institution required';
                      final v = value.trim();
                      if (v.length < 3) return 'Too short (min 3 chars)';
                      if (v.length > 120) return 'Too long (max 120 chars)';
                      if (!_institutionReg.hasMatch(v))
                        return 'Invalid characters in institution';
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.addEducation(
                    levelController.text.trim(),
                    yearsController.text.trim(),
                    institutionController.text.trim(),
                  );
                  context.pop();
                }
              },
              child: Text("Add", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, int index) {
    final provider = Provider.of<FizaEducationProvider>(context, listen: false);
    final education = provider.educationList;

    if (index < 0 || index >= education.length) return;

    final levelController = TextEditingController(
      text: education[index]['level'],
    );
    final yearsController = TextEditingController(
      text: education[index]['years'],
    );
    final institutionController = TextEditingController(
      text: education[index]['institution'],
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Edit Education",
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
                  TextFormField(
                    controller: levelController,
                    autofocus: true,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Level ', style: kFormLabelStyle),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty)
                        return 'Level required';
                      final v = value.trim();
                      if (v.length < 2) return 'Too short (min 2 chars)';
                      if (v.length > 100) return 'Too long (max 100 chars)';
                      if (!_degreeNameReg.hasMatch(v))
                        return 'Invalid characters in degree name';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: yearsController,
                    readOnly: true,
                    onTap: () =>
                        _selectEducationDuration(context, yearsController),
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Years",
                      labelStyle: kFormLabelStyle,
                      suffixIcon: Icon(
                        Icons.calendar_month,
                        color: Color(0xffFF6500),
                        size: 18,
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
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 50,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      if (value.trim().length > 50)
                        return 'Too long (max 50 chars)';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: institutionController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Institution ',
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
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 120,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty)
                        return 'Institution required';
                      final v = value.trim();
                      if (v.length < 3) return 'Too short (min 3 chars)';
                      if (v.length > 120) return 'Too long (max 120 chars)';
                      if (!_institutionReg.hasMatch(v))
                        return 'Invalid characters in institution';
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.editEducation(
                    index,
                    levelController.text.trim(),
                    yearsController.text.trim(),
                    institutionController.text.trim(),
                  );
                  context.pop();
                }
              },
              child: Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteEducation(BuildContext context, int index) {
    final provider = Provider.of<FizaEducationProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Delete Education",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Text(
            "Are you sure you want to delete this education?",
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
                provider.deleteEducation(index);
                context.pop();
              },
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FizaEducationProvider>(
      builder: (context, provider, child) {
        final education = provider.educationList;

        return Container(
          color: const Color.fromRGBO(238, 238, 238, 1),
          child: Column(
            children: [
              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.05),
                    child: Container(
                      key: educationKey,
                      color: Colors.grey[200],
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.school_sharp,
                            size: 60,
                            color: Color(0xFF344C36),
                          ),
                          Text(
                            " My ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 40,
                              color: Color(0xFF344C36),
                              fontFamily: "font",
                            ),
                          ),
                          Text(
                            "Education ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 40,
                              color: Color(0xFFFAAD1A),
                              fontFamily: "font",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: size.height * 0.05),
                  Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Container(
                      color: Colors.grey[200],
                      child: Wrap(
                        alignment: WrapAlignment.spaceAround,
                        spacing: 40,
                        runSpacing: 20,
                        children: List.generate(education.length, (index) {
                          final edu = education[index];
                          return Stack(
                            children: [
                              Container(
                                width: size.width >= 375 ? 352 : 330,
                                decoration: BoxDecoration(
                                  color: Color(0xFF344C36),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  border: Border.all(color: Color(0xFF344C36)),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: size.width * 0.05,
                                    right: size.width * 0.05,
                                    top: size.height * 0.04,
                                    bottom: size.height * 0.04,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        edu['level']!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: size.width >= 375 ? 20 : 16,
                                          color: Color(0xFFFAAD1A),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        edu['years']!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: size.width >= 375 ? 20 : 16,
                                          color: Color(0xFFFAAD1A),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        edu['institution']!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: size.width >= 375 ? 20 : 16,
                                          color: Color(0xFFFAAD1A),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              if (!isPreviewmode)
                                Positioned(
                                  top: 0,
                                  right: 5,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: BoxConstraints.tight(
                                          Size(28, 28),
                                        ),
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () =>
                                            _showEditDialog(context, index),
                                        icon: Icon(
                                          Icons.edit,
                                          color: Color(0xffFF6500),
                                          size: 16,
                                        ),
                                        tooltip: "Edit",
                                      ),
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: BoxConstraints.tight(
                                          Size(28, 28),
                                        ),
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () =>
                                            _deleteEducation(context, index),
                                        icon: Icon(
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
                  ),
                  SizedBox(height: size.height * 0.02),
                  if (!isPreviewmode)
                    Padding(
                      padding: EdgeInsets.only(right: size.width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FloatingActionButton(
                            heroTag: null,
                            onPressed: () => _showAddDialog(context),
                            tooltip: "Add Education",
                            backgroundColor: Color(0xffFF6500),
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: size.height * 0.05),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
