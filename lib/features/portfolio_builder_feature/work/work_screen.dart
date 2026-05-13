import 'package:animate_do/animate_do.dart' show FadeInUpBig;

import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart'
    show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:url_launcher/url_launcher.dart';

class WorkScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? cvData;
  const WorkScreen({super.key, this.cvData});

  @override
  State<WorkScreen> createState() => _WorkScreenState();
}

class _WorkScreenState extends State<WorkScreen> {
  int? hoveredIndex;

  List<Map<String, dynamic>> projects = [];
  bool hasProjects = false;

  @override
  void initState() {
    super.initState();
    _initializeProjects();
  }

  void _initializeProjects() {
    // Reset
    projects = [];
    hasProjects = false;

    // Check if in preview mode (cvData is null)
    final isPreviewMode = widget.cvData == null;

    if (widget.cvData?.isNotEmpty == true) {
      // Try multiple possible JSON structures
      final sectionNames = [
        'projects',
        'projects_section',
        'work',
        'work_section',
      ];

      for (var sectionName in sectionNames) {
        final sectionData = widget.cvData![0][sectionName];

        if (sectionData is Map) {
          // Try different possible keys for projects array
          final projectKeys = ['projects', 'items', 'work'];

          for (var projectKey in projectKeys) {
            final rawProjects = sectionData[projectKey] as List?;
            if (rawProjects != null && rawProjects.isNotEmpty) {
              projects = rawProjects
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

              hasProjects = projects.isNotEmpty;
              if (hasProjects) return; // Exit if found valid projects
            }
          }
        } else if (sectionData is List) {
          // If the section itself is an array
          projects = sectionData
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

          hasProjects = projects.isNotEmpty;
          if (hasProjects) return; // Exit if found valid projects
        }
      }

      // If no valid projects found in JSON, don't show anything
      hasProjects = false;
      projects = [];
    } else {
      // No JSON data
      if (isPreviewMode) {
        // Show default projects only in preview mode
        projects = [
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
        hasProjects = true;
      } else {
        // Not preview mode and no JSON data - don't show
        hasProjects = false;
        projects = [];
      }
    }
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  bool _isValidUrl(String url) {
    if (url.isEmpty || url == 'null') return false;
    return url.startsWith('http://') || url.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    // Check if we should show this section
    if (!hasProjects || projects.isEmpty) {
      return Container();
    }

    final s = MediaQuery.of(context).size;

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200.0),
        padding: s.width < 172 ? EdgeInsets.all(10.0) : EdgeInsets.all(16.0),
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
                    fontsize: s.width < 600 ? 28.0 : 45.0,
                  ),
                ),
                CustomTextAlart(
                  " Projects",
                  style: AppTextStyles.monteseratStyle(
                    color: AppColors.Theme,
                    fontWeight: FontWeight.bold,
                    fontsize: s.width < 600 ? 28.0 : 45.0,
                  ),
                ),
              ],
            ),

            SizedBox(height: s.width < 172 ? 10.0 : 20.0),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: s.width > 1000
                    ? 3
                    : s.width > 600
                    ? 2
                    : 1,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 1.0,
              ),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];
                final previewUrl = project["preview_url"]?.toString() ?? '';
                final hasUrl = _isValidUrl(previewUrl);
                final name = project["name"]?.toString() ?? 'Project';
                final description = project["description"]?.toString() ?? '';

                return InkWell(
                  onTap: hasUrl ? () => _launchUrl(previewUrl) : null,
                  onHover: hasUrl
                      ? (hovering) {
                          final nextIndex = hovering ? index : null;
                          if (!mounted || hoveredIndex == nextIndex) return;
                          setState(() {
                            hoveredIndex = nextIndex;
                          });
                        }
                      : null,
                  child: FadeInUpBig(
                    duration: const Duration(milliseconds: 1200),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10.0,
                            offset: const Offset(0, 4.0),
                          ),
                        ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(16.0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10.0,
                              offset: const Offset(0, 4.0),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Project Title with BG (always visible at bottom)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12.0,
                                  horizontal: 16.0,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.white.withOpacity(0.9),
                                  borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(16.0),
                                  ),
                                ),
                                child: CustomTextAlart(
                                  name,
                                  style: AppTextStyles.HeadingStyle(
                                    color: AppColors.black,
                                    fontsize: s.width < 240 ? 20.0 : 24.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            // Hover Overlay
                            Positioned.fill(
                              child: AnimatedOpacity(
                                opacity: hoveredIndex == index && hasUrl
                                    ? 1
                                    : 0,
                                duration: const Duration(milliseconds: 300),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16.0),
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.white.withOpacity(0.9),
                                        AppColors.bg.withOpacity(0.8),
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          CustomTextAlart(
                                            description,
                                            style: AppTextStyles.HeadingStyle(
                                              color: AppColors.white,
                                              fontsize: s.width < 229
                                                  ? s.width < 187
                                                        ? 12.0
                                                        : 14.0
                                                  : 16.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          const SizedBox(height: 20.0),
                                          // View Button - Only show if URL exists
                                          if (hasUrl)
                                            Container(
                                              height: 35.0,
                                              width: 80.0,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                                color: AppColors.bg,
                                              ),
                                              child: Center(
                                                child: CustomTextAlart(
                                                  "View",
                                                  style:
                                                      AppTextStyles.HeadingStyle(
                                                        color: AppColors.white,
                                                        fontsize: s.width < 220
                                                            ? 16.0
                                                            : 18.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
