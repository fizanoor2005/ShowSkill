import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/about/abouts_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/contact/contacts_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/education/main_dashboard_education_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/experience/main_dashboard_experience_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/footer/footer_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/header/home_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_share_snapshot.dart';
import 'package:showskill/features/portfolio_builder_feature/share/portfolio_template_keys.dart';
import 'package:showskill/features/portfolio_builder_feature/share/public_portfolio_link_dialog.dart';
import 'package:showskill/features/portfolio_builder_feature/skills/main_dashboard_skills_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
    show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/work/main_dashboard_work_screen.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart'
    show ScrollablePositionedList, ItemScrollController;

class _DashboardNavItem {
  final String label;
  final int index;

  const _DashboardNavItem({required this.label, required this.index});
}

class _DashboardSection {
  final String label;
  final Widget child;

  const _DashboardSection({required this.label, required this.child});
}

class MainDashboardScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool publicView;

  const MainDashboardScreen({super.key, this.cvData, this.publicView = false});

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  final ItemScrollController itemScrollController = ItemScrollController();
  final onMenuHover = Matrix4.diagonal3Values(1.0, 1.0, 1.0);
  bool _isPreviewActive = false;
  bool _isPublishingPublicUrl = false;
  String? _publicPortfolioSlug;
  String? _homeGreetingOverride;
  String? _homeProfessionOverride;
  String? _homeProfileImageOverride;
  String? _aboutProfessionOverride;
  String? _aboutDescriptionOverride;
  String? _aboutEmailOverride;
  String? _aboutLocationOverride;
  String? _aboutPhoneOverride;
  String? _aboutProfileImageOverride;
  String? _resumeUrlOverride;
  String? _contactRecipientEmailOverride;
  String? _githubUrlOverride;
  String? _linkedinUrlOverride;
  List<Map<String, String>>? _skillsOverride;
  List<Map<String, String>>? _educationOverride;
  List<Map<String, String>>? _projectsOverride;
  List<Map<String, String>>? _experienceOverride;

  var menuIndex = 0;

  String _pickFirstNonEmptyString(List<dynamic> values, String fallback) {
    for (final value in values) {
      final candidate = value?.toString().trim();
      if (candidate != null &&
          candidate.isNotEmpty &&
          candidate.toLowerCase() != 'null') {
        return candidate;
      }
    }
    return fallback;
  }

  List<Map<String, String>> _copyStringMapList(
    List<Map<String, String>> values,
  ) {
    return values
        .map((item) => Map<String, String>.from(item))
        .toList(growable: false);
  }

  // Extract app bar name from multiple common CV shapes.
  String getName() {
    if (widget.cvData?.isNotEmpty != true) {
      return 'Muqadas';
    }

    final first = widget.cvData![0];
    final common = first['common'];
    final personalInfo = first['personal_info'] ?? first['personalInfo'];
    final basics = first['basics'];

    return _pickFirstNonEmptyString([
      common is Map ? common['name'] : null,
      common is Map ? common['full_name'] : null,
      first['name'],
      first['full_name'],
      first['fullName'],
      personalInfo is Map ? personalInfo['name'] : null,
      personalInfo is Map ? personalInfo['full_name'] : null,
      basics is Map ? basics['name'] : null,
    ], 'Muqadas');
  }

  String getAppBarName() {
    if (widget.cvData?.isNotEmpty != true) {
      return 'Muqadas';
    }

    final first = widget.cvData![0];
    final common = first['common'];
    final personalInfo = first['personal_info'] ?? first['personalInfo'];

    return _pickFirstNonEmptyString([
      common is Map ? common['appbarname'] : null,
      common is Map ? common['appBarName'] : null,
      first['appbarname'],
      first['appBarName'],
      personalInfo is Map ? personalInfo['appbarname'] : null,
      personalInfo is Map ? personalInfo['appBarName'] : null,
      common is Map ? common['name'] : null,
      first['name'],
    ], 'Muqadas');
  }

  Map<String, dynamic>? _getFirstCvMap() {
    if (widget.cvData?.isNotEmpty != true) {
      return null;
    }

    return widget.cvData!.first;
  }

  Map<String, dynamic>? _getCommonMap() {
    final common = _getFirstCvMap()?['common'];
    if (common is Map<String, dynamic>) {
      return common;
    }
    if (common is Map) {
      return common.map((key, value) => MapEntry(key.toString(), value));
    }
    return null;
  }

  Map<String, dynamic>? _getAboutContactMap() {
    final aboutSection = _getFirstCvMap()?['about_section'];
    final contact = aboutSection is Map ? aboutSection['contact'] : null;

    if (contact is Map<String, dynamic>) {
      return contact;
    }
    if (contact is Map) {
      return contact.map((key, value) => MapEntry(key.toString(), value));
    }

    return null;
  }

  Map<String, dynamic>? _getAboutSectionMap() {
    final aboutSection = _getFirstCvMap()?['about_section'];
    if (aboutSection is Map<String, dynamic>) {
      return aboutSection;
    }
    if (aboutSection is Map) {
      return aboutSection.map((key, value) => MapEntry(key.toString(), value));
    }
    return null;
  }

  String? _pickFirstNonEmptySource(List<dynamic> values) {
    for (final value in values) {
      final normalized = value?.toString().trim();
      if (normalized != null &&
          normalized.isNotEmpty &&
          normalized.toLowerCase() != 'null') {
        return normalized;
      }
    }
    return null;
  }

  String? _getEffectiveAboutImageSource() {
    if (widget.publicView) {
      return _pickFirstNonEmptySource([
        _aboutProfileImageOverride,
        _getAboutSectionMap()?['side_image1'],
        _getAboutSectionMap()?['image'],
        _getAboutSectionMap()?['profile_image'],
        _homeProfileImageOverride,
        _getCommonMap()?['profile_image1'],
        _getCommonMap()?['profileImage1'],
        _getFirstCvMap()?['profile_image1'],
        _getFirstCvMap()?['profileImage1'],
      ]);
    }

    return _pickFirstNonEmptySource([
      _aboutProfileImageOverride,
      _homeProfileImageOverride,
      _getCommonMap()?['profile_image1'],
      _getCommonMap()?['profileImage1'],
      _getFirstCvMap()?['profile_image1'],
      _getFirstCvMap()?['profileImage1'],
    ]);
  }

  bool _isValidUrl(String? value) {
    if (value == null) return false;
    final url = value.trim();
    return url.startsWith('http://') || url.startsWith('https://');
  }

  bool _hasItemsInSection({
    required List<String> sectionNames,
    required List<String> listKeys,
    required List<String> valueKeys,
  }) {
    if (widget.cvData == null) {
      return true;
    }

    final first = _getFirstCvMap();
    if (first == null) {
      return false;
    }

    bool hasListItems(List rawItems) {
      return rawItems.any((item) {
        if (item is! Map) return false;
        return valueKeys.any((key) {
          final value = item[key]?.toString().trim();
          return value != null &&
              value.isNotEmpty &&
              value.toLowerCase() != 'null';
        });
      });
    }

    for (final sectionName in sectionNames) {
      final section = first[sectionName];

      if (section is Map) {
        for (final listKey in listKeys) {
          final rawItems = section[listKey];
          if (rawItems is List && hasListItems(rawItems)) {
            return true;
          }
        }
      } else if (section is List && hasListItems(section)) {
        return true;
      }
    }

    return false;
  }

  bool _hasSkills() {
    return _hasItemsInSection(
      sectionNames: const ['skills_section', 'skills'],
      listKeys: const ['skills', 'items'],
      valueKeys: const ['name', 'title'],
    );
  }

  bool _hasEducation() {
    return _hasItemsInSection(
      sectionNames: const ['education_section', 'education'],
      listKeys: const ['education_list', 'education', 'items'],
      valueKeys: const ['level', 'degree', 'institution', 'school'],
    );
  }

  bool _hasProjects() {
    return _hasItemsInSection(
      sectionNames: const [
        'projects_section',
        'projects',
        'work',
        'work_section',
      ],
      listKeys: const ['projects', 'items', 'work'],
      valueKeys: const ['name', 'title'],
    );
  }

  bool _hasExperience() {
    return _hasItemsInSection(
      sectionNames: const ['experience', 'experience_section'],
      listKeys: const ['experience', 'items'],
      valueKeys: const ['company', 'role', 'title'],
    );
  }

  String? _getSocialUrl({
    required List<String> platformKeywords,
    required List<String> urlKeywords,
    String? overrideUrl,
    String? previewFallback,
  }) {
    if (overrideUrl != null) {
      return _isValidUrl(overrideUrl) ? overrideUrl.trim() : null;
    }

    final socialLinks = _getCommonMap()?['social_links'];

    if (socialLinks is List) {
      for (final link in socialLinks) {
        if (link is! Map) continue;

        final platform = link['platform']?.toString().toLowerCase() ?? '';
        final url = link['url']?.toString().trim() ?? '';

        if (!_isValidUrl(url)) continue;

        final matchesPlatform = platformKeywords.any(
          (keyword) => platform.contains(keyword),
        );
        final matchesUrl = urlKeywords.any(
          (keyword) => url.toLowerCase().contains(keyword),
        );

        if (matchesPlatform || matchesUrl) {
          return url;
        }
      }
    }

    return widget.cvData == null ? previewFallback : null;
  }

  String _getEmail() {
    return _pickFirstNonEmptyString([
      _aboutEmailOverride,
      _getCommonMap()?['email'],
      _getAboutContactMap()?['email'],
      _getFirstCvMap()?['email'],
    ], widget.cvData == null ? 'example@gmail.com' : '');
  }

  String _getContactRecipientEmail() {
    return _pickFirstNonEmptyString([
      _contactRecipientEmailOverride,
      _getCommonMap()?['contact_form_email'],
      _getCommonMap()?['contactFormEmail'],
      _getAboutContactMap()?['contact_form_email'],
      _getAboutContactMap()?['contactFormEmail'],
      _getCommonMap()?['email'],
      _getAboutContactMap()?['email'],
      _getFirstCvMap()?['email'],
    ], '');
  }

  bool _hasEmailFromCv() {
    if ((_aboutEmailOverride?.trim().isNotEmpty ?? false)) {
      return true;
    }

    if (widget.cvData == null) {
      return false;
    }

    return _pickFirstNonEmptyString([
      _getCommonMap()?['email'],
      _getAboutContactMap()?['email'],
      _getFirstCvMap()?['email'],
    ], '').isNotEmpty;
  }

  String _getPhone() {
    return _pickFirstNonEmptyString([
      _aboutPhoneOverride,
      _getCommonMap()?['phone'],
      _getAboutContactMap()?['phone'],
      _getFirstCvMap()?['phone'],
    ], widget.cvData == null ? '30000000' : '');
  }

  String _getLocation() {
    return _pickFirstNonEmptyString([
      _aboutLocationOverride,
      _getCommonMap()?['location'],
      _getAboutContactMap()?['location'],
      _getFirstCvMap()?['location'],
    ], widget.cvData == null ? 'Lahore, Pakistan' : '');
  }

  List<_DashboardSection> _buildVisibleSections() {
    final forcePreviewMode =
        widget.publicView || (widget.cvData != null && _isPreviewActive);
    final sections = <_DashboardSection>[
      _DashboardSection(
        label: 'Home',
        child: HomeScreen(
          cvData: widget.cvData,
          nameOverride: customName,
          onNameChanged: (value) {
            setState(() {
              customName = value.trim();
            });
          },
          onGreetingChanged: (value) {
            setState(() {
              _homeGreetingOverride = value.trim();
            });
          },
          onProfessionChanged: (value) {
            setState(() {
              _homeProfessionOverride = value.trim();
            });
          },
          onProfileImageChanged: (value) {
            setState(() {
              _homeProfileImageOverride = value;
            });
          },
          githubUrlOverride: _githubUrlOverride,
          linkedinUrlOverride: _linkedinUrlOverride,
          onGithubUrlChanged: (value) {
            setState(() {
              _githubUrlOverride = value;
            });
          },
          onLinkedinUrlChanged: (value) {
            setState(() {
              _linkedinUrlOverride = value;
            });
          },
          forcePreviewMode: forcePreviewMode,
        ),
      ),
      _DashboardSection(
        label: 'About',
        child: AboutsScreen(
          cvData: widget.cvData,
          profileImageSource: _getEffectiveAboutImageSource(),
          nameOverride: customName,
          onNameChanged: (value) {
            setState(() {
              customName = value.trim();
            });
          },
          onProfessionChanged: (value) {
            setState(() {
              _aboutProfessionOverride = value.trim();
            });
          },
          onAboutChanged: (value) {
            setState(() {
              _aboutDescriptionOverride = value.trim();
            });
          },
          onEmailChanged: (value) {
            setState(() {
              _aboutEmailOverride = value.trim();
            });
          },
          onLocationChanged: (value) {
            setState(() {
              _aboutLocationOverride = value.trim();
            });
          },
          onPhoneChanged: (value) {
            setState(() {
              _aboutPhoneOverride = value.trim();
            });
          },
          onProfileImageChanged: (value) {
            setState(() {
              _aboutProfileImageOverride = value;
            });
          },
          resumeUrlOverride: _resumeUrlOverride,
          onResumeUrlChanged: (value) {
            setState(() {
              _resumeUrlOverride = value;
            });
          },
          forcePreviewMode: forcePreviewMode,
        ),
      ),
    ];

    if (_hasSkills()) {
      sections.add(
        _DashboardSection(
          label: 'Skills',
          child: MainDashboardSkillsScreen(
            cvData: widget.cvData,
            onChanged: (value) {
              setState(() {
                _skillsOverride = _copyStringMapList(value);
              });
            },
            forcePreviewMode: forcePreviewMode,
          ),
        ),
      );
    }

    if (_hasEducation()) {
      sections.add(
        _DashboardSection(
          label: 'Education',
          child: MainDashboardEducationScreen(
            cvData: widget.cvData,
            onChanged: (value) {
              setState(() {
                _educationOverride = _copyStringMapList(value);
              });
            },
            forcePreviewMode: forcePreviewMode,
          ),
        ),
      );
    }

    if (_hasProjects()) {
      sections.add(
        _DashboardSection(
          label: 'Work',
          child: MainDashboardWorkScreen(
            cvData: widget.cvData,
            onChanged: (value) {
              setState(() {
                _projectsOverride = _copyStringMapList(value);
              });
            },
            forcePreviewMode: forcePreviewMode,
          ),
        ),
      );
    }

    if (_hasExperience()) {
      sections.add(
        _DashboardSection(
          label: 'Experience',
          child: MainDashboardExperienceScreen(
            cvData: widget.cvData,
            onChanged: (value) {
              setState(() {
                _experienceOverride = _copyStringMapList(value);
              });
            },
            forcePreviewMode: forcePreviewMode,
          ),
        ),
      );
    }

    sections.add(
      _DashboardSection(
        label: 'Contact',
        child: ContactScreen(
          isPreviewMode:
              widget.publicView || widget.cvData == null || _isPreviewActive,
          recipientEmail: _getContactRecipientEmail(),
          onRecipientEmailChanged: (value) {
            setState(() {
              _contactRecipientEmailOverride = value.trim();
            });
          },
        ),
      ),
    );

    return sections;
  }

  List<_DashboardNavItem> _buildNavigationItems(
    List<_DashboardSection> sections,
  ) {
    return List.generate(
      sections.length,
      (index) => _DashboardNavItem(label: sections[index].label, index: index),
    );
  }

  final ValueNotifier<int> menuIndexNotifier = ValueNotifier<int>(0);

  String? customName;
  String? customAppBarName;

  Future scrollTo({required int index}) async {
    if (itemScrollController.isAttached) {
      await itemScrollController.scrollTo(
        index: index,
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
      menuIndexNotifier.value = index;
    }
  }

  @override
  void initState() {
    super.initState();
    // ✅ Ensure scroll position set after first frame (DevTools safe)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (itemScrollController.isAttached) {
        itemScrollController.jumpTo(index: menuIndexNotifier.value);
      }
    });
  }

  @override
  void didUpdateWidget(covariant MainDashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData) {
      customName = null;
      customAppBarName = null;
      _homeGreetingOverride = null;
      _homeProfessionOverride = null;
      _homeProfileImageOverride = null;
      _aboutProfessionOverride = null;
      _aboutDescriptionOverride = null;
      _aboutEmailOverride = null;
      _aboutLocationOverride = null;
      _aboutPhoneOverride = null;
      _aboutProfileImageOverride = null;
      _resumeUrlOverride = null;
      _contactRecipientEmailOverride = null;
      _githubUrlOverride = null;
      _linkedinUrlOverride = null;
      _skillsOverride = null;
      _educationOverride = null;
      _projectsOverride = null;
      _experienceOverride = null;
      menuIndex = 0;
      menuIndexNotifier.value = 0;
    }
  }

  Future<void> _handleGeneratePublicUrl() async {
    if (widget.cvData == null || _isPublishingPublicUrl) {
      return;
    }

    setState(() {
      _isPublishingPublicUrl = true;
    });

    try {
      final snapshot = PortfolioShareSnapshot.buildMainDashboardSnapshot(
        context,
        widget.cvData!,
        nameOverride: customName,
        appBarNameOverride: customAppBarName,
        greetingOverride: _homeGreetingOverride,
        professionOverride: _homeProfessionOverride,
        aboutProfessionOverride: _aboutProfessionOverride,
        aboutDescriptionOverride: _aboutDescriptionOverride,
        emailOverride: _aboutEmailOverride,
        locationOverride: _aboutLocationOverride,
        phoneOverride: _aboutPhoneOverride,
        profileImage1Override: _homeProfileImageOverride,
        aboutImageOverride: _aboutProfileImageOverride,
        resumeUrlOverride: _resumeUrlOverride,
        contactRecipientEmailOverride: _contactRecipientEmailOverride,
        githubUrlOverride: _githubUrlOverride,
        linkedinUrlOverride: _linkedinUrlOverride,
        skillsOverride: _skillsOverride,
        educationOverride: _educationOverride,
        projectsOverride: _projectsOverride,
        experienceOverride: _experienceOverride,
      );
      final response = await SupabaseService().savePublicPortfolio(
        existingSlug: _publicPortfolioSlug,
        templateKey: PortfolioTemplateKeys.dashboard,
        portfolioData: snapshot,
        title: (customName?.trim().isNotEmpty ?? false)
            ? customName!.trim()
            : getName(),
      );
      final slug = (response['slug'] ?? '').toString();
      final url = SupabaseService().buildPublicPortfolioUrl(slug);

      if (!mounted) {
        return;
      }

      setState(() {
        _publicPortfolioSlug = slug;
      });

      await showPublicPortfolioLinkDialog(
        context,
        title: 'Portfolio URL Ready',
        url: url,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString()), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPublishingPublicUrl = false;
        });
      }
    }
  }

  Future<bool> _confirmPreviewExit() async {
    if (widget.cvData == null || !_isPreviewActive) {
      return true;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Leave Preview Mode?',
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'If you go back now, your unsaved edits will be discarded. Do you want to continue?',
            style: TextStyle(color: Colors.black87, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'Stay Here',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFF6500),
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(
                'Discard & Leave',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );

    return shouldLeave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final computedName = getName();
    final name = (customName?.trim().isNotEmpty ?? false)
        ? customName!.trim()
        : computedName;
    final computedAppBarName = getAppBarName();
    final appBarName = (customAppBarName?.trim().isNotEmpty ?? false)
        ? customAppBarName!.trim()
        : computedAppBarName;
    final visibleSections = _buildVisibleSections();
    final navigationItems = _buildNavigationItems(visibleSections);
    final screenList = <Widget>[
      ...visibleSections.map((section) => section.child),
      FooterScreen(
        onTap: (index) {
          scrollTo(index: index);
        },
        navigationItems: navigationItems
            .map((item) => {'label': item.label, 'index': item.index})
            .toList(),
        portfolioName: (customName?.trim().isNotEmpty ?? false)
            ? customName!.trim()
            : getName(),
        email: _getEmail(),
        phone: _getPhone(),
        location: _getLocation(),
        showEmailIcon: _hasEmailFromCv(),
        showTemplateSocialIcons: widget.cvData == null,
        githubUrl: _getSocialUrl(
          platformKeywords: const ['github'],
          urlKeywords: const ['github.com'],
          overrideUrl: _githubUrlOverride,
          previewFallback: '',
        ),
        linkedinUrl: _getSocialUrl(
          platformKeywords: const ['linkedin'],
          urlKeywords: const ['linkedin.com'],
          overrideUrl: _linkedinUrlOverride,
          previewFallback: '',
        ),
      ),
    ];
    final canTogglePreview = widget.cvData != null && !widget.publicView;
    final canEditName =
        widget.cvData != null && !_isPreviewActive && !widget.publicView;
    final canPublishUrl = widget.cvData != null && !widget.publicView;
    final isCompactAppBar = size.width < 800;
    final compactAppBarName = appBarName.length > 4
        ? '${appBarName.substring(0, 4)}...'
        : appBarName;

    return WillPopScope(
      onWillPop: _confirmPreviewExit,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.white, width: 1),
          ),
          titleSpacing: isCompactAppBar ? 8.0 : 24.0,
          backgroundColor: const Color.fromARGB(255, 4, 38, 66),
          toolbarHeight: isCompactAppBar ? 64.0 : 60.0,
          actions: isCompactAppBar
              ? [
                  if (canTogglePreview)
                    Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _isPreviewActive = !_isPreviewActive;
                          });
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xffFF6500),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          _isPreviewActive ? 'Edit Mode' : 'Preview',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  if (canPublishUrl)
                    IconButton(
                      onPressed: _handleGeneratePublicUrl,
                      tooltip: _isPublishingPublicUrl
                          ? 'Getting URL...'
                          : 'Get URL',
                      icon: const Icon(Icons.link, color: Colors.white),
                    ),
                  PopupMenuButton(
                    icon: Icon(
                      Icons.menu_sharp,
                      size: size.width < 320 ? 20.0 : 28.0,
                      color: AppColors.white,
                    ),
                    color: AppColors.bg,
                    position: PopupMenuPosition.under,
                    constraints: BoxConstraints.tightFor(
                      width: size.width * 0.9,
                    ),
                    itemBuilder: (BuildContext context) => navigationItems
                        .asMap()
                        .entries
                        .map(
                          (e) => PopupMenuItem(
                            onTap: () {
                              scrollTo(index: e.value.index);
                            },
                            child: Text(
                              e.value.label,
                              style: AppTextStyles.HeadingStyle(
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ]
              : null,
          title: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 800) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              compactAppBarName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.headerTextStyle(
                                fontsize: size.width < 320 ? 14.0 : 20.0,
                                color: AppColors.white,
                                fontWeight: FontWeight.w600,
                              ).copyWith(letterSpacing: 0.2),
                            ),
                          ),
                          if (canEditName)
                            IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                              visualDensity: VisualDensity.compact,
                              splashRadius: 14,
                              icon: const Icon(
                                Icons.edit,
                                color: Color(0xffFF6500),
                                size: 16,
                              ),
                              onPressed: _showAppBarNameEditDialog,
                              tooltip: 'Edit Name',
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                return Row(
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              appBarName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.headerTextStyle(
                                fontsize: 20,
                                color: AppColors.white,
                                fontWeight: FontWeight.w600,
                              ).copyWith(letterSpacing: 0.2),
                            ),
                          ),
                          if (canEditName)
                            IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                              visualDensity: VisualDensity.compact,
                              splashRadius: 14,
                              icon: Icon(
                                Icons.edit,
                                color: Color(0xffFF6500),
                                size: 16,
                              ),
                              onPressed: _showAppBarNameEditDialog,
                              tooltip: 'Edit Name',
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (canPublishUrl)
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: TextButton(
                              onPressed: _handleGeneratePublicUrl,
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xff042642),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              child: Text(
                                _isPublishingPublicUrl
                                    ? 'Getting URL...'
                                    : 'Get URL',
                              ),
                            ),
                          ),
                        if (canTogglePreview)
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  _isPreviewActive = !_isPreviewActive;
                                });
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: const Color(0xffFF6500),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              child: Text(
                                _isPreviewActive ? 'Edit Mode' : 'Preview',
                              ),
                            ),
                          ),
                        SizedBox(
                          height: 30.0,
                          width: size.width * 0.45,
                          child: ListView.separated(
                            separatorBuilder: (context, child) =>
                                SizedBox(width: 8.0),
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: navigationItems.length,
                            itemBuilder: (context, index) {
                              final item = navigationItems[index];
                              return InkWell(
                                onTap: () {
                                  scrollTo(index: item.index);
                                },
                                borderRadius: BorderRadius.circular(100.0),
                                onHover: (value) {
                                  final nextIndex = value ? index : 0;
                                  if (!mounted || menuIndex == nextIndex) {
                                    return;
                                  }
                                  setState(() {
                                    menuIndex = nextIndex;
                                  });
                                },
                                child: _buildNavBarAnimatedContainer(
                                  item.label,
                                  menuIndex == index ? true : false,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
            },
          ),
        ),
        body: SafeArea(
          child: ScrollablePositionedList.builder(
            itemCount: screenList.length,
            itemScrollController: itemScrollController,
            itemBuilder: (context, index) {
              return screenList[index];
            },
          ),
        ),
      ),
    );
  }

  void _showAppBarNameEditDialog() {
    final TextEditingController controller = TextEditingController(
      text: customAppBarName ?? getAppBarName(),
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: AlertDialog(
            backgroundColor: Colors.white,
            title: Text(
              "Change Name",
              style: TextStyle(
                color: Color(0xffFF6500),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            content: Form(
              key: _formKey,
              child: TextFormField(
                controller: controller,
                autofocus: true,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z .'-]")),
                ],
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  label: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Appbar Name',
                          style: kFormLabelStyle.copyWith(
                            color: Colors.black87,
                          ),
                        ),
                        TextSpan(text: ' *', style: kFormRequiredStyle),
                      ],
                    ),
                  ),
                  hintText: "Enter new name",
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.all(12),
                ),
                maxLength: 50,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Name cannot be empty';
                  }
                  final v = value.trim();
                  if (v.length < 2) {
                    return 'Name too short (min 2 chars)';
                  }
                  if (v.length > 50) {
                    return 'Name too long (max 50 chars)';
                  }
                  if (!RegExp(r"^[A-Za-z .'-]+$").hasMatch(v)) {
                    return 'Invalid characters in name';
                  }
                  return null;
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFF6500),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      customAppBarName = controller.text.trim();
                    });
                    context.pop();
                  }
                },
                child: Text(
                  "Save",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  AnimatedContainer _buildNavBarAnimatedContainer(String label, bool hover) {
    final baseWidth = label.length > 8 ? 110.0 : 80.0;
    return AnimatedContainer(
      alignment: Alignment.center,
      width: hover ? baseWidth + 8 : baseWidth,
      duration: Duration(milliseconds: 200),
      transform: hover ? onMenuHover : null,
      child: Text(
        label,
        style: AppTextStyles.HeadingStyle(
          fontsize: 15.0,
          fontWeight: FontWeight.bold,
          color: hover ? AppColors.Theme : AppColors.white,
        ),
      ),
    );
  }
}
