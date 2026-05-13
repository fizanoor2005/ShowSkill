import 'package:showskill/core/uitls/app_colour.dart';
import 'package:flutter/material.dart';

class Card8Preview extends StatelessWidget {
  const Card8Preview({super.key});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;

    // Define all the data locally within this method
    final String nameLine1 = 'ARHAM SARWAR';
    final String phone = "+92 300 0000000";
    final String email = "arhamsarwar@gmail.com";
    final String linkedIn = "Linkedin/arhamsarwar";
    final String title = 'Senior Flutter Developer';
    final String summary =
        "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications that drive innovation.";

    final List<Map<String, dynamic>> education = [
      {
        'degree': 'Bachelor of Science in Computer Science (BSCS)',
        'institution': 'University of Central Punjab (UCP)',
        'period': '2019 - 2023',
        'details':
            'Graduated with strong academic standing and practical expertise in Flutter',
      },
      {
        'degree': 'Intermediate in Pre-Engineering',
        'institution': 'Punjab Group of Colleges, Lahore',
        'period': '2017 - 2019',
        'details': 'Focused on mathematics and computer science foundations',
      },
    ];

    final List<Map<String, dynamic>> experience = [
      {
        'title':
            'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
        'company': 'Securehops | www.securehops.com',
        'period': 'Sept 2023 - Jan 2025',
        'description':
            'Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.',
      },
      {
        'title': 'Team Lead (Flutter + Backend) [Promoted]',
        'company': 'Securehops | www.securehops.com',
        'period': 'Jan 2023 - Jan 2025',
        'description':
            'Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.',
      },
    ];

    final List<Map<String, dynamic>> skills = [
      {
        'category': 'Mobile Development',
        'items': [
          'Flutter & Dart',
          'Cross-Platform Development',
          'iOS & Android',
        ],
      },
      {
        'category': 'Backend & APIs',
        'items': ['Node.js', 'Laravel', 'REST APIs', 'GraphQL', 'Express.js'],
      },
      {
        'category': 'Firebase Suite',
        'items': [
          'Auth',
          'Firestore',
          'Storage',
          'Cloud Functions',
          'Messaging',
        ],
      },
    ];

    final List<Map<String, dynamic>> projects = [
      {
        'title': 'Sendsorta',
        'type': 'Complete Functional App',
        'description':
            'SENDSORTA is a dedicated parent-care app providing guidance, education, and empowerment for families with special needs children.',
      },
      {
        'title': 'Griot Connects',
        'type': 'Complete Functional App',
        'description':
            'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place.',
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: s.width * 0.95,
                    constraints: BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Header
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: AssetImage("assets/images/rs.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    nameLine1,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Sora",
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    title,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                  SizedBox(height: 12),
                                  Text(phone, style: TextStyle(fontSize: 10)),
                                  Text(email, style: TextStyle(fontSize: 10)),
                                  Text(
                                    linkedIn,
                                    style: TextStyle(fontSize: 10),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),

                        /// Professional Summary
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Heading on left
                            SizedBox(
                              width: 120,
                              child: _buildSectionHeader(
                                "PROFESSIONAL SUMMARY",
                              ),
                            ),
                            SizedBox(width: 20),

                            /// Content on right
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8),
                                  Text(
                                    summary,
                                    style: TextStyle(fontSize: 10, height: 1.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 25),

                        /// Education
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Heading on left
                            SizedBox(
                              width: 120,
                              child: _buildSectionHeader("EDUCATION"),
                            ),
                            SizedBox(width: 20),

                            /// Content on right
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8),
                                  ...education.map(
                                    (edu) => _buildEduEntryUI(
                                      school: edu['degree']!,
                                      location: edu['institution']!,
                                      date: edu['period']!,
                                      detail: edu['details']!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        /// Experience
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Heading on left
                            SizedBox(
                              width: 120,
                              child: _buildSectionHeader("EXPERIENCE"),
                            ),
                            SizedBox(width: 20),

                            /// Content on right
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8),
                                  ...experience.map(
                                    (exp) => _buildJobEntryUI(
                                      title: exp['title']!,
                                      location: exp['company']!,
                                      date: exp['period']!,
                                      description: exp['description']!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        /// Skills
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Heading on left
                            SizedBox(
                              width: 120,
                              child: _buildSectionHeader("SKILLS"),
                            ),
                            SizedBox(width: 20),

                            /// Content on right
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8),
                                  ...skills.map(
                                    (skill) => _buildSkillsEntryUI(
                                      category: skill['category']!,
                                      items: skill['items']!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        /// Projects
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Heading on left
                            SizedBox(
                              width: 120,
                              child: _buildSectionHeader("PROJECTS"),
                            ),
                            SizedBox(width: 20),

                            /// Content on right
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8),
                                  ...projects.map(
                                    (p) => _buildProjectEntryUI(
                                      title: p['title']!,
                                      type: p['type']!,
                                      description: p['description']!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),

                  /// Template Info Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xfff5f5f5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: _getTemplateColor(8).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _getTemplateColor(8).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Modern',
                                style: TextStyle(
                                  color: _getTemplateColor(8),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Sora',
                                ),
                              ),
                            ),
                            Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryPurple.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: AppColors.primaryPurple,
                                    size: 16,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'Selected',
                                    style: TextStyle(
                                      color: AppColors.primaryPurple,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Sora',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Modern Professional',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            fontFamily: 'Sora',
                            color: AppColors.textPrimary,
                            height: 1.3,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Professional resume layout with modern design, perfect for tech industry and creative roles',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 15,
                            fontFamily: 'Sora',
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildCustomizeButton(8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomizeButton(int templateId) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10), // Smaller padding
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Text(
          'Customize This Template',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10, // Smaller font
            fontWeight: FontWeight.w600,
            fontFamily: 'Sora',
          ),
        ),
      ),
    );
  }

  Color _getTemplateColor(int templateId) {
    final colors = [
      AppColors.primaryPurple,
      AppColors.primaryOrange,
      const Color(0xFF00A86B), // Green
      const Color(0xFF2196F3), // Blue
      const Color(0xFF9C27B0), // Purple
      const Color(0xFFF44336), // Red
      const Color(0xFF607D8B), // Blue Grey
      const Color(0xFFFF9800), // Amber
      const Color(0xFF795548), // Brown
      const Color(0xFF009688), // Teal
    ];
    return colors[templateId % colors.length];
  }

  // // Helper Methods
  Widget _buildSectionHeader(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(height: 1, width: double.infinity, color: Color(0xffA2383F)),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            fontFamily: "Sora",
            color: Color(0xffA2383F),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsEntryUI({
    required String category,
    required List<String> items,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: items
                .map(
                  (item) => Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Color(0xffA2383F).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Color(0xffA2383F).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      item,
                      style: TextStyle(fontSize: 11, color: Color(0xffA2383F)),
                    ),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: 12),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildEduEntryUI({
    required String school,
    required String location,
    required String date,
    required String detail,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  school,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              Text(date, style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          SizedBox(height: 2),
          Text(
            location,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),
          SizedBox(height: 2),
          Text(detail, style: TextStyle(fontSize: 11)),
          SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildJobEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
  }) {
    final lines = description
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              Text(date, style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          SizedBox(height: 2),
          Text(
            location,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),
          SizedBox(height: 4),
          if (lines.length <= 1)
            Text(description, style: TextStyle(fontSize: 11))
          else
            ...lines.map((line) => Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3, right: 6),
                    child: Container(
                      width: 3,
                      height: 3,
                      decoration: const BoxDecoration(
                        color: Color(0xffA2383F),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(child: Text(line, style: TextStyle(fontSize: 11))),
                ],
              ),
            )),
          SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // Helper method for skill entries
  Widget _buildSkillEntryUI({
    required String skill,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              skill,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(description, style: TextStyle(fontSize: 10)),
          ),
        ],
      ),
    );
  }

  // Helper method for project entries
  Widget _buildProjectEntryUI({
    required String title,
    required String type,
    required String description,
  }) {
    final lines = description
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                type,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          if (lines.length <= 1)
            Text(description, style: TextStyle(fontSize: 11))
          else
            ...lines.map((line) => Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3, right: 6),
                    child: Container(
                      width: 3,
                      height: 3,
                      decoration: const BoxDecoration(
                        color: Color(0xffA2383F),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(child: Text(line, style: TextStyle(fontSize: 11))),
                ],
              ),
            )),
          SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }
}
