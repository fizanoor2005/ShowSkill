import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_colors.dart' show AppColors;
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class SkillsScreen extends StatelessWidget {
  final List<Map<String, dynamic>>? cvData;
  const SkillsScreen({super.key, this.cvData});

  // Check if this section should be visible
  static bool shouldShowSection(List<Map<String, dynamic>>? cvData) {
    if (cvData == null || cvData.isEmpty) return false;
    
    try {
      final skillsData = cvData[0]['skills_section']?['skills'] as List?;
      if (skillsData != null && skillsData.isNotEmpty) {
        // Check if at least one skill has a name
        return skillsData.any((skill) {
          if (skill is Map) {
            final name = (skill['name'] ?? '').toString().trim();
            return name.isNotEmpty;
          }
          return false;
        });
      }
    } catch (e) {
      print('Error checking skills section: $e');
    }
    
    return false;
  }

  // Get skills data
  List<Map<String, dynamic>> _getSkillsData() {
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
    ];

    if (cvData?.isNotEmpty == true) {
      final skillsData = cvData![0]['skills_section']?['skills'] as List?;
      if (skillsData != null && skillsData.isNotEmpty) {
        // Filter valid skills
        return skillsData.where((skill) {
          if (skill is Map) {
            final name = (skill['name'] ?? '').toString().trim();
            return name.isNotEmpty;
          }
          return false;
        }).map((skill) {
          return {
            'name': (skill['name'] ?? '').toString().trim(),
            'icon': (skill['icon'] ?? '').toString().trim(),
          };
        }).toList();
      }
    }
    
    return []; // Return empty if no valid skills
  }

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
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.bg,
        ),
        child: Icon(
          Icons.code,
          size: size * 0.6,
          color: Colors.white,
        ),
      );
    }

    // Check if it's a network image
    if (_isNetworkImage(iconUrl)) {
      // Check if it's an SVG
      if (_isSvgImage(iconUrl)) {
        try {
          return Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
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
        } catch (e) {
          return _buildFallbackIcon(size);
        }
      } else {
        // Regular network image (PNG, JPG, etc.)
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
    } else {
      // Local asset image
      try {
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
      } catch (e) {
        return _buildFallbackIcon(size);
      }
    }
  }

  Widget _buildFallbackIcon(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.bg,
      ),
      child: Icon(
        Icons.code,
        size: size * 0.6,
        color: Colors.white,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skillsList = _getSkillsData();
    
    // If no skills, return empty container (won't show in navigation)
    if (skillsList.isEmpty) {
      return Container();
    }

    var s = MediaQuery.of(context).size;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 935;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FadeInUp(
              duration: const Duration(milliseconds: 1400),
              child: Container(
                width: isSmallScreen ? s.width * 0.9 : s.width * 0.8,
                padding: EdgeInsets.symmetric(
                  vertical: isSmallScreen ? 40 : 60,
                  horizontal: isSmallScreen ? 20 : 40,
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
                            color: isSmallScreen ? AppColors.Theme : AppColors.bg,
                            fontWeight: FontWeight.bold,
                            fontsize: isSmallScreen ? 35 : 45,
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: isSmallScreen ? 40 : 60),
                    
                    // Skills grid
                    Wrap(
                      spacing: isSmallScreen ? 20 : 40,
                      runSpacing: isSmallScreen ? 20 : 30,
                      alignment: WrapAlignment.center,
                      children: skillsList.map((skill) {
                        final skillName = skill['name'] as String;
                        final skillIcon = skill['icon'] as String;
                        final iconSize = isSmallScreen ? 56.0 : 64.0;
                        
                        return AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          height: isSmallScreen ? 140 : 160,
                          width: isSmallScreen ? 140 : 160,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: isSmallScreen ? 10 : 15,
                                offset: Offset(0, isSmallScreen ? 4 : 6),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () {
                                // Optional: Add skill detail view
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildSkillIcon(skillIcon, iconSize, context),
                                  SizedBox(height: isSmallScreen ? 12 : 16),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: isSmallScreen ? 8 : 12,
                                    ),
                                    child: Text(
                                      skillName,
                                      style: TextStyle(
                                        fontFamily: 'opensans',
                                        fontSize: isSmallScreen ? 14 : 16,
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
                        );
                      }).toList(),
                    ),
                    
                    // Empty state (won't show since we return Container above)
                    if (skillsList.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Text(
                          'No skills added yet',
                          style: AppTextStyles.HeadingStyle(
                            color: Colors.grey,
                            fontsize: 18,
                          ),
                        ),
                      ),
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
