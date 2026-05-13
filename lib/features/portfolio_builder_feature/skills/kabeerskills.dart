
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/kabeerskillsprovider_.dart';
import 'package:provider/provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

// Shared validators
final RegExp _skillNameReg = RegExp(r'^[A-Za-z0-9 +#]{2,40}$');
final RegExp _skillImageUrlReg = RegExp(r'^(https?:\/\/.*\.(?:png|jpg|jpeg|svg|webp))$');

class KabeerSkillsSection extends StatefulWidget {
  final Size size;
  final GlobalKey skillKey;
  final List<Map<String, String>> skillsList;
  final bool Function(String) isNetworkImage;
  final bool isPreviewmode;

  const KabeerSkillsSection({
    super.key,
    required this.size,
    required this.skillKey,
    required this.skillsList,
    required this.isNetworkImage,
    this.isPreviewmode = false,
  });

  @override
  State<KabeerSkillsSection> createState() => _KabeerSkillsSectionState();
}

class _KabeerSkillsSectionState extends State<KabeerSkillsSection> {
  @override
  void initState() {
    super.initState();
    // Initialize skills from widget data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<KabeerSkillsProvider>(context, listen: false);
      provider.initializeSkills(widget.skillsList);
    });
  }

  void _showAddDialog() {
    final nameController = TextEditingController();
    final iconController = TextEditingController(text: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg');
    final provider = Provider.of<KabeerSkillsProvider>(context, listen: false);
    // Skill validation declared at file scope above
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
                    labelText: "Skill Name",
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
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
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
            child: Text(
              "Add",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(int index) {
    final provider = Provider.of<KabeerSkillsProvider>(context, listen: false);
    final skills = provider.skillsList;
    
    if (index < 0 || index >= skills.length) return;
    
    final nameController = TextEditingController(text: skills[index]['name']);
    final iconController = TextEditingController(text: skills[index]['icon']);
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
                    labelText: "Skill Name",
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
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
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
            child: Text(
              "Save",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _deleteSkill(int index) {
    final provider = Provider.of<KabeerSkillsProvider>(context, listen: false);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              provider.deleteSkill(index);
              context.pop();
            },
            child: Text(
              "Delete",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemActionButton({
    required IconData icon,
    required Color color,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkResponse(
          onTap: onTap,
          radius: 18,
          splashFactory: NoSplash.splashFactory,
          highlightShape: BoxShape.circle,
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.96),
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 15),
          ),
        ),
      ),
    );
  }

  Widget _buildSkillIcon(String iconUrl) {
    // Check if the icon URL is empty
    if (iconUrl.isEmpty) {
      return CircleAvatar(
        radius: 28,
        backgroundColor: Color(0xffFDEDCD),
        child: Icon(
          Icons.code,
          size: 40,
          color: Color(0xff7c2824),
        ),
      );
    }

    // Check if it's a network image
    if (widget.isNetworkImage(iconUrl)) {
      // Check if it's an SVG
      bool isSvg = iconUrl.toLowerCase().endsWith('.svg');
      
      return CircleAvatar(
        radius: 28,
        backgroundColor: Color(0xffFDEDCD),
        child: isSvg
            ? SvgPicture.network(
                iconUrl,
                height: 40,
                width: 40,
                placeholderBuilder: (context) => CircularProgressIndicator(
                  color: Color(0xff7c2824),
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
                    color: Color(0xff7c2824),
                    strokeWidth: 2,
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  print('Error loading network image: $error');
                  return Icon(
                    Icons.code,
                    size: 40,
                    color: Color(0xff7c2824),
                  );
                },
              ),
      );
    } else {
      // Local asset image
      return CircleAvatar(
        radius: 28,
        backgroundColor: Color(0xffFDEDCD),
        child: Image.asset(
          iconUrl,
          height: 40,
          width: 40,
          errorBuilder: (context, error, stackTrace) {
            print('Error loading asset image: $error');
            return Icon(
              Icons.code,
              size: 40,
              color: Color(0xff7c2824),
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KabeerSkillsProvider>(
      builder: (context, provider, child) {
        final skills = provider.skillsList;
        
        return Column(
          children: [
            Container(
              child: widget.size.width >= 850
                  ? Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: widget.size.height * 0.04),
                          child: Container(
                            key: widget.skillKey,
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
                              padding: EdgeInsets.only(top: widget.size.height * 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.laptop_chromebook_outlined,
                                    size: 40,
                                    color: Color(0xff7c2824),
                                  ),
                                  SizedBox(width: widget.size.width * 0.03),
                                  Text(
                                    "Skill's",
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
                          child: Column(
                            children: [
                              Container(
                                width: widget.size.width * 0.95,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: widget.size.height * 0.08,
                                        bottom: widget.size.height * 0.08,
                                        left: widget.size.width * 0.05,
                                        right: widget.size.width * 0.05,
                                      ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xff7c2824).withOpacity(0.8),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: widget.size.height * 0.08,
                                            bottom: widget.size.height * 0.08,
                                            left: widget.size.width * 0.08,
                                            right: widget.size.width * 0.08,
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Wrap(
                                                alignment: WrapAlignment.center,
                                                spacing: widget.size.width * 0.02,
                                                runSpacing: widget.size.height * 0.02,
                                                children: List.generate(skills.length, (index) {
                                                  final skill = skills[index];
                                                  return Stack(
                                                    children: [
                                                      Container(
                                                        width: 140,
                                                        decoration: BoxDecoration(
                                                          color: Color(0xffFDEDCD),
                                                          borderRadius: BorderRadius.circular(20),
                                                        ),
                                                        child: Padding(
                                                          padding: EdgeInsets.only(
                                                            top: widget.size.height * 0.04,
                                                            bottom: widget.size.height * 0.04,
                                                            left: widget.size.width * 0.02,
                                                            right: widget.size.width * 0.02,
                                                          ),
                                                          child: Column(
                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                            children: [
                                                              _buildSkillIcon(skill['icon']!),
                                                              SizedBox(height: widget.size.height * 0.02),
                                                              Text(
                                                                skill['name']!,
                                                                style: TextStyle(
                                                                  fontFamily: 'opensans',
                                                                  fontSize: 14,
                                                                  fontWeight: FontWeight.w500,
                                                                ),
                                                                maxLines: 10,
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      
                                                      // Edit/Delete buttons (only in edit mode)
                                                      if(!widget.isPreviewmode)
                                                      Positioned(
                                                        top: 0,
                                                        right: 5,
                                                        child: Row(
                                                          children: [
                                                            _buildItemActionButton(
                                                              icon: Icons.edit,
                                                              color: const Color(0xffFF6500),
                                                              tooltip: "Edit",
                                                              onTap: () => _showEditDialog(index),
                                                            ),
                                                            const SizedBox(width: 6),
                                                            _buildItemActionButton(
                                                              icon: Icons.delete,
                                                              color: Colors.red,
                                                              tooltip: "Delete",
                                                              onTap: () => _deleteSkill(index),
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
                          ),
                        ),
                      ],
                    )
                  : Container(
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: widget.size.height * 0.04),
                            child: Container(
                              key: widget.skillKey,
                              width: 200,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: widget.size.height * 0.01,
                                  bottom: widget.size.height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(top: widget.size.height * 0.00),
                                      child: Icon(
                                        Icons.laptop_chromebook_outlined,
                                        size: 30,
                                        color: Color(0xff7c2824),
                                      ),
                                    ),
                                    SizedBox(width: widget.size.width * 0.03),
                                    Text(
                                      "Skill's",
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
                            child: Column(
                              children: [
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
                                          top: widget.size.height * 0.08,
                                          bottom: widget.size.height * 0.08,
                                          right: widget.size.width*0.05,
                                          left: widget.size.width*0.05
                                        ),
                                        child: Container(
                                          width: widget.size.width * 0.9,
                                          decoration: BoxDecoration(
                                            color: Color(0xff7c2824).withOpacity(0.8),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              top: widget.size.height*0.04,
                                              bottom: widget.size.height*0.04
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Wrap(
                                                  alignment: WrapAlignment.center,
                                                  spacing: widget.size.width * 0.05,
                                                  runSpacing: widget.size.height * 0.02,
                                                  children: List.generate(skills.length, (index) {
                                                    final skill = skills[index];
                                                    return Stack(
                                                      children: [
                                                        Padding(
                                                          padding: EdgeInsets.only(
                                                            top: widget.size.height * 0.02,
                                                            bottom: widget.size.height * 0.02,
                                                          ),
                                                          child: Container(
                                                            width: 140,
                                                            decoration: BoxDecoration(
                                                              color: Color(0xffFDEDCD),
                                                              borderRadius: BorderRadius.circular(20),
                                                            ),
                                                            child: Padding(
                                                              padding: EdgeInsets.only(
                                                                top: widget.size.height * 0.04,
                                                                bottom: widget.size.height * 0.04,
                                                                left: widget.size.width * 0.02,
                                                                right: widget.size.width * 0.02,
                                                              ),
                                                              child: Column(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                  _buildSkillIcon(skill['icon']!),
                                                                  SizedBox(height: widget.size.height * 0.02),
                                                                  Text(
                                                                    skill['name']!,
                                                                    style: TextStyle(
                                                                      fontFamily: 'opensans',
                                                                      fontSize: 16,
                                                                      fontWeight: FontWeight.w500,
                                                                    ),
                                                                    textAlign: TextAlign.center,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        
                                                        // Edit/Delete buttons (only in edit mode)
                                                        if(!widget.isPreviewmode)
                                                         Positioned(
                                              top: 20,
                                              right: 5,
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  _buildItemActionButton(
                                                    icon: Icons.edit,
                                                    color: const Color(0xffFF6500),
                                                    tooltip: "Edit",
                                                    onTap: () => _showEditDialog(index),
                                                  ),
                                                  const SizedBox(width: 6),
                                                  _buildItemActionButton(
                                                    icon: Icons.delete,
                                                    color: Colors.red,
                                                    tooltip: "Delete",
                                                    onTap: () => _deleteSkill(index),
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
                            ),
                          ),
                        
               
                        ],
                      ),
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
          ],
        );
      },
    );
  }
}
