import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart' show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class SkillScreen extends StatelessWidget {
  final List<Map<String, dynamic>>? cvData;
  const SkillScreen({super.key, this.cvData});

  // Function to check if image is from network or assets
  bool _isNetworkImage(String url) {
    return url.startsWith('http://') || 
           url.startsWith('https://') ||
           url.startsWith('www.');
  }

  // Function to check if URL is an SVG
  bool _isSvgImage(String url) {
    return url.toLowerCase().endsWith('.svg');
  }

  // Function to build skill icon with proper error handling
  Widget _buildSkillIcon(String iconUrl, double size, BuildContext context) {
    // Check if the icon URL is empty or null
    if (iconUrl.isEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundColor: AppColors.bg, // Using your app color
        child: Icon(
          Icons.code,
          size: size * 0.7,
          color: Colors.white,
        ),
      );
    }

    // Check if it's a network image
    if (_isNetworkImage(iconUrl)) {
      // Check if it's an SVG
      if (_isSvgImage(iconUrl)) {
        return CircleAvatar(
          radius: size / 2,
          backgroundColor: Colors.white,
          child: SvgPicture.network(
            iconUrl,
            height: size * 0.7,
            width: size * 0.7,
            placeholderBuilder: (context) => CircularProgressIndicator(
              strokeWidth: 2,
            ),
          
          ),
        );
      } else {
        // Regular network image (PNG, JPG, etc.)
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
                return Icon(
                  Icons.code,
                  size: size * 0.7,
                );
              },
            ),
          ),
        );
      }
    } else {
      // Local asset image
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
              return Icon(
                Icons.code,
                size: size * 0.7,
              );
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var s = MediaQuery.of(context).size;

    // Default skills for preview mode
    final defaultSkills = [
      {
        "name": "Flutter",
        "icon": "https://arham-portfolio-phi.vercel.app/static/media/arhamflutter.ae7f97aae26959fefbe7.png"
      },
      {
        "name": "Provider",
        "icon": "https://static.vecteezy.com/system/resources/previews/001/871/258/non_2x/illustration-for-cloud-provider-for-network-internet-connection-communication-hosting-server-data-center-design-can-be-used-for-landing-page-template-ui-ux-web-website-banner-flyer-free-vector.jpg"
      },
      {
        "name": "Dart",
        "icon": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOZdMC_FB3iUt9yQZujx9L8Etp5FdbP75UJQ&s"
      },
      {
        "name": "GitHub",
        "icon": "https://img.icons8.com/fluent-systems-regular/512/228BE6/github.png"
      },
      {
        "name": "MVC",
        "icon": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTURXtRLQ0OOcOdB_MvvfI3ZEYONoEBPjPrDg&s"
      },
      {
        "name": "REST API",
        "icon": "https://img.icons8.com/external-flaticons-flat-flat-icons/512/external-api-web-development-flaticons-flat-flat-icons.png"
      },
      {
        "name": "Postman",
        "icon": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQHVAKk9F6iM2_JNGAAPV1mSBQB1o525qiDzN7A9SYwA29DVy2WFmWakzvdOMcndalaA&usqp=CAU"
      },
      {
        "name": "Git",
        "icon": "https://img.icons8.com/color/512/git.png"
      },
      {
        "name": "VS Code",
        "icon": "https://img.icons8.com/fluent/512/visual-studio-code-2019.png"
      },
      {
        "name": "Canva",
        "icon": "https://images-eds-ssl.xboxlive.com/image?url=4rt9.lXDC4H_93laV1_eHHFT949fUipzkiFOBH3fAiZZUCdYojwUyX2aTonS1aIwMrx6NUIsHfUHSLzjGJFxxo4K81Ei7WzcnqEk8W.MgwY5h6KNeSLSGHeDWlVnASafgeaLKpe.fY9O4ULbqDB.3NzP5yjlrsyDzAm792PDQvE-&format=source"
      },
    ];

    // Skills logic
    final isPreviewMode = cvData == null;
    bool hasSkills = false;
    List<Map<String, dynamic>> skillsList = [];

    if (cvData?.isNotEmpty == true) {
      // User has provided JSON data
      final skillsData = cvData![0]['skills_section']?['skills'] as List?;
      if (skillsData != null && skillsData.isNotEmpty) {
        // Filter and validate skills
        skillsList = skillsData.where((skill) {
          if (skill is Map) {
            final name = (skill['name'] ?? '').toString().trim();
            final icon = (skill['icon'] ?? '').toString().trim();
            return name.isNotEmpty;
            // Note: We don't require icon to be non-empty anymore
            // We'll show a placeholder if icon is empty
          }
          return false;
        }).map((skill) {
          return {
            'name': (skill['name'] ?? '').toString().trim(),
            'icon': (skill['icon'] ?? '').toString().trim(),
          };
        }).toList();
        
        hasSkills = skillsList.isNotEmpty;
      }
      
      // If no valid skills in JSON, don't show the section
      if (!hasSkills) {
        return Container();
      }
    } else {
      // No JSON data - check if in preview mode
      if (isPreviewMode) {
        hasSkills = true; // Show in preview
        skillsList = defaultSkills; // Use default data
      } else {
        // Not preview mode and no JSON data - don't show section
        return Container();
      }
    }

    // If no skills to show, return empty container
    if (!hasSkills || skillsList.isEmpty) {
      return Container();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // ----------- Small Screen Layout -----------
        if (constraints.maxWidth < 935) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FadeInUp(
                duration: const Duration(milliseconds: 1400),
                child: Container(
                  color: Color(0xff01478C),
                  width: s.width ,
                  padding: const EdgeInsets.symmetric(
                    vertical: 40.0,
                    horizontal: 20.0,
                  ),
                  child: Column(
                    children: [
                      Wrap(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomTextAlart(
                            "My ",
                            style: AppTextStyles.HeadingStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontsize: s.width < 440 ? 35.0 : 45.0,
                            ),
                          ),
                          CustomTextAlart(
                            "Skills",
                            style: AppTextStyles.monteseratStyle(
                               color: Color(0xff1FF52D),
                              // color: AppColors.bg,
                              fontWeight: FontWeight.bold,
                              fontsize: s.width < 440 ? 35 : 45,
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 40.0),
                      
                      // Skills grid with improved image handling
                      Wrap(
                        spacing: 20.0,
                        runSpacing: 20.0,
                        alignment: WrapAlignment.center,
                        children: skillsList.map((skill) {
                          final skillName = skill['name'] as String;
                          final skillIcon = skill['icon'] as String;
                          
                          return Container(
                            height: 140.0,
                            width: 140.0,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10.0,
                                  offset: Offset(0.0, 4.0),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildSkillIcon(skillIcon, 56.0, context),
                                SizedBox(height: 12.0),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: CustomTextAlart(
                                    skillName,
                                    style: TextStyle(
                                      fontFamily: 'opensans',
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        // ----------- Large Screen Layout -----------
        else {
          return Column(
            children: [
              FadeInUp(
                duration: const Duration(milliseconds: 1400),
                child: Container(
                  color: Color(0xff01478C),
                  width: s.width ,
                  padding: const EdgeInsets.symmetric(
                    vertical: 60.0,
                    horizontal: 40.0,
                  ),
                  child: Column(
                    children: [
                      Wrap(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomTextAlart(
                            "My ",
                            style: AppTextStyles.HeadingStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontsize: s.width < 440 ? 35 : 45,
                            ),
                          ),
                          CustomTextAlart(
                            "Skills",
                            style: AppTextStyles.monteseratStyle( color: Color(0xff1FF52D),
                              // color: AppColors.bg,
                              fontWeight: FontWeight.bold,
                              fontsize: s.width < 440 ? 35 : 45,
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 60.0),

                      // Skills grid with improved image handling
                      Wrap(
                        spacing: 40.0,
                        runSpacing: 30.0,
                        alignment: WrapAlignment.center,
                        children: skillsList.map((skill) {
                          final skillName = skill['name'] as String;
                          final skillIcon = skill['icon'] as String;
                          
                          return Container(
                            height: 160.0,
                            width: 160.0,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 15.0,
                                  offset: Offset(0.0, 6.0),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildSkillIcon(skillIcon, 64.0, context),
                                SizedBox(height: 16.0),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                  child: CustomTextAlart(
                                    skillName,
                                    style: TextStyle(
                                      fontFamily: 'opensans',
                                      fontSize: 16.0,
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
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
      },
    );
  }
}
