import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/kabeereducation_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

// Shared validators
final RegExp _degreeNameReg = RegExp(r'^[A-Za-z0-9 .]{2,100}$');
final RegExp _institutionReg = RegExp(r'^[A-Za-z0-9 ,.&]{3,120}$');

class KabeerEducationSection extends StatelessWidget {
  final Size size;
  final GlobalKey educationKey;
  final List<Map<String, String>> educationList;
  final bool isPreviewmode;

  const KabeerEducationSection({
    super.key,
    required this.size,
    required this.educationKey,
    required this.educationList,
    this.isPreviewmode = false,
  });

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        Provider.of<KabeerEducationProvider>(context, listen: false)
            .initializeEducation(educationList);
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
    final provider = Provider.of<KabeerEducationProvider>(
      context,
      listen: false,
    );
    final levelController = TextEditingController();
    final yearsController = TextEditingController();
    final institutionController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
                    labelText: "Degree / Level",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                    labelText: "Years",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    suffixIcon: Icon(
                      Icons.calendar_month,
                      color: Color(0xffFF6500),
                      size: 18,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                    labelText: "Institution",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF6500)),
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
    );
  }

  void _showEditDialog(BuildContext context, int index) {
    final provider = Provider.of<KabeerEducationProvider>(
      context,
      listen: false,
    );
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
      builder: (context) => AlertDialog(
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
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r"[\p{L}0-9 .]", unicode: true),
                    ),
                  ],
                  style: TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    labelText: "Level",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                    labelText: "Years",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    suffixIcon: Icon(
                      Icons.calendar_month,
                      color: Color(0xffFF6500),
                      size: 18,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                  autofocus: true,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r"[\p{L}0-9 ,.&]", unicode: true),
                    ),
                  ],
                  style: TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    labelText: "Institution",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffFF6500),
                        width: 2,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xffFF6500)),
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
    );
  }

  void _deleteEducation(BuildContext context, int index) {
    final provider = Provider.of<KabeerEducationProvider>(
      context,
      listen: false,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
          style: TextStyle(fontSize: 16, color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KabeerEducationProvider>(
      builder: (context, provider, child) {
        final education = provider.educationList;

        return Column(
          children: [
            Container(
              child: size.width >= 768
                  ? Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: size.height * 0.04),
                          child: Container(
                            key: educationKey,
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
                              padding: EdgeInsets.only(top: size.height * 0.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.school_outlined,
                                    size: 40,
                                    color: Color(0xff7c2824),
                                  ),
                                  SizedBox(width: size.width * 0.03),
                                  Text(
                                    "Education",
                                    style: TextStyle(
                                      color: Color(0xff7c2824),
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 30,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: size.width * 0.95,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  top: size.height * 0.08,
                                  bottom: size.height * 0.08,
                                ),
                                child: Container(
                                  width: size.width * 0.85,
                                  decoration: BoxDecoration(
                                    color: Color(0xff7c2824).withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      top: size.height * 0.04,
                                      bottom: size.height * 0.04,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Wrap(
                                          alignment: WrapAlignment.center,
                                          spacing: size.width * 0.02,
                                          runSpacing: size.height * 0.02,
                                          children: List.generate(education.length, (
                                            index,
                                          ) {
                                            final edu = education[index];
                                            return Stack(
                                              children: [
                                                Column(
                                                  children: [
                                                    Container(
                                                      width: size.width * 0.24,
                                                      decoration: BoxDecoration(
                                                        color: Color(
                                                          0xffFDEDCD,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                              top:
                                                                  size.height *
                                                                  0.04,
                                                              left:
                                                                  size.width *
                                                                  0.02,
                                                              right:
                                                                  size.width *
                                                                  0.02,
                                                              bottom:
                                                                  size.height *
                                                                  0.04,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              edu['level']!,
                                                              style: TextStyle(
                                                                fontSize: 26,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Color(
                                                                  0xff7c2824,
                                                                ),
                                                                fontFamily:
                                                                    'Montserrat',
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height:
                                                                  size.height *
                                                                  0.01,
                                                            ),
                                                            Text(
                                                              edu['institution']!,
                                                              style: TextStyle(
                                                                fontSize: 20,
                                                                color: Color(
                                                                  0xff7c2824,
                                                                ),
                                                                fontFamily:
                                                                    'opensans',
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height:
                                                                  size.height *
                                                                  0.01,
                                                            ),
                                                            Text(
                                                              edu['years']!,
                                                              style: TextStyle(
                                                                fontSize: 15,
                                                                color: Color(
                                                                  0xff7c2824,
                                                                ),
                                                                fontFamily:
                                                                    'opensans',
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                // Edit/Delete buttons (only in edit mode)
                                                if (!isPreviewmode)
                                                  Positioned(
                                                    top: 0,
                                                    right: 5,
                                                    child: Row(
                                                      children: [
                                                        IconButton(
                                                          onPressed: () =>
                                                              _showEditDialog(
                                                                context,
                                                                index,
                                                              ),
                                                          icon: Icon(
                                                            Icons.edit,
                                                            color: Color(
                                                              0xffFF6500,
                                                            ),
                                                            size: 20,
                                                          ),
                                                          tooltip: "Edit",
                                                        ),
                                                        IconButton(
                                                          onPressed: () =>
                                                              _deleteEducation(
                                                                context,
                                                                index,
                                                              ),
                                                          icon: Icon(
                                                            Icons.delete,
                                                            color: Colors.red,
                                                            size: 20,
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
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: size.height * 0.04),
                          child: Container(
                            key: educationKey,
                            width: 200,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: size.height * 0.01),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.school_outlined,
                                    size: 30,
                                    color: Color(0xff7c2824),
                                  ),
                                  SizedBox(width: size.width * 0.03),
                                  Text(
                                    "Education",
                                    style: TextStyle(
                                      color: Color(0xff7c2824),
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 26,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  top: size.height * 0.04,
                                  bottom: size.height * 0.04,
                                ),
                                child: Container(
                                  width: size.width * 0.9,
                                  decoration: BoxDecoration(
                                    color: Color(0xff7c2824).withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: size.height * 0.04,
                                          bottom: size.height * 0.04,
                                          left: size.width * 0.05,
                                          right: size.width * 0.05,
                                        ),
                                        child: Wrap(
                                          alignment: WrapAlignment.center,
                                          spacing: size.width * 0.02,
                                          runSpacing: size.height * 0.02,
                                          children: List.generate(education.length, (
                                            index,
                                          ) {
                                            final edu = education[index];
                                            return Stack(
                                              children: [
                                                Column(
                                                  children: [
                                                    Container(
                                                      width: size.width * 0.70,
                                                      decoration: BoxDecoration(
                                                        color: Color(
                                                          0xffFDEDCD,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                              top:
                                                                  size.height *
                                                                  0.04,
                                                              bottom:
                                                                  size.height *
                                                                  0.04,
                                                              left:
                                                                  size.width *
                                                                  0.03,
                                                              right:
                                                                  size.width *
                                                                  0.03,
                                                            ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              edu['level']!,
                                                              style: TextStyle(
                                                                fontSize: 20,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Color(
                                                                  0xff7c2824,
                                                                ),
                                                                fontFamily:
                                                                    'Montserrat',
                                                              ),
                                                            ),
                                                            SizedBox(height: 4),
                                                            Text(
                                                              edu['institution']!,
                                                              style: TextStyle(
                                                                fontSize: 18,
                                                                color: Color(
                                                                  0xff7c2824,
                                                                ),
                                                                fontFamily:
                                                                    'opensans',
                                                              ),
                                                            ),
                                                            SizedBox(height: 4),
                                                            Text(
                                                              edu['years']!,
                                                              style: TextStyle(
                                                                fontSize: 16,
                                                                color: Color(
                                                                  0xff7c2824,
                                                                ),
                                                                fontFamily:
                                                                    'opensans',
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                // Edit/Delete buttons (only in edit mode)
                                                if (!isPreviewmode)
                                                  Positioned(
                                                    top: 10,
                                                    right: 5,
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        IconButton(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          constraints:
                                                              BoxConstraints.tight(
                                                                Size(28, 28),
                                                              ),
                                                          visualDensity:
                                                              VisualDensity
                                                                  .compact,
                                                          onPressed: () =>
                                                              _showEditDialog(
                                                                context,
                                                                index,
                                                              ),
                                                          icon: Icon(
                                                            Icons.edit,
                                                            color: Color(
                                                              0xffFF6500,
                                                            ),
                                                            size: 16,
                                                          ),
                                                          tooltip: "Edit",
                                                        ),
                                                        IconButton(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          constraints:
                                                              BoxConstraints.tight(
                                                                Size(28, 28),
                                                              ),
                                                          visualDensity:
                                                              VisualDensity
                                                                  .compact,
                                                          onPressed: () =>
                                                              _deleteEducation(
                                                                context,
                                                                index,
                                                              ),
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
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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
          ],
        );
      },
    );
  }
}
