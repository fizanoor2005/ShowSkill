import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
    show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

final RegExp _dashboardSkillNameReg = RegExp(r'^[A-Za-z0-9 +#]{2,40}$');
final RegExp _dashboardSkillImageUrlReg = RegExp(
  r'^(https?:\/\/.*\.(?:png|jpg|jpeg|svg|webp))$',
);

class MainDashboardSkillsScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const MainDashboardSkillsScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<MainDashboardSkillsScreen> createState() =>
      _MainDashboardSkillsScreenState();
}

class _MainDashboardSkillsScreenState extends State<MainDashboardSkillsScreen> {
  bool _didInitialize = false;
  List<Map<String, String>> _skillsList = [];

  void _notifyChanged() {
    final payload = _skillsList
        .map(
          (skill) => {
            'name': skill['name'] ?? '',
            'icon': skill['icon'] ?? '',
          },
        )
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onChanged?.call(payload);
    });
  }

  List<Map<String, String>> _defaultSkills() {
    return [
      {
        "name": "Flutter",
        "icon":
            "https://arham-portfolio-phi.vercel.app/static/media/arhamflutter.ae7f97aae26959fefbe7.png",
      },
      {
        "name": "Provider",
        "icon":
            "https://static.vecteezy.com/system/resources/previews/001/871/258/non_2x/illustration-for-cloud-provider-for-network-internet-connection-communication-hosting-server-data-center-design-can-be-used-for-landing-page-template-ui-ux-web-website-banner-flyer-free-vector.jpg",
      },
      {
        "name": "Dart",
        "icon":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOZdMC_FB3iUt9yQZujx9L8Etp5FdbP75UJQ&s",
      },
      {
        "name": "GitHub",
        "icon":
            "https://img.icons8.com/fluent-systems-regular/512/228BE6/github.png",
      },
      {
        "name": "MVC",
        "icon":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTURXtRLQ0OOcOdB_MvvfI3ZEYONoEBPjPrDg&s",
      },
      {
        "name": "REST API",
        "icon":
            "https://img.icons8.com/external-flaticons-flat-flat-icons/512/external-api-web-development-flaticons-flat-flat-icons.png",
      },
    ];
  }

  @override
  void didUpdateWidget(covariant MainDashboardSkillsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData) {
      _didInitialize = false;
    }
  }

  void _initializeSkills() {
    if (_didInitialize) return;
    _skillsList = _extractInitialSkillsData();
    _didInitialize = true;
    _notifyChanged();
  }

  List<Map<String, String>> _extractInitialSkillsData() {
    if (widget.cvData?.isNotEmpty == true) {
      final skillsData =
          widget.cvData![0]['skills_section']?['skills'] as List?;
      if (skillsData != null && skillsData.isNotEmpty) {
        return skillsData
            .where((skill) {
              if (skill is Map) {
                final name = (skill['name'] ?? '').toString().trim();
                return name.isNotEmpty;
              }
              return false;
            })
            .map((skill) {
              return {
                'name': (skill['name'] ?? '').toString().trim(),
                'icon': (skill['icon'] ?? '').toString().trim(),
              };
            })
            .toList();
      }
      return [];
    }

    return _defaultSkills();
  }

  bool _isNetworkImage(String url) {
    return url.startsWith('http://') ||
        url.startsWith('https://') ||
        url.startsWith('www.');
  }

  bool _isSvgImage(String url) {
    return url.toLowerCase().endsWith('.svg');
  }

  Widget _buildFallbackIcon(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.bg),
      child: Icon(Icons.code, size: size * 0.6, color: Colors.white),
    );
  }

  Widget _buildSkillIcon(String iconUrl, double size) {
    if (iconUrl.isEmpty) {
      return _buildFallbackIcon(size);
    }

    if (_isNetworkImage(iconUrl)) {
      if (_isSvgImage(iconUrl)) {
        return Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: Padding(
            padding: EdgeInsets.all(size * 0.15),
            child: SvgPicture.network(
              iconUrl,
              placeholderBuilder: (context) => Container(
                width: size,
                height: size,
                padding: EdgeInsets.all(size * 0.2),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.bg,
                ),
              ),
            ),
          ),
        );
      }

      return CircleAvatar(
        radius: size / 2,
        backgroundColor: Colors.white,
        child: ClipOval(
          child: Image.network(
            iconUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: size,
                height: size,
                padding: EdgeInsets.all(size * 0.2),
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                  color: AppColors.bg,
                  strokeWidth: 2,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return _buildFallbackIcon(size);
            },
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.white,
      child: ClipOval(
        child: Image.asset(
          iconUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildFallbackIcon(size);
          },
        ),
      ),
    );
  }

  void _showAddDialog() {
    final nameController = TextEditingController();
    final iconController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Add New Skill",
            style: TextStyle(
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
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 +#]", unicode: true),
                      ),
                    ],
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Skill Name ',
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
                    maxLength: 40,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Skill name required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (trimmed.length > 40) {
                        return 'Too long (max 40 chars)';
                      }
                      if (!_dashboardSkillNameReg.hasMatch(trimmed)) {
                        return 'Invalid characters in skill name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: iconController,
                    style: const TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Icon URL or Asset Path",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(),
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
                      if (value == null || value.trim().isEmpty) {
                        return null;
                      }
                      final trimmed = value.trim();
                      if (trimmed.length > 200) {
                        return 'URL/path too long (max 200 chars)';
                      }
                      if (trimmed.startsWith('http') &&
                          !_dashboardSkillImageUrlReg.hasMatch(trimmed)) {
                        return 'Enter a valid image URL (png/jpg/jpeg/svg/webp)';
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
                  setState(() {
                    _skillsList.add({
                      'name': nameController.text.trim(),
                      'icon': iconController.text.trim(),
                    });
                  });
                  _notifyChanged();
                  Navigator.of(context).pop();
                }
              },
              child: const Text("Add", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(int index) {
    if (index < 0 || index >= _skillsList.length) return;

    final nameController = TextEditingController(
      text: _skillsList[index]['name'],
    );
    final iconController = TextEditingController(
      text: _skillsList[index]['icon'],
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Edit Skill",
            style: TextStyle(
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
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 +#]", unicode: true),
                      ),
                    ],
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Skill Name ',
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
                    maxLength: 40,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Skill name required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 2) {
                        return 'Too short (min 2 chars)';
                      }
                      if (trimmed.length > 40) {
                        return 'Too long (max 40 chars)';
                      }
                      if (!_dashboardSkillNameReg.hasMatch(trimmed)) {
                        return 'Invalid characters in skill name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: iconController,
                    style: const TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Icon URL or Asset Path",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 200,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return null;
                      }
                      final trimmed = value.trim();
                      if (trimmed.length > 200) {
                        return 'URL/path too long (max 200 chars)';
                      }
                      if (trimmed.startsWith('http') &&
                          !_dashboardSkillImageUrlReg.hasMatch(trimmed)) {
                        return 'Enter a valid image URL (png/jpg/jpeg/svg/webp)';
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
                  setState(() {
                    _skillsList[index] = {
                      'name': nameController.text.trim(),
                      'icon': iconController.text.trim(),
                    };
                  });
                  _notifyChanged();
                  Navigator.of(context).pop();
                }
              },
              child: const Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteSkill(int index) {
    if (index < 0 || index >= _skillsList.length) return;

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Delete Skill",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: const Text(
            "Are you sure you want to delete this skill?",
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
                  _skillsList.removeAt(index);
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

  Widget _buildSkillCard({
    required Map<String, String> skill,
    required int index,
    required bool isSmallScreen,
    required bool isPreviewMode,
  }) {
    final skillName = skill['name'] ?? '';
    final skillIcon = skill['icon'] ?? '';
    final iconSize = isSmallScreen ? 52.0 : 58.0;

    return Stack(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: isSmallScreen ? 132 : 148,
          width: isSmallScreen ? 132 : 148,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x1FFF6500), width: 1.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: isSmallScreen ? 8 : 12,
                offset: Offset(0, isSmallScreen ? 3 : 5),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSkillIcon(skillIcon, iconSize),
                  SizedBox(height: isSmallScreen ? 10 : 12),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 6 : 10,
                    ),
                    child: Text(
                      skillName,
                      style: TextStyle(
                        fontFamily: 'opensans',
                        fontSize: isSmallScreen ? 14 : 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!isPreviewMode)
          Positioned(
            top: 4,
            right: 4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 24,
                    height: 24,
                  ),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _showEditDialog(index),
                  icon: const Icon(
                    Icons.edit,
                    color: Color(0xffFF6500),
                    size: 14,
                  ),
                  tooltip: "Edit",
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 24,
                    height: 24,
                  ),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _deleteSkill(index),
                  icon: const Icon(Icons.delete, color: Colors.red, size: 14),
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
    _initializeSkills();

    final isPreviewMode = widget.cvData == null || widget.forcePreviewMode;
    final size = MediaQuery.of(context).size;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 935;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FadeInUp(
              duration: const Duration(milliseconds: 1400),
              child: Container(
                width: isSmallScreen ? size.width * 0.9 : size.width * 0.8,
                padding: EdgeInsets.symmetric(
                  vertical: isSmallScreen ? 28 : 36,
                  horizontal: isSmallScreen ? 14 : 24,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomTextAlart(
                          "My ",
                          style: AppTextStyles.HeadingStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                            fontsize: isSmallScreen ? 35 : 45,
                          ),
                        ),
                        CustomTextAlart(
                          "Skills",
                          style: AppTextStyles.monteseratStyle(
                            color: isSmallScreen
                                ? AppColors.Theme
                                : AppColors.bg,
                            fontWeight: FontWeight.bold,
                            fontsize: isSmallScreen ? 35 : 45,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isSmallScreen ? 26 : 34),
                    if (_skillsList.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Text(
                          isPreviewMode
                              ? 'No skills available'
                              : 'No skills added yet',
                          style: AppTextStyles.HeadingStyle(
                            color: Colors.grey,
                            fontsize: 18,
                          ),
                        ),
                      )
                    else
                      Wrap(
                        spacing: isSmallScreen ? 16 : 24,
                        runSpacing: isSmallScreen ? 16 : 22,
                        alignment: WrapAlignment.center,
                        children: List.generate(_skillsList.length, (index) {
                          return _buildSkillCard(
                            skill: _skillsList[index],
                            index: index,
                            isSmallScreen: isSmallScreen,
                            isPreviewMode: isPreviewMode,
                          );
                        }),
                      ),
                    if (!isPreviewMode) ...[
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FloatingActionButton(
                            heroTag: null,
                            onPressed: _showAddDialog,
                            tooltip: "Add Skill",
                            backgroundColor: const Color(0xffFF6500),
                            child: const Icon(Icons.add, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
