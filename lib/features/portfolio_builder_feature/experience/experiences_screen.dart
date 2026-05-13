
import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class ExperienceScreen extends StatelessWidget {
  final List<Map<String, dynamic>>? cvData;
  const ExperienceScreen({super.key, this.cvData});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;

    // Default experience in YOUR format
    final List<Map<String, dynamic>> defaultExperience = [
      {
        "company": "Devsinn Technologies",
        "role": "Flutter Developer",
        "description": "Developed cross-platform mobile apps using Flutter with Provider for state management. Designed clean, responsive UIs in collaboration with the design team. Integrated APIs to display and manage real-time data. Focused on creating fast, user-friendly apps for Android and iOS.",
        "companyLogo": "assets/images/devsinn.png",
        "companyWebsite": ""
      }
    ];
    
    bool hasExperience = false;
    List<Map<String, dynamic>> experienceList = [];
    
    // Check if in preview mode (cvData is null)
    final isPreviewMode = cvData == null;
    
    if (cvData?.isNotEmpty == true) {
      // Extract experience data from cvData using YOUR format
      final rawExperience = cvData![0]['experience'] as List?;
      if (rawExperience != null && rawExperience.isNotEmpty) {
        experienceList = rawExperience.map((exp) {
          if (exp is Map) {
            return {
              'company': (exp['company'] ?? '').toString(),
              'role': (exp['role'] ?? '').toString(),
              'duration': (exp['duration'] ?? '').toString(),
              'description': (exp['description'] ?? '').toString(),
              'companyLogo': (exp['companyLogo'] ?? 'assets/images/devsinn.png').toString(),
              'companyWebsite': (exp['companyWebsite'] ?? '').toString(),
            };
          }
          return {
            'company': '',
            'role': '',
            'duration': '',
            'description': '',
            'companyLogo': '',
            'companyWebsite': '',
          };
        }).where((exp) => exp['company'].toString().isNotEmpty).toList();
        
        hasExperience = experienceList.isNotEmpty;
      }
      
      // If no valid experience in JSON, don't show the section
      if (!hasExperience) {
        hasExperience = false;
        experienceList = [];
      }
    } else {
      // No JSON data - check if in preview mode
      if (isPreviewMode) {
        hasExperience = true; // Show in preview
        experienceList = defaultExperience; // Use default data
      } else {
        // Not preview mode and no JSON data - don't show section
        hasExperience = false;
        experienceList = [];
      }
    }

    // If no experience to show, return empty container
    if (!hasExperience || experienceList.isEmpty) {
      return Container();
    }

    int crossAxisCount(double width) {
      if (width < 500) return 1;
      if (width < 900) return 2;
      return 3;
    }

    double cardHeight(double width) {
      if (width < 500) return 280.0; // Increased for description
      if (width < 900) return 320.0;
      return 350.0;
    }

    double cardWidth(double width) {
      if (width < 500) return width * 0.9;
      if (width < 900) return width * 0.45;
      return width * 0.3;
    }

    return SingleChildScrollView(
      child: Container(
        color: AppColors.white,
        child: Column(
          children: [
            CustomTextAlart(
              "Experience",
              textAlign: TextAlign.center,
              style: AppTextStyles.HeadingStyle(
                color: AppColors.black,
                fontsize: s.width < 500 ? 30.0 : 40.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.0),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: experienceList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount(s.width),
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: cardWidth(s.width) / cardHeight(s.width),
              ),
              itemBuilder: (context, index) {
                final item = experienceList[index];
                final company = item['company'] as String;
                final role = item['role'] as String;
                final description = item['description'] as String;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    side: const BorderSide(color: AppColors.Theme, width: 2.0),
                  ),
                  elevation: 5,
                  child: Container(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Company Initial as Avatar
                        CircleAvatar(
                          radius: 30.0,
                          backgroundColor: AppColors.Theme,
                          child: Text(
                            company.isNotEmpty ? company[0] : "E",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 15.0),
                        
                        // Company Name
                        CustomTextAlart(
                          company,
                          style: AppTextStyles.headerTextStyle(
                            color: AppColors.Theme,
                            fontWeight: FontWeight.bold,
                            fontsize: s.width < 500
                                ? (s.width < 296 ? 16.0 : 20.0)
                                : 24.0,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        
                        // Role/Position
                        CustomTextAlart(
                          role,
                          style: AppTextStyles.simpletextStyle(
                            color: AppColors.black,
                            fontWeight: FontWeight.w600,
                            fontsize: s.width < 500
                                ? (s.width < 296 ? 14.0 : 16.0)
                                : 18.0,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        
                       
                        
                        const SizedBox(height: 12.0),
                        
                        // Description
                        if (description.isNotEmpty)
                          CustomTextAlart(
                            description,
                            style: AppTextStyles.monteseratStyle(
                              color: Colors.black87,
                              fontsize: s.width < 500
                                  ? (s.width < 296 ? 11.0 : 13.0)
                                  : 14.0,
                              fontWeight: FontWeight.normal,
                            ),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
