
import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_education_card.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class EducationScreen extends StatelessWidget {
  final List<Map<String, dynamic>>? cvData;
  
  const EducationScreen({super.key, this.cvData});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;

    // Extract education data from cvData or use defaults
    List<Map<String, dynamic>> defaultEducation = [
      {
        "title": "Matric",
        "school": "Govt Girls High School Lahore",
        "year": "2020-2022 | Completed",
      },
      {
        "title": "F.Sc Pre Medical",
        "school": "Govt Graduate College Samanabad Lahore",
        "year": "2022-2024 | Completed",
      },
      {
        "title": "BS Microbiology",
        "school": "University of Veterinary and Animal Sciences (UVAS), Lahore",
        "year": "2025 - Present | Ongoing",
      },
    ];

    List<Map<String, dynamic>> educationList = [];

    if (cvData?.isNotEmpty == true) {
      // Try to extract from JSON structure
      final educationSection = cvData![0]['education_section'] as Map?;
      if (educationSection != null && educationSection['education_list'] != null) {
        final rawEducation = educationSection['education_list'] as List?;
        if (rawEducation != null && rawEducation.isNotEmpty) {
          educationList = rawEducation.map((edu) {
            if (edu is Map) {
              return {
                "title": (edu['level'] ?? edu['title'] ?? '').toString(),
                "school": (edu['institution'] ?? edu['school'] ?? '').toString(),
                "year": (edu['years'] ?? edu['year'] ?? '').toString(),
              };
            }
            return {"title": "", "school": "", "year": ""};
          }).where((edu) => edu["title"].toString().isNotEmpty).toList();
        }
      }
    }

    // If no education data was extracted, use defaults
    if (educationList.isEmpty) {
      educationList = defaultEducation;
    }

    double cardHeight(double width) {
      if (width < 500) return 260.0;
      if (width < 900) return 300.0;
      return 350.0;
    }

    double cardWidth(double width) {
      if (width < 500) return width * 0.9;
      if (width < 900) return width * 0.45;
      return width * 0.3;
    }

    return SingleChildScrollView(
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Wrap(
              children: [
                Icon(
                  Icons.school,
                  size: s.width < 220 ? 35.0 : 50.0,
                  color: AppColors.light,
                ),
                SizedBox(width: s.width < 220 ? 5.0 : 10.0),
                CustomTextAlart(
                  "Education",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.HeadingStyle(
                    color: AppColors.black,
                      fontsize: s.width < 500
                      ? s.width < 220
                        ? 25.0
                        : 30.0
                      : 50.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: s.width < 217 ? 10.0 : 20.0),
            CustomTextAlart(
              "Education is the foundation that builds the path to endless possibilities.",
              textAlign: TextAlign.center,
                style: AppTextStyles.HeadingStyle(
                color: AppColors.light,
                fontWeight: FontWeight.w400,
                fontsize: s.width < 500 ? 16.0 : 20.0,
              ),
            ),
            SizedBox(height: s.width < 217 ? 10.0 : 20.0),

            // ✅ Centered Cards
            Align(
              alignment: Alignment.center,
              child: Wrap(
                spacing: 20.0,
                runSpacing: 20.0,
                alignment: WrapAlignment.center,
                children: educationList.map((item) {
                  return SizedBox(
                    width: cardWidth(s.width),
                    height: cardHeight(s.width),
                    child: CustomEducationCard(
                      height: cardHeight(s.width) * 0.5,
                      title: item["title"]!,
                      school: item["school"]!,
                      year: item["year"]!,
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 50.0),
          ],
        ),
      ),
    );
  }
}
