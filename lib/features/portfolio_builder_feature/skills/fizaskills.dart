import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/fizaskill_provider.dart';
import 'package:provider/provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

// Shared validators
final RegExp _skillNameReg = RegExp(r'^[A-Za-z0-9 +#]{2,40}$');
final RegExp _skillImageUrlReg = RegExp(r'^(https?:\/\/.*\.(?:png|jpg|jpeg|svg|webp))$');

class FizaSkillsSection extends StatefulWidget {
  final Size size;
  final GlobalKey skillKey;
  final List<Map<String, String>> skillsList;
  final bool Function(String) isNetworkImage;
  final bool isPreviewmode;

  const FizaSkillsSection({
    super.key,
    required this.size,
    required this.skillKey,
    required this.skillsList,
    required this.isNetworkImage,
    this.isPreviewmode = false,
  });

  @override
  State<FizaSkillsSection> createState() => _FizaSkillsSectionState();
}

class _FizaSkillsSectionState extends State<FizaSkillsSection> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<FizaSkillsProvider>(context, listen: false);
      provider.initializeSkills(widget.skillsList);
    });
  }

  void _showAddDialog() {
    final nameController = TextEditingController();
    final iconController = TextEditingController(
      text:
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg',
    );
    final provider = Provider.of<FizaSkillsProvider>(context, listen: false);
    // Skill validation is declared at file scope above so both add/edit can use it
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Add New Skill",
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
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 +#]", unicode: true),
                      ),
                    ],
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Skill Name ', style: kFormLabelStyle),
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
                    maxLength: 40,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Skill name required';
                      final v = value.trim();
                      if (v.length < 2) return 'Too short (min 2 chars)';
                      if (v.length > 40) return 'Too long (max 40 chars)';
                      if (!_skillNameReg.hasMatch(v)) return 'Invalid characters in skill name';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: iconController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Icon URL or Asset Path",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      hintText: "assets/images/skill.png or https://...",
                      hintStyle: kFormLabelStyle,
                    ),
                    maxLength: 200,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final v = value.trim();
                      if (v.length > 200) return 'URL/path too long (max 200 chars)';
                      if (v.startsWith('http')) {
                        if (!_skillImageUrlReg.hasMatch(v)) return 'Enter a valid image URL (png/jpg/jpeg/svg/webp)';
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
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.addSkill(
                    nameController.text.trim(),
                    iconController.text.trim(),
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

  void _showEditDialog(int index) {
    final provider = Provider.of<FizaSkillsProvider>(context, listen: false);
    final skills = provider.skillsList;

    if (index < 0 || index >= skills.length) return;

    final nameController = TextEditingController(text: skills[index]['name']);
    final iconController = TextEditingController(text: skills[index]['icon']);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Edit Skill",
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
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 +#]", unicode: true),
                      ),
                    ],
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Skill Name ', style: kFormLabelStyle),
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
                    maxLength: 40,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Skill name required';
                      final v = value.trim();
                      if (v.length < 2) return 'Too short (min 2 chars)';
                      if (v.length > 40) return 'Too long (max 40 chars)';
                      if (!_skillNameReg.hasMatch(v)) return 'Invalid characters in skill name';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: iconController,
                    style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Icon URL or Asset Path",
                      labelStyle: kFormLabelStyle,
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
                    maxLength: 200,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final v = value.trim();
                      if (v.length > 200) return 'URL/path too long (max 200 chars)';
                      if (v.startsWith('http')) {
                        if (!_skillImageUrlReg.hasMatch(v)) return 'Enter a valid image URL (png/jpg/jpeg/svg/webp)';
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
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.editSkill(
                    index,
                    nameController.text.trim(),
                    iconController.text.trim(),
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

  void _deleteSkill(int index) {
    final provider = Provider.of<FizaSkillsProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Delete Skill",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Text(
            "Are you sure you want to delete this skill?",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                provider.deleteSkill(index);
                context.pop();
              },
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillIcon(String iconUrl) {
    if (iconUrl.isEmpty) {
      return CircleAvatar(
        radius: 30,
        backgroundColor: Colors.white,
        child: Icon(Icons.code, size: 40, color: Color(0xFF344C36)),
      );
    }

    if (widget.isNetworkImage(iconUrl)) {
      bool isSvg = iconUrl.toLowerCase().endsWith('.svg');

      return CircleAvatar(
        radius: 30,
        backgroundColor: Colors.white,
        child: isSvg
            ? SvgPicture.network(
                iconUrl,
                height: 40,
                width: 40,
                placeholderBuilder: (context) => CircularProgressIndicator(
                  color: Color(0xFF344C36),
                  strokeWidth: 2,
                ),
              )
            : Image.network(
                iconUrl,
                height: 40,
                width: 40,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                        : null,
                    color: Color(0xFF344C36),
                    strokeWidth: 2,
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  print('Error loading network image: $error');
                  return Icon(Icons.code, size: 40, color: Color(0xFF344C36));
                },
              ),
      );
    } else {
      return CircleAvatar(
        radius: 30,
        backgroundColor: Colors.white,
        child: Image.asset(
          iconUrl,
          height: 40,
          width: 40,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            print('Error loading asset image: $error');
            return Icon(Icons.code, size: 40, color: Color(0xFF344C36));
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FizaSkillsProvider>(
      builder: (context, provider, child) {
        final skills = provider.skillsList;

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: widget.size.height * 0.05),
              child: Container(
                key: widget.skillKey,
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.laptop, size: 60),
                    Text(
                      " Skills &",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                        color: Color(0xFF344C36),
                        fontFamily: "font",
                      ),
                    ),
                    Text(
                      " Course",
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

            SizedBox(height: widget.size.height * 0.05),
            Container(
              child: widget.size.width >= 768
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(),
                          child: Container(
                            width: widget.size.width * 0.80,
                            decoration: BoxDecoration(
                              color: Color(0xFF344C36),
                              border: Border.all(color: Color(0xFF344C36)),
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: widget.size.height * 0.05,
                                    bottom: widget.size.height * 0.05,
                                    left: widget.size.width * 0.05,
                                    right: widget.size.width * 0.05,
                                  ),
                                  child: Wrap(
                                    alignment: WrapAlignment.center,
                                    spacing: 20,
                                    runSpacing: 20,
                                    children: List.generate(skills.length, (
                                      index,
                                    ) {
                                      final skill = skills[index];
                                      return Stack(
                                        children: [
                                          Container(
                                            width: 120,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(20),
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                top: widget.size.height * 0.04,
                                                bottom:
                                                    widget.size.height * 0.04,
                                                left: widget.size.width * 0.01,
                                                right: widget.size.width * 0.01,
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  _buildSkillIcon(
                                                    skill['icon']!,
                                                  ),
                                                  Center(
                                                    child: Text(
                                                      skill['name']!,
                                                      style: TextStyle(),
                                                      maxLines: 10,
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                          if (!widget.isPreviewmode)
                                            Positioned(
                                              top: 0,
                                              right: 5,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    padding: EdgeInsets.zero,
                                                    constraints: BoxConstraints.tight(Size(28, 28)),
                                                    visualDensity: VisualDensity.compact,
                                                    onPressed: () => _showEditDialog(index),
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: Color(0xffFF6500),
                                                      size: 14,
                                                    ),
                                                    tooltip: "Edit",
                                                  ),
                                                  IconButton(
                                                    padding: EdgeInsets.zero,
                                                    constraints: BoxConstraints.tight(Size(28, 28)),
                                                    visualDensity: VisualDensity.compact,
                                                    onPressed: () => _deleteSkill(index),
                                                    icon: Icon(
                                                      Icons.delete,
                                                      color: Colors.red,
                                                      size: 14,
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
                        SizedBox(height: widget.size.height * 0.05),
                      ],
                    )
                  : Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: widget.size.width * 0.05,
                            right: widget.size.width * 0.05,
                          ),
                          child: Container(
                            width: widget.size.width * 0.90,
                            decoration: BoxDecoration(
                              color: Color(0xFF344C36),
                              border: Border.all(color: Color(0xFF344C36)),
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: widget.size.height * 0.05,
                                    bottom: widget.size.height * 0.05,
                                    left: widget.size.width * 0.05,
                                    right: widget.size.width * 0.05,
                                  ),
                                  child: Wrap(
                                    alignment: WrapAlignment.center,
                                    spacing: 20,
                                    runSpacing: 20,
                                    children: List.generate(skills.length, (
                                      index,
                                    ) {
                                      final skill = skills[index];
                                      return Stack(
                                        children: [
                                          Container(
                                            width: 130,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(20),
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                top: widget.size.height * 0.04,
                                                bottom:
                                                    widget.size.height * 0.04,
                                                left: widget.size.width * 0.02,
                                                right: widget.size.width * 0.02,
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  _buildSkillIcon(
                                                    skill['icon']!,
                                                  ),
                                                  Text(
                                                    skill['name']!,
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                    ),
                                                    maxLines: 10,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                          if (!widget.isPreviewmode)
                                            Positioned(
                                              top: 0,
                                              right: 5,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    padding: EdgeInsets.zero,
                                                    constraints: BoxConstraints.tight(Size(28, 28)),
                                                    visualDensity: VisualDensity.compact,
                                                    onPressed: () => _showEditDialog(index),
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: Color(0xFF344C36),
                                                      size: 14,
                                                    ),
                                                    tooltip: "Edit",
                                                  ),
                                                  IconButton(
                                                    padding: EdgeInsets.zero,
                                                    constraints: BoxConstraints.tight(Size(28, 28)),
                                                    visualDensity: VisualDensity.compact,
                                                    onPressed: () => _deleteSkill(index),
                                                    icon: Icon(
                                                      Icons.delete,
                                                      color: Colors.red,
                                                      size: 14,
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
            SizedBox(height: widget.size.height * 0.02),
            if (!widget.isPreviewmode)
              Padding(
                padding: EdgeInsets.only(right: widget.size.width * 0.05),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: _showAddDialog,
                      tooltip: "Add Skill",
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
