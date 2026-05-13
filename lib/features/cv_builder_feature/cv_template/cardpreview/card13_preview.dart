import 'package:showskill/core/uitls/app_colour.dart';
import 'package:flutter/material.dart';

class Card13Preview extends StatelessWidget {
  const Card13Preview({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    // Define all the data locally within this method
    final String name = 'ARHAM SARWAR';
    final String location = 'Punjab, Pakistan';
    final String email = 'arhamsarwar786@gmail.com';
    final String phone = '+92 308 4695012';
    final String linkedIn = 'Linkedin/arham-sarwar-a1b56b176';

    final String profileSummary =
        'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions.Passionate about building scalable, high-quality applications that drive innovation.';

    // Education data
    final List<Map<String, dynamic>> education = [
      {
        'degree': 'Bachelors in Information Technology',
        'institution': 'University of Punjab Lahore',
        'period': '2019 - 2023',
        'details':
            'BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, AI and systems development.',
      },
      {
        'degree': 'FSc Pre-Engineering',
        'institution': 'Islamia College, Lahore',
        'period': '2016 - 2019',
        'details':
            'BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, AI and systems development.',
      },
      {
        'degree': 'Matric',
        'institution': 'Islamia High School, Lahore',
        'period': '2014 - 2016',
        'details':
            'BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, AI and systems development.',
      },
    ];

    // Experience data
    final List<Map<String, dynamic>> experience = [
      {
        'title':
            'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
        'company': 'SecureHops | www.securehops.com',
        'period': 'Sept 2023 - Jan 2025',
        'bullets': [
          'Developed cross-platform mobile apps using Flutter and Firebase.',
          'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
          'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
          'Promoted for delivering high-quality solutions and mentoring junior developers.',
        ],
      },
      {
        'title': 'Team Lead (Flutter + Backend) [Promoted]',
        'company': 'SecureHops | www.securehops.com',
        'period': 'Jan 2023 - Jan 2025',
        'bullets': [
          'Developed cross-platform mobile apps using Flutter and Firebase.',
          'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
          'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
        ],
      },
      {
        'title': 'Senior Flutter Developer + Backend [Promoted]',
        'company': 'SecureHops | www.securehops.com',
        'period': 'July 2022 - Jan 2025',
        'bullets': [
          'Developed cross-platform mobile apps using Flutter and Firebase.',
          'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
          'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
          'Promoted for delivering high-quality solutions and mentoring junior developers.',
        ],
      },
      {
        'title': 'Flutter Developer',
        'company': 'TYDIUP LIMITED',
        'period': 'April 2024 - Sept 2025',
        'bullets': [
          'Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.',
          'Implemented user-friendly booking, scheduling, and service management features.',
          'Built secure payment and customer profile modules to streamline the service process.',
          'On-site SEO research and writing optimalisation rapports',
        ],
      },
      // Add more experiences as needed...
    ];

    // Skills data
    final List<String> skills = [
      'Flutter & Dart - Cross-Platform Development, iOS & Android',
      'Firebase Suite - Auth, Firestore, Storage, Cloud Functions, Messaging',
      'Backend Development - Node.js, Laravel, REST, GraphQL, Express.js',
      'State Management - Provider, Riverpod, BLoC, GetX, Cubit',
      'DevOps & Deployment - CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines.',
      'AI & ML Integration - TensorFlow Lite, Firebase ML Kit, OpenAI APIs',
      'Databases - MySQL, PostgreSQL, MongoDB, SQLite',
      'Version Control - Git, GitHub, GitLab, Bitbucket',
      'Project Tools - Jira, Trello, ClickUp, Agile/Scrum',
    ];

    // Projects data
    final List<Map<String, dynamic>> projects = [
      {
        'title': 'Sendsorta',
        'type': 'Complete Functional App',
        'description':
            'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.',
      },
      {
        'title': 'Griot Connects',
        'type': 'Complete Functional App',
        'description':
            'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.',
      },
      // Add more projects as needed...
    ];

    // Awards data
    final List<Map<String, String>> awards = [
      {'title': 'Thining Rights', 'year': '2007'},
      {'title': 'Chairman\'s', 'year': '2006'},
    ];

    // Hobbies data
    final List<String> hobbies = ['Boxing', 'Running', 'Surfing'];

    // Certifications data
    final List<String> certifications = ['Google Analytics', 'Google Adwords'];

    // Languages data
    final List<String> languages = ['Urdu', 'English', 'Hindi'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: size.width * 0.95,
                    constraints: BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Section
                        Center(
                          child: Column(
                            children: [
                              Container(
                                height: 60,
                                width: double.infinity,
                                color: Color(0xffEFEBF6),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                  horizontal: 12,
                                ),
                                child: Center(
                                  child: Text(
                                    name,
                                    style: TextStyle(
                                      fontSize: size.width < 390 ? 20 : 24,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Sora",
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  _buildContactpItem(location),
                                  _buildContactpItem(email),
                                  _buildContactpItem(phone),
                                  _buildContactpItem(linkedIn),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),

                        // PROFILE SECTION
                        _buildSectionpHeader('PROFILE'),
                        SizedBox(height: 8),
                        Text(
                          profileSummary,
                          style: TextStyle(
                            fontSize: 10,
                            height: 1.4,
                            fontFamily: 'Sora',
                          ),
                        ),
                        SizedBox(height: 20),

                        // WORK EXPERIENCE SECTION
                        _buildSectionpHeader('WORK EXPERIENCE'),
                        SizedBox(height: 8),
                        ...experience.map(
                          (exp) => _buildExperiencepItem(
                            title: exp['title']!,
                            company: exp['company']!,
                            period: exp['period']!,
                            bullets: exp['bullets']!,
                          ),
                        ),
                        SizedBox(height: 20),

                        // EDUCATION SECTION
                        _buildSectionpHeader('EDUCATION AND QUALIFICATIONS'),
                        SizedBox(height: 8),
                        ...education.map(
                          (edu) => _buildEducationpItem(
                            degree: edu['degree']!,
                            institution: edu['institution']!,
                            period: edu['period']!,
                            details: edu['details']!,
                          ),
                        ),
                        SizedBox(height: 20),

                        // SKILLS SECTION
                        _buildSectionHeader('SKILLS & STRENGTHS'),
                        SizedBox(height: 8),
                        ...skills.map((skill) => _buildBulletpItem(skill)),
                        SizedBox(height: 20),

                        // PROJECTS SECTION
                        _buildSectionHeader('PROJECTS'),
                        SizedBox(height: 8),
                        ...projects.map(
                          (project) => _buildProjectpItem(
                            title: project['title']!,
                            type: project['type']!,
                            description: project['description']!,
                          ),
                        ),
                        SizedBox(height: 20),

                        // AWARDS SECTION
                        _buildSectionHeader('AWARDS'),
                        SizedBox(height: 8),
                        ...awards.map(
                          (award) => _buildAwardpItem(
                            title: award['title']!,
                            year: award['year']!,
                          ),
                        ),
                        SizedBox(height: 20),

                        // HOBBIES SECTION
                        _buildSectionHeader('HOBBIES'),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: hobbies
                              .map((hobby) => _buildHobbypItem(hobby))
                              .toList(),
                        ),
                        SizedBox(height: 20),

                        // CERTIFICATIONS SECTION
                        _buildSectionHeader('CERTIFICATIONS'),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: certifications
                              .map((cert) => _buildCertificationpItem(cert))
                              .toList(),
                        ),
                        SizedBox(height: 20),

                        // LANGUAGES SECTION
                        _buildSectionHeader('LANGUAGES'),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: languages
                              .map((language) => _buildLanguagepItem(language))
                              .toList(),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // Template Info Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.mediumGrey),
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
                                color: _getTemplatepColor(5).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _getTemplatepColor(5).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Clean',
                                style: TextStyle(
                                  color: _getTemplatepColor(5),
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
                          'Clean Professional',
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
                          'Clean and professional resume layout with purple accent theme, perfect for modern job applications',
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
                  _buildCustomizepButton(5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Methods
  Widget _buildSectionpHeader(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            fontFamily: "Sora",
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 5),
        Divider(color: Colors.black87, thickness: 1),
        SizedBox(height: 8),
      ],
    );
  }

  Widget _buildContactpItem(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 5,
          width: 5,
          decoration: BoxDecoration(
            color: Colors.blue[800],
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 2),
        Text(
          text,
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.bold,
            fontFamily: "Sora",
            color: Colors.blue[800],
          ),
        ),
      ],
    );
  }

  Widget _buildExperiencepItem({
    required String title,
    required String company,
    required String period,
    required List<String> bullets,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Sora",
                  color: Colors.black87,
                ),
              ),
            ),
            Text(
              period,
              style: TextStyle(
                fontSize: 9,
                fontFamily: "Sora",
                color: Colors.black87,
              ),
            ),
          ],
        ),
        SizedBox(height: 2),
        Text(
          company,
          style: TextStyle(
            fontSize: 8,
            fontFamily: "Sora",
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        ...bullets.map((bullet) => _buildBulletpItem(bullet)),
        SizedBox(height: 15),
      ],
    );
  }

  Widget _buildEducationpItem({
    required String degree,
    required String institution,
    required String period,
    required String details,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 60,
          child: Text(
            period,
            style: TextStyle(
              fontSize: 8,
              fontFamily: "Sora",
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                degree,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Sora",
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 2),
              Text(
                institution,
                style: TextStyle(
                  fontSize: 8,
                  fontFamily: "Sora",
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 2),
              Text(
                details,
                style: TextStyle(
                  fontSize: 8,
                  fontFamily: "Sora",
                  color: Colors.black87,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBulletpItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 3, right: 4),
            height: 3,
            width: 3,
            decoration: BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 8,
                fontFamily: "Sora",
                color: Colors.black87,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectpItem({
    required String title,
    required String type,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                fontFamily: "Sora",
                color: Colors.black87,
              ),
            ),
            Text(
              type,
              style: TextStyle(
                fontSize: 8,
                fontFamily: "Sora",
                color: Colors.black87,
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 8,
            fontFamily: "Sora",
            color: Colors.black87,
            height: 1.3,
          ),
        ),
        SizedBox(height: 15),
      ],
    );
  }

  Widget _buildAwardpItem({required String title, required String year}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              height: 3,
              width: 3,
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 8,
                fontFamily: "Sora",
                color: Colors.black87,
              ),
            ),
          ],
        ),
        Text(
          ' - $year',
          style: TextStyle(
            fontSize: 8,
            fontFamily: "Sora",
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildHobbypItem(String hobby) {
    return Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 4),
        Text(
          hobby,
          style: TextStyle(
            fontSize: 8,
            fontFamily: "Sora",
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildCertificationpItem(String cert) {
    return Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 4),
        Text(
          cert,
          style: TextStyle(
            fontSize: 8,
            fontFamily: "Sora",
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildLanguagepItem(String language) {
    return Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 4),
        Text(
          language,
          style: TextStyle(
            fontSize: 8,
            fontFamily: "Sora",
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildCustomizepButton(int templateId) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          'Customize This Template',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: 'Sora',
          ),
        ),
      ),
    );
  }

  Color _getTemplatepColor(int templateId) {
    switch (templateId) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      case 5:
        return Color(0xffEFEBF6); // Light purple theme for template 5
      default:
        return Colors.grey;
    }
  }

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
}
