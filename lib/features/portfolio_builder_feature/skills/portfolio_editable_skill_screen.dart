import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/models/fizaskill_provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
  show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

final RegExp _portfolioSkillNameReg = RegExp(r'^[A-Za-z0-9 +#]{2,40}$');
final RegExp _portfolioSkillImageUrlReg = RegExp(
  r'^(https?:\/\/.*\.(?:png|jpg|jpeg|svg|webp))$',
);

class PortfolioEditableSkillScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final List<Map<String, String>>? skillsData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const PortfolioEditableSkillScreen({
    super.key,
    this.cvData,
    this.skillsData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<PortfolioEditableSkillScreen> createState() =>
      _PortfolioEditableSkillScreenState();
}

class _PortfolioEditableSkillScreenState
    extends State<PortfolioEditableSkillScreen> {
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

  @override
  void didUpdateWidget(covariant PortfolioEditableSkillScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData ||
        oldWidget.skillsData != widget.skillsData) {
      _didInitialize = false;
    }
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

  void _initializeSkills() {
    if (_didInitialize) return;
    _skillsList = _extractInitialSkills();
    _didInitialize = true;
    // Sync to provider so snapshot picks these
    try {
      final provider = Provider.of<FizaSkillsProvider>(context, listen: false);
      provider.initializeSkills(_skillsList);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to initialize skills provider: $e')),
        );
      }
    }
    _notifyChanged();
  }

  List<Map<String, String>> _extractInitialSkills() {
    if (widget.skillsData != null) {
      return widget.skillsData!
          .where((skill) => (skill['name'] ?? '').trim().isNotEmpty)
          .map((skill) => Map<String, String>.from(skill))
          .toList();
    }

    if (widget.cvData?.isNotEmpty == true) {
      final skillsData =
          widget.cvData![0]['skills_section']?['skills'] as List?;
      if (skillsData != null && skillsData.isNotEmpty) {
        return skillsData
            .where((skill) {
              if (skill is Map) {
                return (skill['name'] ?? '').toString().trim().isNotEmpty;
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

  Widget _buildSkillIcon(String iconUrl, double size, BuildContext context) {
    if (iconUrl.isEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundColor: AppColors.bg,
        child: Icon(Icons.code, size: size * 0.7, color: Colors.white),
      );
    }

    if (_isNetworkImage(iconUrl)) {
      if (_isSvgImage(iconUrl)) {
        return CircleAvatar(
          radius: size / 2,
          backgroundColor: Colors.white,
          child: SvgPicture.network(
            iconUrl,
            height: size * 0.7,
            width: size * 0.7,
            placeholderBuilder: (context) =>
                const CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      }

      return CircleAvatar(
        radius: size / 2,
        backgroundColor: Colors.white,
        child: ClipOval(
          child: Image.network(
            iconUrl,
            height: size * 0.9,
            width: size * 0.9,
            fit: BoxFit.contain,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                    : null,
                color: AppColors.bg,
                strokeWidth: 2,
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.code, size: size * 0.7);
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
          height: size * 0.9,
          width: size * 0.9,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.code, size: size * 0.7);
          },
        ),
      ),
    );
  }

  void _showSkillDialog({int? index}) {
    final isEdit = index != null;
    final initial = isEdit ? _skillsList[index] : null;
    final nameController = TextEditingController(text: initial?['name'] ?? '');
    final iconController = TextEditingController(text: initial?['icon'] ?? '');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            isEdit ? "Edit Skill" : "Add New Skill",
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
                      if (trimmed.length < 2) return 'Too short (min 2 chars)';
                      if (trimmed.length > 40) return 'Too long (max 40 chars)';
                      if (!_portfolioSkillNameReg.hasMatch(trimmed)) {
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
                      if (value == null || value.trim().isEmpty) return null;
                      final trimmed = value.trim();
                      if (trimmed.length > 200) {
                        return 'URL/path too long (max 200 chars)';
                      }
                      if (trimmed.startsWith('http') &&
                          !_portfolioSkillImageUrlReg.hasMatch(trimmed)) {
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
                  final updatedSkill = {
                    'name': nameController.text.trim(),
                    'icon': iconController.text.trim(),
                  };
                  setState(() {
                    if (isEdit) {
                      _skillsList[index] = updatedSkill;
                    } else {
                      _skillsList.add(updatedSkill);
                    }
                  });
                  // propagate to provider and show confirmation/error
                  try {
                    final provider = Provider.of<FizaSkillsProvider>(context, listen: false);
                    if (isEdit) {
                      provider.editSkill(index, updatedSkill['name'] ?? '', updatedSkill['icon'] ?? '');
                    } else {
                      provider.addSkill(updatedSkill['name'] ?? '', updatedSkill['icon'] ?? '');
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to save skill: $e')),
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

  void _deleteSkill(int index) {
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
                try {
                  final provider = Provider.of<FizaSkillsProvider>(context, listen: false);
                  provider.deleteSkill(index);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to delete skill: $e')),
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
    _initializeSkills();
    final size = MediaQuery.of(context).size;
    final isPreviewMode = widget.cvData == null || widget.forcePreviewMode;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 935;
        final cardHeight = isSmallScreen ? 140.0 : 160.0;
        final skillCardWidth = isSmallScreen ? 148.0 : 170.0;
        final iconSize = isSmallScreen ? 56.0 : 64.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FadeInUp(
              duration: const Duration(milliseconds: 1400),
              child: Container(
                width: size.width,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff013D78), Color(0xff0158AB)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: isSmallScreen ? 40.0 : 60.0,
                  horizontal: isSmallScreen ? 20.0 : 40.0,
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.16),
                        ),
                      ),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          const Icon(
                            Icons.workspace_premium_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                          CustomTextAlart(
                            "My ",
                            style: AppTextStyles.HeadingStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontsize: size.width < 440 ? 34.0 : 44.0,
                            ),
                          ),
                          CustomTextAlart(
                            "Skills",
                            style: AppTextStyles.monteseratStyle(
                              color: const Color(0xff9EFFA6),
                              fontWeight: FontWeight.bold,
                              fontsize: size.width < 440 ? 34 : 44,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Core technologies and tools I use to build products",
                      style: TextStyle(
                        color: Color(0xffCBE4FF),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: isSmallScreen ? 28.0 : 38.0),
                    if (_skillsList.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.18),
                          ),
                        ),
                        child: Text(
                          isPreviewMode
                              ? 'No skills available'
                              : 'No skills added yet',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    else
                      Wrap(
                        spacing: isSmallScreen ? 16.0 : 24.0,
                        runSpacing: isSmallScreen ? 16.0 : 22.0,
                        alignment: WrapAlignment.center,
                        children: List.generate(_skillsList.length, (index) {
                          final skill = _skillsList[index];
                          return Stack(
                            children: [
                              Container(
                                height: cardHeight,
                                width: skillCardWidth,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xffFFFFFF),
                                      Color(0xffEAF3FF),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(18.0),
                                  border: Border.all(
                                    color: const Color(0xffBCD8F8),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.12),
                                      blurRadius: isSmallScreen ? 10.0 : 13.0,
                                      offset: Offset(
                                        0.0,
                                        isSmallScreen ? 4.0 : 6.0,
                                      ),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: iconSize + 16,
                                      height: iconSize + 16,
                                      decoration: BoxDecoration(
                                        color: const Color(0xffF1F7FF),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Center(
                                        child: _buildSkillIcon(
                                          skill['icon'] ?? '',
                                          iconSize,
                                          context,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: isSmallScreen ? 12.0 : 16.0,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                      ),
                                      child: CustomTextAlart(
                                        skill['name'] ?? '',
                                        style: TextStyle(
                                          fontFamily: 'opensans',
                                          fontSize: isSmallScreen ? 14.0 : 16.0,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xff1F3558),
                                        ),
                                        maxLines: 2,
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (!isPreviewMode)
                                Positioned(
                                  top: 6,
                                  right: 6,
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
                                            _showSkillDialog(index: index),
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
                                        onPressed: () => _deleteSkill(index),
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
                    if (!isPreviewMode) ...[
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FloatingActionButton(
                            heroTag: null,
                            onPressed: () => _showSkillDialog(),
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
