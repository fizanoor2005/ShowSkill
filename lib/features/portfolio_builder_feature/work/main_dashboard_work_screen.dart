import 'package:animate_do/animate_do.dart' show FadeInUpBig;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
    show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';
import 'package:url_launcher/url_launcher.dart';

final RegExp _dashboardProjectNameReg = RegExp(r'^[A-Za-z0-9 .\-]{3,100}$');

class MainDashboardWorkScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const MainDashboardWorkScreen({
    super.key,
    this.cvData,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<MainDashboardWorkScreen> createState() =>
      _MainDashboardWorkScreenState();
}

class _MainDashboardWorkScreenState extends State<MainDashboardWorkScreen> {
  int? hoveredIndex;
  bool _didInitialize = false;
  List<Map<String, String>> _projects = [];

  void _notifyChanged() {
    final payload = _projects
        .map(
          (project) => {
            'name': project['name'] ?? '',
            'description': project['description'] ?? '',
            'preview_url': project['preview_url'] ?? '',
          },
        )
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onChanged?.call(payload);
    });
  }

  @override
  void didUpdateWidget(covariant MainDashboardWorkScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cvData != widget.cvData) {
      _didInitialize = false;
    }
  }

  void _initializeProjects() {
    if (_didInitialize) return;
    _projects = _extractInitialProjects();
    _didInitialize = true;
    _notifyChanged();
  }

  List<Map<String, String>> _defaultProjects() {
    return [
      {
        "name": "Chatbot App",
        "description":
            "Built a responsive AI Chatbot using Flutter and Gemini API for real-time conversations.",
        "preview_url": "",
      },
      {
        "name": "Weather App",
        "description":
            "Developed a responsive Weather App using Flutter, REST API, and Provider for live weather updates.",
        "preview_url": "",
      },
      {
        "name": "Todo App",
        "description":
            "Built a responsive To-Do App using Flutter, Provider, SharedPreferences, and Lottie for task management.",
        "preview_url": "",
      },
    ];
  }

  List<Map<String, String>> _extractInitialProjects() {
    if (widget.cvData?.isNotEmpty == true) {
      final sectionNames = [
        'projects',
        'projects_section',
        'work',
        'work_section',
      ];

      for (final sectionName in sectionNames) {
        final sectionData = widget.cvData![0][sectionName];

        if (sectionData is Map) {
          const projectKeys = ['projects', 'items', 'work'];

          for (final projectKey in projectKeys) {
            final rawProjects = sectionData[projectKey] as List?;
            if (rawProjects != null && rawProjects.isNotEmpty) {
              final mapped = rawProjects
                  .where((project) {
                    if (project is Map) {
                      final name = (project['name'] ?? project['title'] ?? '')
                          .toString()
                          .trim();
                      return name.isNotEmpty;
                    }
                    return false;
                  })
                  .map((project) {
                    return {
                      'name': (project['name'] ?? project['title'] ?? '')
                          .toString()
                          .trim(),
                      'description':
                          (project['description'] ?? project['desc'] ?? '')
                              .toString()
                              .trim(),
                      'preview_url':
                          (project['preview_url'] ??
                                  project['url'] ??
                                  project['link'] ??
                                  '')
                              .toString()
                              .trim(),
                    };
                  })
                  .toList();

              if (mapped.isNotEmpty) return mapped;
            }
          }
        } else if (sectionData is List) {
          final mapped = sectionData
              .where((project) {
                if (project is Map) {
                  final name = (project['name'] ?? project['title'] ?? '')
                      .toString()
                      .trim();
                  return name.isNotEmpty;
                }
                return false;
              })
              .map((project) {
                return {
                  'name': (project['name'] ?? project['title'] ?? '')
                      .toString()
                      .trim(),
                  'description':
                      (project['description'] ?? project['desc'] ?? '')
                          .toString()
                          .trim(),
                  'preview_url':
                      (project['preview_url'] ??
                              project['url'] ??
                              project['link'] ??
                              '')
                          .toString()
                          .trim(),
                };
              })
              .toList();

          if (mapped.isNotEmpty) return mapped;
        }
      }

      return [];
    }

    return _defaultProjects();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  bool _isValidUrl(String url) {
    if (url.isEmpty || url == 'null') return false;
    return url.startsWith('http://') || url.startsWith('https://');
  }

  void _showProjectDialog({int? index}) {
    final isEdit = index != null;
    final initial = isEdit ? _projects[index] : null;
    final nameController = TextEditingController(text: initial?['name'] ?? '');
    final descController = TextEditingController(
      text: initial?['description'] ?? '',
    );
    final urlController = TextEditingController(
      text: initial?['preview_url'] ?? '',
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            isEdit ? "Edit Project" : "Add New Project",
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
                        RegExp(r"[A-Za-z0-9 .\-]"),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Project Name ',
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
                        return 'Project name required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 3) {
                        return 'Too short (min 3 chars)';
                      }
                      if (trimmed.length > 100) {
                        return 'Too long (max 100 chars)';
                      }
                      if (!_dashboardProjectNameReg.hasMatch(trimmed)) {
                        return 'Invalid characters in project name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: descController,
                    maxLines: 3,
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
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 500,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Description required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 20) {
                        return 'Too short (min 20 chars)';
                      }
                      if (trimmed.length > 500) {
                        return 'Too long (max 500 chars)';
                      }
                      if (trimmed.contains('<') || trimmed.contains('>')) {
                        return 'Invalid characters in description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: urlController,
                    decoration: const InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Preview URL (optional)",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 250,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return null;
                      }
                      final uri = Uri.tryParse(value.trim());
                      if (uri == null ||
                          !uri.hasScheme ||
                          uri.host.trim().isEmpty) {
                        return 'Enter a valid URL';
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
                  final updatedProject = {
                    'name': nameController.text.trim(),
                    'description': descController.text.trim(),
                    'preview_url': urlController.text.trim(),
                  };

                  setState(() {
                    if (isEdit) {
                      _projects[index] = updatedProject;
                    } else {
                      _projects.add(updatedProject);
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

  void _deleteProject(int index) {
    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Delete Project",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: const Text(
            "Are you sure you want to delete this project?",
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
                  _projects.removeAt(index);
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
    _initializeProjects();

    final size = MediaQuery.of(context).size;
    final isPreviewMode = widget.cvData == null || widget.forcePreviewMode;

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200.0),
        padding: size.width < 172
            ? const EdgeInsets.all(10.0)
            : const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextAlart(
                  "Latest",
                  style: AppTextStyles.HeadingStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontsize: size.width < 600 ? 28.0 : 45.0,
                  ),
                ),
                CustomTextAlart(
                  " Projects",
                  style: AppTextStyles.monteseratStyle(
                    color: AppColors.Theme,
                    fontWeight: FontWeight.bold,
                    fontsize: size.width < 600 ? 28.0 : 45.0,
                  ),
                ),
              ],
            ),
            SizedBox(height: size.width < 172 ? 10.0 : 20.0),
            if (_projects.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Text(
                  isPreviewMode
                      ? 'No projects available'
                      : 'No projects added yet',
                  style: AppTextStyles.HeadingStyle(
                    color: Colors.grey,
                    fontsize: 18,
                  ),
                ),
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 18.0,
                runSpacing: 18.0,
                children: List.generate(_projects.length, (index) {
                  final project = _projects[index];
                  final previewUrl = project["preview_url"] ?? '';
                  final hasUrl = _isValidUrl(previewUrl);
                  final name = project["name"] ?? 'Project';
                  final description = project["description"] ?? '';
                  final cardWidth = size.width > 1000
                      ? 320.0
                      : size.width > 600
                      ? 280.0
                      : size.width * 0.9;

                  return SizedBox(
                    width: cardWidth,
                    child: Stack(
                      children: [
                        InkWell(
                          onTap: hasUrl ? () => _launchUrl(previewUrl) : null,
                          onHover: hasUrl
                              ? (hovering) {
                                  final nextIndex = hovering ? index : null;
                                  if (!mounted || hoveredIndex == nextIndex) {
                                    return;
                                  }
                                  setState(() {
                                    hoveredIndex = nextIndex;
                                  });
                                }
                              : null,
                          child: FadeInUpBig(
                            duration: const Duration(milliseconds: 1200),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0xffFFFFFF),
                                    Color(0xffFFF8F3),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(18.0),
                                border: Border.all(
                                  color: hoveredIndex == index && hasUrl
                                      ? AppColors.Theme
                                      : const Color(0x26FF6500),
                                  width: hoveredIndex == index && hasUrl
                                      ? 2
                                      : 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 12.0,
                                    offset: const Offset(0, 5.0),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  16,
                                  16,
                                  14,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 6),
                                    Text(
                                      name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.HeadingStyle(
                                        color: AppColors.black,
                                        fontsize: size.width < 240
                                            ? 18.0
                                            : 22.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      description.isNotEmpty
                                          ? description
                                          : 'No project description added yet.',
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.HeadingStyle(
                                        color: AppColors.black.withOpacity(0.8),
                                        fontsize: size.width < 229
                                            ? 14.0
                                            : 15.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    if (hasUrl)
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Container(
                                          height: 38.0,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14.0,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10.0,
                                            ),
                                            color: AppColors.bg,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons.open_in_new,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 6),
                                              CustomTextAlart(
                                                "View",
                                                style:
                                                    AppTextStyles.HeadingStyle(
                                                      color: AppColors.white,
                                                      fontsize: size.width < 220
                                                          ? 15.0
                                                          : 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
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
                                      _showProjectDialog(index: index),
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
                                  onPressed: () => _deleteProject(index),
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
            if (!isPreviewMode) ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(right: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () => _showProjectDialog(),
                      tooltip: "Add Project",
                      backgroundColor: const Color(0xffFF6500),
                      child: const Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
