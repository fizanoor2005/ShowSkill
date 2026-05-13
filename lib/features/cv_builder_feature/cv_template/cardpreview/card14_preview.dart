import 'package:showskill/core/uitls/app_colour.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Card14Preview extends StatelessWidget {
  const Card14Preview({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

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
                        // Name
                        Row(
                          children: [
                            Text(
                              "Arham Sarwar",
                              style: GoogleFonts.openSans(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        // Personal Details Section
                        _buildSectionHeader("Personal Details"),
                        SizedBox(height: 10),
                        _buildDetailRow("Name", "Arham Sarwar"),
                        _buildDetailRow("Address", "Punjab, Pakistan"),
                        _buildDetailRow("Phone number", "+92 308 4695012"),
                        _buildDetailRow(
                          "Email address",
                          "arhamsarwar786@gmail.com",
                        ),
                        _buildDetailRow("Driving license", "B, AM, A"),
                        SizedBox(height: 15),

                        // Profile Section
                        _buildSectionHeader("Profile"),
                        SizedBox(height: 10),
                        Text(
                          "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions.Passionate about building scalable, high-quality applications that drive innovation.",
                          style: GoogleFonts.openSans(
                            fontSize: 7,
                            color: Colors.grey[700],
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        SizedBox(height: 15),

                        // Work Experience Section
                        _buildSectionHeader("Work Experience"),
                        SizedBox(height: 10),

                        // Job 1
                        _buildJobEntryUI(
                          title:
                              "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
                          location: "SecureHops | www.securehops.com",
                          date: "Sept 2023 - Jan 2025",
                          description:
                              "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                        ),
                        SizedBox(height: 10),

                        // Job 2
                        _buildJobEntryUI(
                          title: "Team Lead (Flutter + Backend) [Promoted]",
                          location: "SecureHops | www.securehops.com",
                          date: "Jan 2023 - Jan 2025",
                          description:
                              "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nContent marketing en content management\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                        ),
                        SizedBox(height: 10),

                        // Job 3
                        _buildJobEntryUI(
                          title:
                              "Senior Flutter Developer + Backend [Promoted]",
                          location: "SecureHops | www.securehops.com",
                          date: "July 2022 - Jan 2025",
                          description:
                              "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                        ),
                        SizedBox(height: 10),

                        // Job 4
                        _buildJobEntryUI(
                          title: "Flutter Developer",
                          location: "TYDIUP LIMITED",
                          date: "April 2024 - Sept 2025",
                          description:
                              "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.\nImplemented user-friendly booking, scheduling, and service management features.\nBuilt secure payment and customer profile modules to streamline the service process.\nOn-site SEO research and writing optimalisation rapports",
                        ),
                        SizedBox(height: 10),

                        // Job 5
                        _buildJobEntryUI(
                          title: "Flutter Developer",
                          location: "Salamgram.inc",
                          date: "Mar 2019 - Jan 2025",
                          description:
                              "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download\nDeveloped features for daily daily prayers, Quran and Islamic tools to enhance user engagement\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
                        ),
                        SizedBox(height: 15),

                        // Education Section
                        _buildSectionHeader("Education and Qualifications"),
                        SizedBox(height: 10),
                        _buildEduEntryUI(
                          school: "Bachelors in Information Technology",
                          location: "University of Punjab Lahore",
                          date: "2019 - 2023",
                          detail:
                              "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                        ),
                        SizedBox(height: 10),
                        _buildEduEntryUI(
                          school: "Fs.c Pre-Engineering",
                          location: "Islamia College, Lahore",
                          date: "2016 - 2019",
                          detail:
                              "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                        ),
                        SizedBox(height: 10),
                        _buildEduEntryUI(
                          school: "Matric",
                          location: "Islamia High School, Lahore",
                          date: "2014 - 2016",
                          detail:
                              "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                        ),
                        SizedBox(height: 15),

                        // Projects Section
                        _buildSectionHeader("Projects"),
                        SizedBox(height: 10),
                        _buildProjectEntryUI(
                          title: "Sendsorta",
                          type: "Complete Functional App",
                          description:
                              "SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-ledresources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.",
                        ),
                        SizedBox(height: 10),
                        _buildProjectEntryUI(
                          title: "Griot Connects",
                          type: "Complete Functional App",
                          description:
                              "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access tomeaningful digital content.",
                        ),
                        SizedBox(height: 10),
                        _buildProjectEntryUI(
                          title: "CircleUp",
                          type: "Complete Functional App",
                          description:
                              "The JOBs platform connects students with employment opportunities while e employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full contrel and management",
                        ),
                        SizedBox(height: 15),

                        // Skills Section
                        _buildSectionHeader("Skills"),
                        SizedBox(height: 10),
                        _buildSkillsEntryUI(
                          category: "Flutter & Dart",
                          items: [
                            "Cross-Platform Development",
                            "iOS & Android",
                          ],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "Firebase Suite",
                          items: [
                            "Auth",
                            "Firestore",
                            "Storage",
                            "Cloud Functions",
                            "Messaging",
                          ],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "Backend Development",
                          items: [
                            "Node.js",
                            "Laravel",
                            "REST",
                            "GraphQL",
                            "Express.js",
                          ],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "State Management",
                          items: [
                            "Provider",
                            "Riverpod",
                            "BLoC",
                            "GetX",
                            "Cubit",
                          ],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "DevOps & Deployment",
                          items: [
                            "CI/CD",
                            "Docker",
                            "Kubernetes",
                            "GitHub Actions",
                            "Bitbucket Pipelines",
                          ],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "Al & ML Integration",
                          items: [
                            "TensorFlow Lite",
                            "Firebase ML Kit",
                            "OpenAI APIs",
                          ],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "Databases",
                          items: ["MySQL", "PostgreSQL", "MongoDB", "SQLite"],
                        ),
                        SizedBox(height: 8),
                        _buildSkillsEntryUI(
                          category: "Version Control",
                          items: ["Git", "GitHub", "GitLab", "Bitbucket"],
                        ),
                        SizedBox(height: 15),

                        // Awards Section
                        _buildSectionHeader("AWARDS"),
                        SizedBox(height: 10),
                        _buildAwardEntry("Thining Rights", "2007"),
                        _buildAwardEntry("Chairman's", "2006"),
                        SizedBox(height: 15),

                        // Hobbies Section
                        _buildSectionHeader("HOBBIES"),
                        SizedBox(height: 10),
                        _buildHobbiesEntry(["Urdu", "English", "Hindi"]),
                        SizedBox(height: 15),

                        // Certifications Section
                        _buildSectionHeader("CERTIFICATIONS"),
                        SizedBox(height: 10),
                        _buildCertificationsEntry([
                          "Google Analytics",
                          "Google Adwards",
                        ]),
                        SizedBox(height: 15),

                        // Languages Section
                        _buildSectionHeader("LANGUAGES"),
                        SizedBox(height: 10),
                        _buildLanguagesEntry(["Boxing", "Running", "Surfing"]),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),

                  // Template Info Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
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
                                color: _getTemplateColor(5).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _getTemplateColor(5).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Clean',
                                style: TextStyle(
                                  color: _getTemplateColor(5),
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
                                color: Colors.purple.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.purple,
                                    size: 16,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    'Selected',
                                    style: TextStyle(
                                      color: Colors.purple,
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
                            color: Colors.black,
                            height: 1.3,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Clean and professional resume layout with purple accent theme, perfect for modern job applications',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 15,
                            fontFamily: 'Sora',
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildCustomizeButton(5),
                ],
              ),
            ),
          ),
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

  Widget _buildProjectEntryUI({
    required String title,
    required String type,
    required String description,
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
          Text(description, style: TextStyle(fontSize: 11)),
          SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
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

  Widget _buildJobEntryUI({
    required String title,
    required String location,
    required String date,
    required String description,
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
          Text(description, style: TextStyle(fontSize: 11)),
          SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
          ),
          SizedBox(width: _getDetailSpacing(label)),
          Text(
            value,
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  double _getDetailSpacing(String label) {
    switch (label) {
      case "Name":
        return 80;
      case "Address":
        return 72;
      case "Phone number":
        return 48;
      case "Email address":
        return 52;
      case "Driving license":
        return 50;
      default:
        return 60;
    }
  }

  Widget _buildAwardEntry(String award, String year) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 3,
                width: 3,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(width: 5),
              Text(
                award,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
          Text(
            " - $year",
            style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }

  Widget _buildHobbiesEntry(List<String> hobbies) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: hobbies
          .map(
            (hobby) => Row(
              children: [
                Container(
                  height: 3,
                  width: 3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  hobby,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }

  Widget _buildCertificationsEntry(List<String> certifications) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: certifications
          .map(
            (cert) => Row(
              children: [
                Container(
                  height: 3,
                  width: 3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  cert,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }

  Widget _buildLanguagesEntry(List<String> languages) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: languages
          .map(
            (language) => Row(
              children: [
                Container(
                  height: 3,
                  width: 3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  language,
                  style: GoogleFonts.openSans(
                    fontSize: 7,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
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

  // Widget _buildCard15Preview() {
  //   var size = MediaQuery.of(context).size;
  //   // Define all the data locally within this method
  //   final String name = 'Arham Sarwar';
  //   final String location = 'Punjab, Pakistan';
  //   final String email = 'arhamsarawar786@gmail.com';
  //   final String profileSummary =
  //       'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions.Passionate about building scalable, high-quality applications that drive innovation.';
  //   // Skills data
  //   final List<String> skills = [
  //     'Flutter & Dart',
  //     'Firebase Suite',
  //     'Backend Development',
  //     'State Management',
  //     'DevOps & Deployment',
  //     'Al & ML Integration',
  //   ];
  //   // Education data
  //   final List<Map<String, dynamic>> education = [
  //     {
  //       'degree': 'Bachelors in Information Technology',
  //       'institution': 'University of Punjab Lahore',
  //       'period': '2019 - 2023',
  //     },
  //     {
  //       'degree': 'Fs.c Pre-Engineering',
  //       'institution': 'Islamia College, Lahore',
  //       'period': '2016 - 2019',
  //     },
  //     {
  //       'degree': 'Matric',
  //       'institution': 'Islamia High School, Lahore',
  //       'period': '2014 - 2016',
  //     },
  //   ];
  //   // Awards data
  //   final List<Map<String, String>> awards = [
  //     {'title': 'Thining Rights', 'year': '2015'},
  //     {'title': 'Chairman\'s', 'year': '2010'},
  //   ];
  //   // Languages data
  //   final List<Map<String, String>> languages = [
  //     {'language': 'English', 'proficiency': 'Native'},
  //     {'language': 'Urdu', 'proficiency': 'Native'},
  //     {'language': 'Arabic', 'proficiency': 'Native'},
  //   ];
  //   // Hobbies data
  //   final List<String> hobbies = ['Boxing', 'Running', 'Surfing'];
  //   // Experience data
  //   final List<Map<String, dynamic>> experience = [
  //     {
  //       'title':
  //           'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
  //       'company': 'SecureHops | www.securehops.com',
  //       'period': 'Sept 2023 - Jan 2025',
  //       'bullets': [
  //         'Developed cross-platform mobile apps using Flutter and Firebase.',
  //         'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //         'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //         'Promoted for delivering high-quality solutions and mentoring junior developers.',
  //       ],
  //     },
  //     {
  //       'title': 'Team Lead (Flutter + Backend) [Promoted]',
  //       'company': 'SecureHops | www.securehops.com',
  //       'period': 'Jan 2023 - Jan 2025',
  //       'bullets': [
  //         'Developed cross-platform mobile apps using Flutter and Firebase.',
  //         'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //         'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //       ],
  //     },
  //     {
  //       'title': 'Senior Flutter Developer + Backend [Promoted]',
  //       'company': 'SecureHops | www.securehops.com',
  //       'period': 'July 2022 - Jan 2025',
  //       'bullets': [
  //         'Developed cross-platform mobile apps using Flutter and Firebase.',
  //         'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'TYDIUP LIMITED',
  //       'period': 'April 2024 - Sept 2025',
  //       'bullets': [
  //         'Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.',
  //         'Implemented user-friendly booking, scheduling, and service management features.',
  //         'Built secure payment and customer profile modules to streamline the service process.',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'Salamgram.inc',
  //       'period': 'Mar 2019 - Jan 2025',
  //       'bullets': [
  //         'As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download',
  //         'Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement',
  //         'Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'Fiverr | Upwork',
  //       'period': 'April 2020 - Sept 2022',
  //       'bullets': [
  //         'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.',
  //         'Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems',
  //         'Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'Sendsorta',
  //       'period': 'Sept 2024 - Dec 2024',
  //       'bullets': [
  //         'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.',
  //         'Applied leadership skills to manage projects holistically and drive team success.',
  //         'Contributed proactively by suggesting innovative ideas beyond assigned tickets',
  //         'Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'WeTeach',
  //       'period': 'Dec 2024 - Present',
  //       'bullets': [
  //         'Developed and launched an app with 5K+ downloads and a 12+ content rating.',
  //         'Built a platform enabling users to sign up and earn by sharing their knowledge and skills.',
  //         'Integrated features for learners to hire experts for quick professional guidance.',
  //         'Designed solutions that help users solve problems efficiently and gain the right direction.',
  //       ],
  //     },
  //     {
  //       'title': 'CTO & Flutter Developer',
  //       'company': 'Harry Clark',
  //       'period': 'Dec 2024 - Present',
  //       'bullets': [
  //         'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads',
  //         'Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension',
  //         'Fouced on delivering a spiritually enriching experience with design and innovative features',
  //         'Achieved 10K+ downloads through robust nerformance. user engagement and continuous undates',
  //       ],
  //     },
  //     // Add more experiences as needed...
  //   ];
  //   // Projects data
  //   final List<Map<String, dynamic>> projects = [
  //     {
  //       'title': 'Sendsorta',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.',
  //     },
  //     {
  //       'title': 'Rafeal',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.',
  //     },
  //     {
  //       'title': 'Certainli.se',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'Certainli, born from a deep comprehension of modern challenges in product compliance, is driven by a team with extensive expertise in product development, electronics design, B2B software, and compliance. Co-founded by Hidden Dreams, a Swedish venture builder renowned for innovative software solutions, Certainli is dedicated to simplifying electronic product compliance, with a specific emphasis on supplier documentation. The certain.se portfolio website provides a glimpse into Certainli\'s commitment to addressing these industry challenges.',
  //     },
  //     {
  //       'title': 'Griot Connects',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.',
  //     },
  //     // Add more projects as needed...
  //   ];
  //   return SingleChildScrollView(
  //     child: Container(
  //       color: Colors.white,
  //       child: Padding(
  //         padding: EdgeInsets.only(
  //           left: size.width * 0.0,
  //           right: size.width * 0.0,
  //           top: size.height * 0.0,
  //           bottom: size.height * 0.0,
  //         ),
  //         child: Column(
  //           children: [
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Padding(
  //                   padding: EdgeInsets.only(bottom: size.height * 0.03),
  //                   child: Column(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     crossAxisAlignment: CrossAxisAlignment.center,
  //                     children: [
  //                       Text(
  //                         name,
  //                         style: GoogleFonts.openSans(
  //                           fontSize: 20,
  //                           fontWeight: FontWeight.bold,
  //                           color: Colors.black,
  //                         ),
  //                       ),
  //                       SizedBox(height: size.height * 0.003),
  //                       Row(
  //                         children: [
  //                           Text(
  //                             '$location  |  ',
  //                             style: GoogleFonts.openSans(
  //                               fontSize: 8,
  //                               color: Colors.black,
  //                               fontWeight: FontWeight.normal,
  //                             ),
  //                           ),
  //                           Text(
  //                             email,
  //                             style: GoogleFonts.openSans(
  //                               fontSize: 8,
  //                               color: Colors.black,
  //                               fontWeight: FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //             Divider(color: Colors.grey[400]),
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.start,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 // Left Column (60% width)
  //                 SizedBox(
  //                   width: size.width * 0.21,
  //                   child: Padding(
  //                     padding: EdgeInsets.only(right: size.width * 0.02),
  //                     child: Column(
  //                       children: [
  //                         // PROFILE SECTION
  //                         Padding(
  //                           padding: EdgeInsets.only(top: size.height * 0.007),
  //                           child: Column(
  //                             mainAxisAlignment: MainAxisAlignment.start,
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               Text(
  //                                 "PROFILE ",
  //                                 style: GoogleFonts.openSans(
  //                                   fontSize: 10,
  //                                   fontWeight: FontWeight.bold,
  //                                   color: Color(0xff8B8B8B),
  //                                 ),
  //                               ),
  //                               SizedBox(height: size.height * 0.01),
  //                               Container(
  //                                 child: Text(
  //                                   profileSummary,
  //                                   style: GoogleFonts.openSans(
  //                                     fontSize: 7,
  //                                     fontWeight: FontWeight.normal,
  //                                   ),
  //                                 ),
  //                               ),
  //                               SizedBox(height: size.height * 0.02),
  //                             ],
  //                           ),
  //                         ),
  //                         // EXPERIENCE SECTION
  //                         Container(
  //                           child: Column(
  //                             children: [
  //                               Row(
  //                                 crossAxisAlignment: CrossAxisAlignment.end,
  //                                 children: [
  //                                   Text(
  //                                     "EXPERIENCE ",
  //                                     style: GoogleFonts.openSans(
  //                                       fontSize: 10,
  //                                       fontWeight: FontWeight.bold,
  //                                       color: Color(0xff8B8B8B),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                               SizedBox(height: size.height * 0.01),
  //                               ...experience.map(
  //                                 (exp) => Padding(
  //                                   padding: EdgeInsets.only(bottom: 15),
  //                                   child: _buildExperienceoItem(
  //                                     title: exp['title']!,
  //                                     period: exp['period']!,
  //                                     company: exp['company']!,
  //                                     bullets: exp['bullets']!,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                         SizedBox(height: size.height * 0.02),
  //                         // PROJECTS SECTION
  //                         Container(
  //                           child: Column(
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               Row(
  //                                 crossAxisAlignment: CrossAxisAlignment.end,
  //                                 children: [
  //                                   Text(
  //                                     "PROJECTS ",
  //                                     style: GoogleFonts.openSans(
  //                                       fontSize: 10,
  //                                       fontWeight: FontWeight.bold,
  //                                       color: Color(0xff8B8B8B),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                               SizedBox(height: size.height * 0.01),
  //                               ...projects.map(
  //                                 (project) => Padding(
  //                                   padding: EdgeInsets.only(bottom: 15),
  //                                   child: _buildProjectoItem(
  //                                     title: project['title']!,
  //                                     type: project['type']!,
  //                                     description: project['description']!,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //                 // Right Column (23% width)
  //                 Padding(
  //                   padding: EdgeInsets.only(right: 0),
  //                   child: SizedBox(
  //                     width: size.width * 0.10,
  //                     child: Padding(
  //                       padding: EdgeInsets.only(),
  //                       child: Column(
  //                         children: [
  //                           Padding(
  //                             padding: EdgeInsets.only(),
  //                             child: Container(
  //                               child: Column(
  //                                 crossAxisAlignment: CrossAxisAlignment.start,
  //                                 mainAxisAlignment: MainAxisAlignment.start,
  //                                 children: [
  //                                   // SKILLS SECTION
  //                                   Text(
  //                                     "SKILLS",
  //                                     style: GoogleFonts.openSans(
  //                                       fontWeight: FontWeight.bold,
  //                                       fontSize: 9,
  //                                       color: Color(0xff8B8B8B),
  //                                     ),
  //                                   ),
  //                                   SizedBox(height: size.height * 0.01),
  //                                   Container(
  //                                     child: Column(
  //                                       children: skills
  //                                           .map(
  //                                             (skill) => Padding(
  //                                               padding: EdgeInsets.only(
  //                                                 bottom: size.height * 0.004,
  //                                               ),
  //                                               child: Row(
  //                                                 children: [
  //                                                   Container(
  //                                                     height: 3,
  //                                                     width: 3,
  //                                                     decoration: BoxDecoration(
  //                                                       shape: BoxShape.circle,
  //                                                       color: Colors.black,
  //                                                     ),
  //                                                   ),
  //                                                   Text(
  //                                                     ' $skill',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize:
  //                                                           skill ==
  //                                                                   'Flutter & Dart' ||
  //                                                               skill ==
  //                                                                   'DevOps & Deployment'
  //                                                           ? 7
  //                                                           : 6,
  //                                                       fontWeight:
  //                                                           FontWeight.normal,
  //                                                     ),
  //                                                   ),
  //                                                 ],
  //                                               ),
  //                                             ),
  //                                           )
  //                                           .toList(),
  //                                     ),
  //                                   ),
  //                                   SizedBox(height: size.height * 0.02),
  //                                   // EDUCATION SECTION
  //                                   Container(
  //                                     child: Column(
  //                                       children: [
  //                                         Row(
  //                                           crossAxisAlignment:
  //                                               CrossAxisAlignment.end,
  //                                           children: [
  //                                             Text(
  //                                               "EDUCATION ",
  //                                               style: GoogleFonts.openSans(
  //                                                 fontSize: 10,
  //                                                 fontWeight: FontWeight.bold,
  //                                                 color: Color(0xff8B8B8B),
  //                                               ),
  //                                             ),
  //                                           ],
  //                                         ),
  //                                         SizedBox(height: size.height * 0.01),
  //                                         ...education.map(
  //                                           (edu) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: 15,
  //                                             ),
  //                                             child: _buildEducationoItem(
  //                                               degree: edu['degree']!,
  //                                               institution:
  //                                                   edu['institution']!,
  //                                               period: edu['period']!,
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                   // AWARDS SECTION
  //                                   SizedBox(height: size.height * 0.03),
  //                                   Container(
  //                                     child: Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "Awards",
  //                                           style: GoogleFonts.openSans(
  //                                             fontSize: 9,
  //                                             color: Color(0xff8B8B8B),
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                         SizedBox(height: size.height * 0.008),
  //                                         ...awards.map(
  //                                           (award) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: size.height * 0.003,
  //                                             ),
  //                                             child: Row(
  //                                               children: [
  //                                                 Text(
  //                                                   ' ${award['title']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                                 Text(
  //                                                   '| ${award['year']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                               ],
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                   // LANGUAGES SECTION
  //                                   SizedBox(height: size.height * 0.03),
  //                                   Container(
  //                                     child: Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "Languages",
  //                                           style: GoogleFonts.openSans(
  //                                             fontSize: 9,
  //                                             color: Color(0xff8B8B8B),
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                         SizedBox(height: size.height * 0.008),
  //                                         ...languages.map(
  //                                           (lang) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: size.height * 0.003,
  //                                             ),
  //                                             child: Row(
  //                                               children: [
  //                                                 Text(
  //                                                   ' ${lang['language']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.bold,
  //                                                   ),
  //                                                 ),
  //                                                 Text(
  //                                                   ' - ${lang['proficiency']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                               ],
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                   // HOBBIES SECTION
  //                                   SizedBox(height: size.height * 0.03),
  //                                   Container(
  //                                     child: Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "HOBBIES",
  //                                           style: GoogleFonts.openSans(
  //                                             fontSize: 9,
  //                                             color: Color(0xff8B8B8B),
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                         SizedBox(height: size.height * 0.008),
  //                                         ...hobbies.map(
  //                                           (hobby) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: size.height * 0.003,
  //                                             ),
  //                                             child: Row(
  //                                               children: [
  //                                                 Text(
  //                                                   ' $hobby',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                               ],
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildCard16Preview() {
  //   var size = MediaQuery.of(context).size;

  //   // Define all the data locally within this method
  //   final String name = 'Arham Sarwar';
  //   final String location = 'Punjab, Pakistan';
  //   final String email = 'arhamsarawar786@gmail.com';

  //   final String profileSummary =
  //       'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions.Passionate about building scalable, high-quality applications that drive innovation.';

  //   // Skills data
  //   final List<String> skills = [
  //     'Flutter & Dart',
  //     'Firebase Suite',
  //     'Backend Development',
  //     'State Management',
  //     'DevOps & Deployment',
  //     'Al & ML Integration',
  //   ];

  //   // Education data
  //   final List<Map<String, dynamic>> education = [
  //     {
  //       'degree': 'Bachelors in Information Technology',
  //       'institution': 'University of Punjab Lahore',
  //       'period': '2019 - 2023',
  //     },
  //     {
  //       'degree': 'Fs.c Pre-Engineering',
  //       'institution': 'Islamia College, Lahore',
  //       'period': '2016 - 2019',
  //     },
  //     {
  //       'degree': 'Matric',
  //       'institution': 'Islamia High School, Lahore',
  //       'period': '2014 - 2016',
  //     },
  //   ];

  //   // Awards data
  //   final List<Map<String, String>> awards = [
  //     {'title': 'Thining Rights', 'year': '2015'},
  //     {'title': 'Chairman\'s', 'year': '2010'},
  //   ];

  //   // Languages data
  //   final List<Map<String, String>> languages = [
  //     {'language': 'English', 'proficiency': 'Native'},
  //     {'language': 'Urdu', 'proficiency': 'Native'},
  //     {'language': 'Arabic', 'proficiency': 'Native'},
  //   ];

  //   // Hobbies data
  //   final List<String> hobbies = ['Boxing', 'Running', 'Surfing'];

  //   // Experience data
  //   final List<Map<String, dynamic>> experience = [
  //     {
  //       'title':
  //           'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
  //       'company': 'SecureHops | www.securehops.com',
  //       'period': 'Sept 2023 - Jan 2025',
  //       'bullets': [
  //         'Developed cross-platform mobile apps using Flutter and Firebase.',
  //         'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //         'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //         'Promoted for delivering high-quality solutions and mentoring junior developers.',
  //       ],
  //     },
  //     {
  //       'title': 'Team Lead (Flutter + Backend) [Promoted]',
  //       'company': 'SecureHops | www.securehops.com',
  //       'period': 'Jan 2023 - Jan 2025',
  //       'bullets': [
  //         'Developed cross-platform mobile apps using Flutter and Firebase.',
  //         'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //         'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //       ],
  //     },
  //     {
  //       'title': 'Senior Flutter Developer + Backend [Promoted]',
  //       'company': 'SecureHops | www.securehops.com',
  //       'period': 'July 2022 - Jan 2025',
  //       'bullets': [
  //         'Developed cross-platform mobile apps using Flutter and Firebase.',
  //         'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'TYDIUP LIMITED',
  //       'period': 'April 2024 - Sept 2025',
  //       'bullets': [
  //         'Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.',
  //         'Implemented user-friendly booking, scheduling, and service management features.',
  //         'Built secure payment and customer profile modules to streamline the service process.',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'Salamgram.inc',
  //       'period': 'Mar 2019 - Jan 2025',
  //       'bullets': [
  //         'As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download',
  //         'Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement',
  //         'Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'Fiverr | Upwork',
  //       'period': 'April 2020 - Sept 2022',
  //       'bullets': [
  //         'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.',
  //         'Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems',
  //         'Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'Sendsorta',
  //       'period': 'Sept 2024 - Dec 2024',
  //       'bullets': [
  //         'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.',
  //         'Applied leadership skills to manage projects holistically and drive team success.',
  //         'Contributed proactively by suggesting innovative ideas beyond assigned tickets',
  //         'Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.',
  //       ],
  //     },
  //     {
  //       'title': 'Flutter Developer',
  //       'company': 'WeTeach',
  //       'period': 'Dec 2024 - Present',
  //       'bullets': [
  //         'Developed and launched an app with 5K+ downloads and a 12+ content rating.',
  //         'Built a platform enabling users to sign up and earn by sharing their knowledge and skills.',
  //         'Integrated features for learners to hire experts for quick professional guidance.',
  //         'Designed solutions that help users solve problems efficiently and gain the right direction.',
  //       ],
  //     },
  //     {
  //       'title': 'CTO & Flutter Developer',
  //       'company': 'Harry Clark',
  //       'period': 'Dec 2024 - Present',
  //       'bullets': [
  //         'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads',
  //         'Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension',
  //         'Fouced on delivering a spiritually enriching experience with design and innovative features',
  //         'Achieved 10K+ downloads through robust nerformance. user engagement and continuous undates',
  //       ],
  //     },
  //   ];

  //   // Projects data
  //   final List<Map<String, dynamic>> projects = [
  //     {
  //       'title': 'Sendsorta',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.',
  //     },
  //     {
  //       'title': 'Rafeal',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.',
  //     },
  //     {
  //       'title': 'Certainli.se',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'Certainli, born from a deep comprehension of modern challenges in product compliance, is driven by a team with extensive expertise in product development, electronics design, B2B software, and compliance. Co-founded by Hidden Dreams, a Swedish venture builder renowned for innovative software solutions, Certainli is dedicated to simplifying electronic product compliance, with a specific emphasis on supplier documentation. The certain.se portfolio website provides a glimpse into Certainli\'s commitment to addressing these industry challenges.',
  //     },
  //     {
  //       'title': 'Griot Connects',
  //       'type': 'Complete Functional App',
  //       'description':
  //           'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.',
  //     },
  //   ];

  //   return SingleChildScrollView(
  //     child: Container(
  //       color: Colors.white,
  //       child: Padding(
  //         padding: EdgeInsets.only(
  //           left: size.width * 0.0,
  //           right: size.width * 0.0,
  //           top: size.height * 0.0,
  //           bottom: size.height * 0.0,
  //         ),
  //         child: Column(
  //           children: [
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Padding(
  //                   padding: EdgeInsets.only(bottom: size.height * 0.03),
  //                   child: Column(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     crossAxisAlignment: CrossAxisAlignment.center,
  //                     children: [
  //                       Text(
  //                         name,
  //                         style: GoogleFonts.openSans(
  //                           fontSize: 20,
  //                           fontWeight: FontWeight.bold,
  //                           color: Colors.black,
  //                         ),
  //                       ),
  //                       SizedBox(height: size.height * 0.003),
  //                       Row(
  //                         children: [
  //                           Text(
  //                             '$location  |  ',
  //                             style: GoogleFonts.openSans(
  //                               fontSize: 8,
  //                               color: Colors.black,
  //                               fontWeight: FontWeight.normal,
  //                             ),
  //                           ),
  //                           Text(
  //                             email,
  //                             style: GoogleFonts.openSans(
  //                               fontSize: 8,
  //                               color: Colors.black,
  //                               fontWeight: FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //             Divider(color: Colors.grey[400]),

  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.start,
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 // Left Column (60% width)
  //                 SizedBox(
  //                   width: size.width * 0.21,
  //                   child: Padding(
  //                     padding: EdgeInsets.only(right: size.width * 0.02),
  //                     child: Column(
  //                       children: [
  //                         // PROFILE SECTION
  //                         Padding(
  //                           padding: EdgeInsets.only(top: size.height * 0.007),
  //                           child: Column(
  //                             mainAxisAlignment: MainAxisAlignment.start,
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               Text(
  //                                 "PROFILE ",
  //                                 style: GoogleFonts.openSans(
  //                                   fontSize: 10,
  //                                   fontWeight: FontWeight.bold,
  //                                   color: Color(0xff8B8B8B),
  //                                 ),
  //                               ),
  //                               SizedBox(height: size.height * 0.01),
  //                               Container(
  //                                 child: Text(
  //                                   profileSummary,
  //                                   style: GoogleFonts.openSans(
  //                                     fontSize: 7,
  //                                     fontWeight: FontWeight.normal,
  //                                   ),
  //                                 ),
  //                               ),
  //                               SizedBox(height: size.height * 0.02),
  //                             ],
  //                           ),
  //                         ),

  //                         // EXPERIENCE SECTION
  //                         Container(
  //                           child: Column(
  //                             children: [
  //                               Row(
  //                                 crossAxisAlignment: CrossAxisAlignment.end,
  //                                 children: [
  //                                   Text(
  //                                     "EXPERIENCE ",
  //                                     style: GoogleFonts.openSans(
  //                                       fontSize: 10,
  //                                       fontWeight: FontWeight.bold,
  //                                       color: Color(0xff8B8B8B),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                               SizedBox(height: size.height * 0.01),
  //                               ...experience.map(
  //                                 (exp) => Padding(
  //                                   padding: EdgeInsets.only(bottom: 15),
  //                                   child: _buildExperienceuItem(
  //                                     title: exp['title']!,
  //                                     period: exp['period']!,
  //                                     company: exp['company']!,
  //                                     bullets: exp['bullets']!,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),

  //                         SizedBox(height: size.height * 0.02),

  //                         // PROJECTS SECTION
  //                         Container(
  //                           child: Column(
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               Row(
  //                                 crossAxisAlignment: CrossAxisAlignment.end,
  //                                 children: [
  //                                   Text(
  //                                     "PROJECTS ",
  //                                     style: GoogleFonts.openSans(
  //                                       fontSize: 10,
  //                                       fontWeight: FontWeight.bold,
  //                                       color: Color(0xff8B8B8B),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                               SizedBox(height: size.height * 0.01),
  //                               ...projects.map(
  //                                 (project) => Padding(
  //                                   padding: EdgeInsets.only(bottom: 15),
  //                                   child: _buildProjectuItem(
  //                                     title: project['title']!,
  //                                     type: project['type']!,
  //                                     description: project['description']!,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ),

  //                 // Right Column (23% width)
  //                 Padding(
  //                   padding: EdgeInsets.only(right: 0),
  //                   child: SizedBox(
  //                     width: size.width * 0.10,
  //                     child: Padding(
  //                       padding: EdgeInsets.only(),
  //                       child: Column(
  //                         children: [
  //                           Padding(
  //                             padding: EdgeInsets.only(),
  //                             child: Container(
  //                               child: Column(
  //                                 crossAxisAlignment: CrossAxisAlignment.start,
  //                                 mainAxisAlignment: MainAxisAlignment.start,
  //                                 children: [
  //                                   // SKILLS SECTION
  //                                   Text(
  //                                     "SKILLS",
  //                                     style: GoogleFonts.openSans(
  //                                       fontWeight: FontWeight.bold,
  //                                       fontSize: 9,
  //                                       color: Color(0xff8B8B8B),
  //                                     ),
  //                                   ),
  //                                   SizedBox(height: size.height * 0.01),
  //                                   Container(
  //                                     child: Column(
  //                                       children: skills
  //                                           .map(
  //                                             (skill) => Padding(
  //                                               padding: EdgeInsets.only(
  //                                                 bottom: size.height * 0.004,
  //                                               ),
  //                                               child: Row(
  //                                                 children: [
  //                                                   Container(
  //                                                     height: 3,
  //                                                     width: 3,
  //                                                     decoration: BoxDecoration(
  //                                                       shape: BoxShape.circle,
  //                                                       color: Colors.black,
  //                                                     ),
  //                                                   ),
  //                                                   Text(
  //                                                     ' $skill',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize:
  //                                                           skill ==
  //                                                                   'Flutter & Dart' ||
  //                                                               skill ==
  //                                                                   'DevOps & Deployment'
  //                                                           ? 7
  //                                                           : 6,
  //                                                       fontWeight:
  //                                                           FontWeight.normal,
  //                                                     ),
  //                                                   ),
  //                                                 ],
  //                                               ),
  //                                             ),
  //                                           )
  //                                           .toList(),
  //                                     ),
  //                                   ),
  //                                   SizedBox(height: size.height * 0.02),

  //                                   // EDUCATION SECTION
  //                                   Container(
  //                                     child: Column(
  //                                       children: [
  //                                         Row(
  //                                           crossAxisAlignment:
  //                                               CrossAxisAlignment.end,
  //                                           children: [
  //                                             Text(
  //                                               "EDUCATION ",
  //                                               style: GoogleFonts.openSans(
  //                                                 fontSize: 10,
  //                                                 fontWeight: FontWeight.bold,
  //                                                 color: Color(0xff8B8B8B),
  //                                               ),
  //                                             ),
  //                                           ],
  //                                         ),
  //                                         SizedBox(height: size.height * 0.01),
  //                                         ...education.map(
  //                                           (edu) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: 15,
  //                                             ),
  //                                             child: _buildEducationuItem(
  //                                               degree: edu['degree']!,
  //                                               institution:
  //                                                   edu['institution']!,
  //                                               period: edu['period']!,
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),

  //                                   // AWARDS SECTION
  //                                   SizedBox(height: size.height * 0.03),
  //                                   Container(
  //                                     child: Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "Awards",
  //                                           style: GoogleFonts.openSans(
  //                                             fontSize: 9,
  //                                             color: Color(0xff8B8B8B),
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                         SizedBox(height: size.height * 0.008),
  //                                         ...awards.map(
  //                                           (award) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: size.height * 0.003,
  //                                             ),
  //                                             child: Row(
  //                                               children: [
  //                                                 Text(
  //                                                   ' ${award['title']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                                 Text(
  //                                                   '| ${award['year']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                               ],
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),

  //                                   // LANGUAGES SECTION
  //                                   SizedBox(height: size.height * 0.03),
  //                                   Container(
  //                                     child: Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "Languages",
  //                                           style: GoogleFonts.openSans(
  //                                             fontSize: 9,
  //                                             color: Color(0xff8B8B8B),
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                         SizedBox(height: size.height * 0.008),
  //                                         ...languages.map(
  //                                           (lang) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: size.height * 0.003,
  //                                             ),
  //                                             child: Row(
  //                                               children: [
  //                                                 Text(
  //                                                   ' ${lang['language']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.bold,
  //                                                   ),
  //                                                 ),
  //                                                 Text(
  //                                                   ' - ${lang['proficiency']!}',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                               ],
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),

  //                                   // HOBBIES SECTION
  //                                   SizedBox(height: size.height * 0.03),
  //                                   Container(
  //                                     child: Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "HOBBIES",
  //                                           style: GoogleFonts.openSans(
  //                                             fontSize: 9,
  //                                             color: Color(0xff8B8B8B),
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                         SizedBox(height: size.height * 0.008),
  //                                         ...hobbies.map(
  //                                           (hobby) => Padding(
  //                                             padding: EdgeInsets.only(
  //                                               bottom: size.height * 0.003,
  //                                             ),
  //                                             child: Row(
  //                                               children: [
  //                                                 Text(
  //                                                   ' $hobby',
  //                                                   style: GoogleFonts.openSans(
  //                                                     fontSize: 7,
  //                                                     color: Colors.black,
  //                                                     fontWeight:
  //                                                         FontWeight.normal,
  //                                                   ),
  //                                                 ),
  //                                               ],
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildExperienceuItem({
    required String title,
    required String period,
    required String company,
    required List<String> bullets,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
        ),
        Text(
          period,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 2),
        Text(
          company,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 2),
        ...bullets.map(
          (bullet) => Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 3,
                  width: 3,
                  margin: EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 2),
                Expanded(
                  child: Text(
                    bullet,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectuItem({
    required String title,
    required String type,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 2),
        Text(
          type,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 2),
        Text(
          description,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildEducationuItem({
    required String degree,
    required String institution,
    required String period,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              degree,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              institution,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 2),
          ],
        ),
        SizedBox(height: 2),
        Text(
          period,
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildEducationoItem({
    required String degree,
    required String institution,
    required String period,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              degree,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              institution,
              style: GoogleFonts.openSans(
                fontSize: 7,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 2),
          ],
        ),
        SizedBox(height: 2),
        Text(
          period,
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildProjectoItem({
    required String title,
    required String type,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 2),
        Text(
          type,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 2),
        Text(
          description,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildExperienceoItem({
    required String title,
    required String period,
    required String company,
    required List<String> bullets,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
        ),
        Text(
          period,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 2),
        Text(
          company,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 2),
        ...bullets.map(
          (bullet) => Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 3,
                  width: 3,
                  margin: EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 2),
                Expanded(
                  child: Text(
                    bullet,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // CARD 18 PREVIEW - CREATIVE DESIGN TEMPLATE
  // Widget _buildCard18Preview() {
  //   var size = MediaQuery.of(context).size;

  //   return Container();
  // }

  // // CARD 17 PREVIEW - CREATIVE DESIGN TEMPLATE
  // Widget _buildCard17Preview() {
  //   var size = MediaQuery.of(context).size;

  //   return Container();
  // }

  // // HELPER WIDGETS
  // Widget _buildDot({Color? color}) {
  //   return Container(
  //     width: 3,
  //     height: 3,
  //     decoration: BoxDecoration(
  //       color: color ?? Color(0xff384c41),
  //       shape: BoxShape.circle,
  //     ),
  //   );
  // }

  // Widget _buildSectionDivider(String title, {Color? color}) {
  //   return Column(
  //     children: [
  //       Padding(
  //         padding: EdgeInsets.only(top: 14),
  //         child: Row(
  //           children: [
  //             Text(
  //               title,
  //               style: TextStyle(
  //                 color: color ?? Color(0xff384c41),
  //                 fontSize: 10,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       Padding(
  //         padding: EdgeInsets.only(top: 3),
  //         child: Divider(
  //           color: color ?? Color(0xff384c41),
  //           thickness: 1,
  //           height: 0,
  //         ),
  //       ),
  //       SizedBox(height: 8),
  //     ],
  //   );
  // }

  // Widget _buildSectionText(String text) {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: 12),
  //     child: Row(
  //       children: [
  //         Expanded(
  //           child: Text(
  //             text,
  //             style: TextStyle(
  //               color: Colors.black,
  //               fontSize: 8,
  //               fontWeight: FontWeight.normal,
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildWorkExperience(
  //   String title,
  //   String company,
  //   String website,
  //   String duration,
  // ) {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text(
  //               title,
  //               style: TextStyle(
  //                 color: Colors.black,
  //                 fontSize: 8,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               duration,
  //               style: TextStyle(
  //                 color: Colors.black,
  //                 fontSize: 8,
  //                 fontWeight: FontWeight.normal,
  //               ),
  //             ),
  //           ],
  //         ),
  //         Text(
  //           company,
  //           style: TextStyle(
  //             color: Colors.black,
  //             fontStyle: FontStyle.italic,
  //             fontSize: 8,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //         Text(
  //           website,
  //           style: TextStyle(
  //             color: Colors.black,
  //             fontSize: 8,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildEducationItem(
  //   String degree,
  //   String institution,
  //   String duration,
  // ) {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: 8),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text(
  //               degree,
  //               style: TextStyle(
  //                 color: Colors.black,
  //                 fontSize: 8,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             Text(
  //               duration,
  //               style: TextStyle(
  //                 color: Colors.black,
  //                 fontSize: 8,
  //                 fontWeight: FontWeight.normal,
  //               ),
  //             ),
  //           ],
  //         ),
  //         Text(
  //           institution,
  //           style: TextStyle(
  //             color: Colors.black,
  //             fontStyle: FontStyle.italic,
  //             fontSize: 8,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildSkillsSection() {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: 12),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               _buildSkillItem('Flutter & Dart'),
  //               _buildSkillItem('Firebase Suite'),
  //               _buildSkillItem('Backend Development'),
  //               _buildSkillItem('State Management'),
  //               _buildSkillItem('DevOps & Deployment'),
  //             ],
  //           ),
  //         ),
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               _buildSkillItem('Al & ML Integration'),
  //               _buildSkillItem('Databases'),
  //               _buildSkillItem('Version Control'),
  //               _buildSkillItem('Project Tools'),
  //               _buildSkillItem('Push Notifications'),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildSkillItem(String skill) {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: 4),
  //     child: Row(
  //       children: [
  //         _buildDot(),
  //         SizedBox(width: 4),
  //         Text(skill, style: TextStyle(fontSize: 7)),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildExperienceItem(
  //   String title,
  //   String company,
  //   String duration,
  //   List<String> points,
  // ) {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           title,
  //           style: TextStyle(
  //             color: Colors.black,
  //             fontSize: 8,
  //             fontWeight: FontWeight.bold,
  //           ),
  //         ),
  //         Text(
  //           company,
  //           style: TextStyle(
  //             color: Colors.black,
  //             fontStyle: FontStyle.italic,
  //             fontSize: 8,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //         Text(
  //           duration,
  //           style: TextStyle(
  //             color: Colors.black,
  //             fontSize: 8,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //         SizedBox(height: 4),
  //         ...points.map(
  //           (point) => Padding(
  //             padding: EdgeInsets.only(left: 8, bottom: 2),
  //             child: Row(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text('- ', style: TextStyle(fontSize: 7)),
  //                 Expanded(child: Text(point, style: TextStyle(fontSize: 7))),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildModernSection(String title, List<String> content) {
  //   return Column(
  //     children: [
  //       Container(
  //         height: 20,
  //         width: double.infinity,
  //         color: Colors.grey[200],
  //         child: Center(
  //           child: Text(
  //             title,
  //             style: TextStyle(
  //               color: Colors.green[800],
  //               fontSize: 10,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //       ),
  //       Padding(
  //         padding: EdgeInsets.all(8),
  //         child: Column(
  //           children: content
  //               .map(
  //                 (item) => Padding(
  //                   padding: EdgeInsets.only(bottom: 4),
  //                   child: Text(item, style: TextStyle(fontSize: 8)),
  //                 ),
  //               )
  //               .toList(),
  //         ),
  //       ),
  //       SizedBox(height: 12),
  //     ],
  //   );
  // }

  // Widget _buildExecutiveSection(String title, List<String> content) {
  //   return Column(
  //     children: [
  //       Container(
  //         height: 20,
  //         width: double.infinity,
  //         color: Color(0xffeeeef6),
  //         child: Center(
  //           child: Text(
  //             title,
  //             style: TextStyle(
  //               color: Color(0xff384c41),
  //               fontSize: 10,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //       ),
  //       Padding(
  //         padding: EdgeInsets.all(8),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: content
  //               .map(
  //                 (item) => Padding(
  //                   padding: EdgeInsets.only(bottom: 4),
  //                   child: Text(item, style: TextStyle(fontSize: 8)),
  //                 ),
  //               )
  //               .toList(),
  //         ),
  //       ),
  //       SizedBox(height: 12),
  //     ],
  //   );
  // }

  // // Widget _buildCustomizessssButton(int templateId) {
  //   return SizedBox(
  //     width: double.infinity,
  //     child: Material(
  //       color: Colors.transparent,
  //       child: InkWell(
  //         onTap: () => _handleCustomizePressed(templateId),
  //         borderRadius: BorderRadius.circular(12),
  //         child: Container(
  //           width: double.infinity,
  //           padding: const EdgeInsets.symmetric(vertical: 18),
  //           decoration: BoxDecoration(
  //             gradient: LinearGradient(
  //               colors: [AppColors.primaryOrange, Color(0xffFF8520)],
  //               begin: Alignment.topLeft,
  //               end: Alignment.bottomRight,
  //             ),
  //             borderRadius: BorderRadius.circular(12),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: AppColors.primaryOrange.withOpacity(0.4),
  //                 blurRadius: 12,
  //                 offset: const Offset(0, 6),
  //               ),
  //             ],
  //           ),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Icon(Icons.edit_document, color: Colors.white, size: 22),
  //               const SizedBox(width: 12),
  //               Text(
  //                 'Customize This Template',
  //                 style: TextStyle(
  //                   fontFamily: 'Sora',
  //                   fontSize: 17,
  //                   fontWeight: FontWeight.w700,
  //                   color: Colors.white,
  //                   letterSpacing: 0.5,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // // REMAINING METHODS FROM ORIGINAL CODE
  // Widget _buildTemplatesList() {
  //   return ListView.builder(
  //     shrinkWrap: true,
  //     physics: const NeverScrollableScrollPhysics(),
  //     itemCount: TemplateCategory.templates.length,
  //     itemBuilder: (context, index) {
  //       return Container(
  //         margin: const EdgeInsets.only(bottom: 16),
  //         child: _buildTemplateCard(
  //           template: TemplateCategory.templates[index],
  //           index: index,
  //           isMobile: true,
  //         ),
  //       );
  //     },
  //   );
  // }

  // Widget _buildHeaderSection({
  //   required double titleSize,
  //   required double subtitleSize,
  //   bool isMobile = false,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         'Choose Your Template',
  //         style: TextStyle(
  //           fontWeight: FontWeight.w700,
  //           fontSize: isMobile ? 20 : titleSize * 0.8,
  //           color: Colors.black,
  //           fontFamily: 'Sora',
  //         ),
  //       ),
  //       SizedBox(height: isMobile ? 8 : 12),
  //       Text(
  //         'Select a template that best represents your professional style',
  //         style: TextStyle(
  //           fontSize: isMobile ? 14 : subtitleSize * 0.8,
  //           color: AppColors.textSecondary,
  //           fontFamily: 'Sora',
  //           height: 1.5,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildTemplateCard({
  //   required Template template,
  //   required int index,
  //   required bool isMobile,
  // }) {
  //   final selected = widget.selectedTemplateIndex == template.id;
  //   final isHovered = _hoveredCardIndex == index;

  //   return MouseRegion(
  //     onEnter: (_) => setState(() => _hoveredCardIndex = index),
  //     onExit: (_) => setState(() => _hoveredCardIndex = -1),
  //     child: GestureDetector(
  //       onTap: () {
  //         print(
  //           "🎯 Template card tapped - ID: ${template.id}, Title: ${template.title}",
  //         );
  //         widget.onTemplateSelected(template.id);
  //         setState(() {});
  //       },
  //       child: AnimatedContainer(
  //         duration: const Duration(milliseconds: 300),
  //         decoration: BoxDecoration(
  //           color: isHovered
  //               ? AppColors.hoverOrange.withOpacity(0.05)
  //               : AppColors.backgroundWhite,
  //           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
  //           border: Border.all(
  //             color: selected
  //                 ? AppColors.primaryPurple
  //                 : isHovered
  //                 ? AppColors.hoverOrange
  //                 : AppColors.borderColor,
  //             width: selected ? 2.5 : (isHovered ? 1.5 : 1),
  //           ),
  //           boxShadow: [
  //             if (selected || isHovered)
  //               BoxShadow(
  //                 color: selected
  //                     ? AppColors.primaryPurple.withOpacity(0.15)
  //                     : AppColors.hoverOrange.withOpacity(0.1),
  //                 blurRadius: 12,
  //                 spreadRadius: 2,
  //                 offset: const Offset(0, 4),
  //               ),
  //             BoxShadow(
  //               color: Colors.grey.shade100,
  //               blurRadius: 4,
  //               offset: const Offset(0, 2),
  //             ),
  //           ],
  //         ),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.stretch,
  //           children: [
  //             // Template Preview Image
  //             SizedBox(
  //               height: isMobile ? 240 : 320,
  //               child: Stack(
  //                 children: [
  //                   // Template Image with Loading State
  //                   ClipRRect(
  //                     borderRadius: const BorderRadius.only(
  //                       topLeft: Radius.circular(AppSizes.borderRadius),
  //                       topRight: Radius.circular(AppSizes.borderRadius),
  //                     ),
  //                     child: Image.asset(
  //                       template.imagePath,
  //                       fit: BoxFit.contain,
  //                       width: double.infinity,
  //                       height: double.infinity,
  //                       errorBuilder: (context, error, stackTrace) {
  //                         return Container(
  //                           color: _getTemplateColor(
  //                             template.id,
  //                           ).withOpacity(0.1),
  //                           child: Center(
  //                             child: Column(
  //                               mainAxisAlignment: MainAxisAlignment.center,
  //                               children: [
  //                                 Icon(
  //                                   Icons.description_outlined,
  //                                   size: isMobile ? 50 : 60,
  //                                   color: _getTemplateColor(
  //                                     template.id,
  //                                   ).withOpacity(0.6),
  //                                 ),
  //                                 const SizedBox(height: 12),
  //                                 Text(
  //                                   template.title,
  //                                   style: TextStyle(
  //                                     color: _getTemplateColor(template.id),
  //                                     fontSize: isMobile ? 16 : 18,
  //                                     fontWeight: FontWeight.w600,
  //                                     fontFamily: 'Sora',
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         );
  //                       },
  //                     ),
  //                   ),

  //                   // Selection Overlay
  //                   if (selected)
  //                     Container(
  //                       decoration: BoxDecoration(
  //                         color: AppColors.primaryPurple.withOpacity(0.15),
  //                         borderRadius: const BorderRadius.only(
  //                           topLeft: Radius.circular(AppSizes.borderRadius),
  //                           topRight: Radius.circular(AppSizes.borderRadius),
  //                         ),
  //                       ),
  //                     ),

  //                   // Hover Effect with Customize Button
  //                   if (isHovered)
  //                     Container(
  //                       width: double.infinity,
  //                       height: double.infinity,
  //                       decoration: BoxDecoration(
  //                         color: AppColors.hoverOrange.withOpacity(0.08),
  //                         borderRadius: const BorderRadius.only(
  //                           topLeft: Radius.circular(AppSizes.borderRadius),
  //                           topRight: Radius.circular(AppSizes.borderRadius),
  //                         ),
  //                       ),
  //                       child: Center(
  //                         child: Material(
  //                           color: Colors.transparent,
  //                           child: InkWell(
  //                             onTap: () {
  //                               print(
  //                                 "🎨 Customize button clicked from hover - Template ID: ${template.id}",
  //                               );
  //                               _handleCustomizePressed(template.id);
  //                             },
  //                             borderRadius: BorderRadius.circular(30),
  //                             child: Container(
  //                               padding: EdgeInsets.symmetric(
  //                                 horizontal: isMobile ? 24 : 28,
  //                                 vertical: isMobile ? 14 : 16,
  //                               ),
  //                               decoration: BoxDecoration(
  //                                 color: AppColors.hoverOrange,
  //                                 borderRadius: BorderRadius.circular(30),
  //                                 boxShadow: [
  //                                   BoxShadow(
  //                                     color: AppColors.hoverOrange.withOpacity(
  //                                       0.5,
  //                                     ),
  //                                     blurRadius: 8,
  //                                     offset: const Offset(0, 3),
  //                                   ),
  //                                 ],
  //                               ),
  //                               child: Row(
  //                                 mainAxisSize: MainAxisSize.min,
  //                                 children: [
  //                                   Icon(
  //                                     Icons.edit,
  //                                     color: Colors.white,
  //                                     size: isMobile ? 18 : 20,
  //                                   ),
  //                                   const SizedBox(width: 10),
  //                                   Text(
  //                                     "Customize",
  //                                     style: TextStyle(
  //                                       fontSize: isMobile ? 14 : 16,
  //                                       fontFamily: "Sora",
  //                                       fontWeight: FontWeight.w600,
  //                                       color: Colors.white,
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),

  //                   // Selection Checkmark
  //                   if (selected)
  //                     Positioned(
  //                       top: isMobile ? 12 : 16,
  //                       right: isMobile ? 12 : 16,
  //                       child: Container(
  //                         padding: const EdgeInsets.all(8),
  //                         decoration: BoxDecoration(
  //                           color: Colors.white,
  //                           shape: BoxShape.circle,
  //                           boxShadow: [
  //                             BoxShadow(
  //                               color: Colors.black.withOpacity(0.2),
  //                               blurRadius: 8,
  //                               offset: const Offset(0, 3),
  //                             ),
  //                           ],
  //                         ),
  //                         child: Icon(
  //                           Icons.check_circle_rounded,
  //                           color: AppColors.primaryPurple,
  //                           size: isMobile ? 22 : 26,
  //                         ),
  //                       ),
  //                     ),

  //                   // Debug ID Badge (for testing)
  //                   if (kDebugMode) // Only show in debug mode
  //                     Positioned(
  //                       top: isMobile ? 8 : 12,
  //                       left: isMobile ? 8 : 12,
  //                       child: Container(
  //                         padding: const EdgeInsets.symmetric(
  //                           horizontal: 8,
  //                           vertical: 4,
  //                         ),
  //                         decoration: BoxDecoration(
  //                           color: Colors.black.withOpacity(0.7),
  //                           borderRadius: BorderRadius.circular(8),
  //                         ),
  //                         child: Text(
  //                           "ID: ${template.id}",
  //                           style: const TextStyle(
  //                             color: Colors.white,
  //                             fontSize: 10,
  //                             fontWeight: FontWeight.bold,
  //                             fontFamily: 'Sora',
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                 ],
  //               ),
  //             ),

  //             // Template Info
  //             Padding(
  //               padding: EdgeInsets.all(isMobile ? 18 : 22),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       // Title
  //                       SizedBox(
  //                         height: isMobile ? 26 : 30,
  //                         child: AutoSizeText(
  //                           template.title,
  //                           style: TextStyle(
  //                             fontWeight: FontWeight.w700,
  //                             fontSize: isMobile ? 18 : 20,
  //                             fontFamily: 'Sora',
  //                             color: AppColors.textPrimary,
  //                           ),
  //                           maxLines: 1,
  //                           minFontSize: 16,
  //                           overflow: TextOverflow.ellipsis,
  //                         ),
  //                       ),

  //                       const SizedBox(height: 10),

  //                       // Tag
  //                       Container(
  //                         padding: const EdgeInsets.symmetric(
  //                           horizontal: 16,
  //                           vertical: 8,
  //                         ),
  //                         decoration: BoxDecoration(
  //                           color: selected
  //                               ? AppColors.primaryPurple.withOpacity(0.1)
  //                               : isHovered
  //                               ? AppColors.hoverOrange.withOpacity(0.1)
  //                               : AppColors.lightGrey,
  //                           borderRadius: BorderRadius.circular(20),
  //                           border: Border.all(
  //                             color: selected
  //                                 ? AppColors.primaryPurple.withOpacity(0.3)
  //                                 : isHovered
  //                                 ? AppColors.hoverOrange.withOpacity(0.3)
  //                                 : AppColors.mediumGrey,
  //                             width: 1,
  //                           ),
  //                         ),
  //                         child: Text(
  //                           template.tag,
  //                           style: TextStyle(
  //                             color: selected
  //                                 ? AppColors.primaryPurple
  //                                 : isHovered
  //                                 ? AppColors.hoverOrange
  //                                 : AppColors.textSecondary,
  //                             fontSize: isMobile ? 12 : 14,
  //                             fontWeight: FontWeight.w600,
  //                             fontFamily: 'Sora',
  //                           ),
  //                         ),
  //                       ),

  //                       const SizedBox(height: 14),

  //                       // Subtitle
  //                       SizedBox(
  //                         height: isMobile ? 50 : 60,
  //                         child: AutoSizeText(
  //                           template.subtitle,
  //                           style: TextStyle(
  //                             color: isHovered
  //                                 ? Colors.grey.shade800
  //                                 : AppColors.textSecondary,
  //                             fontSize: isMobile ? 14 : 15,
  //                             fontFamily: 'Sora',
  //                             height: 1.4,
  //                           ),
  //                           minFontSize: 10,
  //                           maxLines: 3,
  //                           overflow: TextOverflow.ellipsis,
  //                         ),
  //                       ),
  //                     ],
  //                   ),

  //                   const SizedBox(height: 18),

  //                   // Select Button
  //                   SizedBox(
  //                     width: double.infinity,
  //                     child: Material(
  //                       color: Colors.transparent,
  //                       child: InkWell(
  //                         onTap: () {
  //                           print(
  //                             "🔄 Select button clicked - Template ID: ${template.id}",
  //                           );
  //                           widget.onTemplateSelected(template.id);
  //                           setState(() {});
  //                         },
  //                         borderRadius: BorderRadius.circular(10),
  //                         child: Container(
  //                           width: double.infinity,
  //                           padding: EdgeInsets.symmetric(
  //                             vertical: isMobile ? 14 : 16,
  //                           ),
  //                           decoration: BoxDecoration(
  //                             color: selected
  //                                 ? AppColors.primaryPurple
  //                                 : isHovered
  //                                 ? AppColors.hoverOrange
  //                                 : AppColors.lightGrey,
  //                             borderRadius: BorderRadius.circular(10),
  //                             border: Border.all(
  //                               color: selected
  //                                   ? AppColors.primaryPurple
  //                                   : isHovered
  //                                   ? AppColors.hoverOrange
  //                                   : AppColors.mediumGrey,
  //                               width: selected || isHovered ? 0 : 1,
  //                             ),
  //                             boxShadow: (selected || isHovered)
  //                                 ? [
  //                                     BoxShadow(
  //                                       color:
  //                                           (selected
  //                                                   ? AppColors.primaryPurple
  //                                                   : AppColors.hoverOrange)
  //                                               .withOpacity(0.3),
  //                                       blurRadius: 8,
  //                                       offset: const Offset(0, 3),
  //                                     ),
  //                                   ]
  //                                 : null,
  //                           ),
  //                           child: Text(
  //                             selected ? 'Selected' : 'Select Template',
  //                             textAlign: TextAlign.center,
  //                             style: TextStyle(
  //                               fontFamily: 'Sora',
  //                               fontSize: isMobile ? 15 : 16,
  //                               fontWeight: FontWeight.w600,
  //                               color: selected || isHovered
  //                                   ? Colors.white
  //                                   : AppColors.textSecondary,
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildPreviewSection({
  //   required double previewHeight,
  //   required double titleSize,
  //   bool isMobile = false,
  // }) {
  //   final selectedTemplate = widget.selectedTemplateIndex == -1
  //       ? TemplateCategory.templates.first
  //       : TemplateCategory.templates.firstWhere(
  //           (t) => t.id == widget.selectedTemplateIndex,
  //           orElse: () => TemplateCategory.templates.first,
  //         );

  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         'Preview: ${selectedTemplate.title}',
  //         style: TextStyle(
  //           fontWeight: FontWeight.w700,
  //           fontSize: isMobile ? 18 : titleSize * 0.8,
  //           color: Colors.black,
  //           fontFamily: 'Sora',
  //         ),
  //       ),

  //       SizedBox(height: isMobile ? 16 : 20),

  //       // Preview Container
  //       Container(
  //         height: previewHeight,
  //         width: double.infinity,
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
  //           border: Border.all(color: AppColors.borderColor),
  //           color: AppColors.backgroundWhite,
  //           boxShadow: [
  //             BoxShadow(
  //               color: Colors.grey.shade100,
  //               blurRadius: 8,
  //               offset: const Offset(0, 4),
  //             ),
  //           ],
  //         ),
  //         child: Column(
  //           children: [
  //             // Preview Header
  //             Container(
  //               height: isMobile ? 60 : 70,
  //               padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 20),
  //               decoration: BoxDecoration(
  //                 color: _getTemplateColor(selectedTemplate.id),
  //                 borderRadius: const BorderRadius.only(
  //                   topLeft: Radius.circular(AppSizes.borderRadius),
  //                   topRight: Radius.circular(AppSizes.borderRadius),
  //                 ),
  //               ),
  //               child: Row(
  //                 children: [
  //                   Icon(
  //                     Icons.visibility,
  //                     color: Colors.white,
  //                     size: isMobile ? 22 : 24,
  //                   ),
  //                   const SizedBox(width: 12),
  //                   Expanded(
  //                     child: AutoSizeText(
  //                       '${selectedTemplate.title} - Live Preview',
  //                       style: TextStyle(
  //                         color: Colors.white,
  //                         fontSize: isMobile ? 15 : 16,
  //                         fontWeight: FontWeight.w600,
  //                         fontFamily: 'Sora',
  //                       ),
  //                       maxLines: 1,
  //                       minFontSize: 13,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),

  //             // Preview Content
  //             Expanded(
  //               child: Container(
  //                 padding: EdgeInsets.all(isMobile ? 12 : 16),
  //                 child: ClipRRect(
  //                   borderRadius: BorderRadius.circular(8),
  //                   child: Image.asset(
  //                     selectedTemplate.imagePath,
  //                     fit: BoxFit.contain,
  //                     width: double.infinity,
  //                     height: double.infinity,
  //                     errorBuilder: (context, error, stackTrace) {
  //                       return Container(
  //                         color: AppColors.lightGrey,
  //                         child: Column(
  //                           mainAxisAlignment: MainAxisAlignment.center,
  //                           children: [
  //                             Icon(
  //                               Icons.visibility_off,
  //                               size: isMobile ? 48 : 56,
  //                               color: Colors.grey.shade400,
  //                             ),
  //                             const SizedBox(height: 16),
  //                             Text(
  //                               'Preview Not Available',
  //                               style: TextStyle(
  //                                 fontSize: isMobile ? 16 : 18,
  //                                 color: Colors.grey.shade700,
  //                                 fontWeight: FontWeight.w600,
  //                                 fontFamily: 'Sora',
  //                               ),
  //                             ),
  //                             const SizedBox(height: 8),
  //                             Text(
  //                               selectedTemplate.title,
  //                               style: TextStyle(
  //                                 fontSize: isMobile ? 14 : 15,
  //                                 color: Colors.grey.shade600,
  //                                 fontFamily: 'Sora',
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       );
  //                     },
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Color _getTemplatesColor(int templateId) {
  //   final colors = [
  //     AppColors.primaryPurple,
  //     const Color(0xff2E7D32),
  //     AppColors.hoverOrange,
  //     const Color(0xff1565C0),
  //     const Color(0xff6A1B9A),
  //   ];
  //   return colors[templateId % colors.length];
  // }

  // Helper Methods for Experience Items
  //   Widget _buildExperienceoItem({
  //     required String title,
  //     required String period,
  //     required String company,
  //     required List<String> bullets,
  //   }) {
  //     return Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           title,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
  //         ),
  //         Text(
  //           period,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           company,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
  //         ),
  //         SizedBox(height: 2),
  //         ...bullets.map(
  //           (bullet) => Padding(
  //             padding: const EdgeInsets.only(bottom: 2),
  //             child: Row(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Container(
  //                   height: 3,
  //                   width: 3,
  //                   margin: EdgeInsets.only(top: 4),
  //                   decoration: BoxDecoration(
  //                     color: Colors.black,
  //                     shape: BoxShape.circle,
  //                   ),
  //                 ),
  //                 SizedBox(width: 2),
  //                 Expanded(
  //                   child: Text(
  //                     bullet,
  //                     style: GoogleFonts.openSans(
  //                       fontSize: 7,
  //                       fontWeight: FontWeight.w500,
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  //   // Helper Methods for Project Items
  //   Widget _buildProjectoItem({
  //     required String title,
  //     required String type,
  //     required String description,
  //   }) {
  //     return Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           title,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           type,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           description,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
  //         ),
  //       ],
  //     );
  //   }

  //   // Helper Methods for Education Items
  //   Widget _buildEducationoItem({
  //     required String degree,
  //     required String institution,
  //     required String period,
  //   }) {
  //     return Column(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Column(
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               degree,
  //               style: GoogleFonts.openSans(
  //                 fontSize: 7,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             SizedBox(height: 2),
  //             Text(
  //               institution,
  //               style: GoogleFonts.openSans(
  //                 fontSize: 7,
  //                 fontWeight: FontWeight.normal,
  //               ),
  //             ),
  //             SizedBox(height: 2),
  //           ],
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           period,
  //           style: GoogleFonts.openSans(
  //             fontSize: 7,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  //   Widget _buildCard16Preview() {
  //     var size = MediaQuery.of(context).size;

  //     // Define all the data locally within this method
  //     final String name = 'Arham Sarwar';
  //     final String location = 'Punjab, Pakistan';
  //     final String email = 'arhamsarawar786@gmail.com';

  //     final String profileSummary =
  //         'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions.Passionate about building scalable, high-quality applications that drive innovation.';

  //     // Skills data
  //     final List<String> skills = [
  //       'Flutter & Dart',
  //       'Firebase Suite',
  //       'Backend Development',
  //       'State Management',
  //       'DevOps & Deployment',
  //       'Al & ML Integration',
  //     ];

  //     // Education data
  //     final List<Map<String, dynamic>> education = [
  //       {
  //         'degree': 'Bachelors in Information Technology',
  //         'institution': 'University of Punjab Lahore',
  //         'period': '2019 - 2023',
  //       },
  //       {
  //         'degree': 'Fs.c Pre-Engineering',
  //         'institution': 'Islamia College, Lahore',
  //         'period': '2016 - 2019',
  //       },
  //       {
  //         'degree': 'Matric',
  //         'institution': 'Islamia High School, Lahore',
  //         'period': '2014 - 2016',
  //       },
  //     ];

  //     // Awards data
  //     final List<Map<String, String>> awards = [
  //       {'title': 'Thining Rights', 'year': '2015'},
  //       {'title': 'Chairman\'s', 'year': '2010'},
  //     ];

  //     // Languages data
  //     final List<Map<String, String>> languages = [
  //       {'language': 'English', 'proficiency': 'Native'},
  //       {'language': 'Urdu', 'proficiency': 'Native'},
  //       {'language': 'Arabic', 'proficiency': 'Native'},
  //     ];

  //     // Hobbies data
  //     final List<String> hobbies = ['Boxing', 'Running', 'Surfing'];

  //     // Experience data
  //     final List<Map<String, dynamic>> experience = [
  //       {
  //         'title':
  //             'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
  //         'company': 'SecureHops | www.securehops.com',
  //         'period': 'Sept 2023 - Jan 2025',
  //         'bullets': [
  //           'Developed cross-platform mobile apps using Flutter and Firebase.',
  //           'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //           'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //           'Promoted for delivering high-quality solutions and mentoring junior developers.',
  //         ],
  //       },
  //       {
  //         'title': 'Team Lead (Flutter + Backend) [Promoted]',
  //         'company': 'SecureHops | www.securehops.com',
  //         'period': 'Jan 2023 - Jan 2025',
  //         'bullets': [
  //           'Developed cross-platform mobile apps using Flutter and Firebase.',
  //           'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //           'Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //         ],
  //       },
  //       {
  //         'title': 'Senior Flutter Developer + Backend [Promoted]',
  //         'company': 'SecureHops | www.securehops.com',
  //         'period': 'July 2022 - Jan 2025',
  //         'bullets': [
  //           'Developed cross-platform mobile apps using Flutter and Firebase.',
  //           'Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.',
  //         ],
  //       },
  //       {
  //         'title': 'Flutter Developer',
  //         'company': 'TYDIUP LIMITED',
  //         'period': 'April 2024 - Sept 2025',
  //         'bullets': [
  //           'Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.',
  //           'Implemented user-friendly booking, scheduling, and service management features.',
  //           'Built secure payment and customer profile modules to streamline the service process.',
  //         ],
  //       },
  //       {
  //         'title': 'Flutter Developer',
  //         'company': 'Salamgram.inc',
  //         'period': 'Mar 2019 - Jan 2025',
  //         'bullets': [
  //           'As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download',
  //           'Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement',
  //           'Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates',
  //         ],
  //       },
  //       {
  //         'title': 'Flutter Developer',
  //         'company': 'Fiverr | Upwork',
  //         'period': 'April 2020 - Sept 2022',
  //         'bullets': [
  //           'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.',
  //           'Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems',
  //           'Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication',
  //         ],
  //       },
  //       {
  //         'title': 'Flutter Developer',
  //         'company': 'Sendsorta',
  //         'period': 'Sept 2024 - Dec 2024',
  //         'bullets': [
  //           'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.',
  //           'Applied leadership skills to manage projects holistically and drive team success.',
  //           'Contributed proactively by suggesting innovative ideas beyond assigned tickets',
  //           'Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.',
  //         ],
  //       },
  //       {
  //         'title': 'Flutter Developer',
  //         'company': 'WeTeach',
  //         'period': 'Dec 2024 - Present',
  //         'bullets': [
  //           'Developed and launched an app with 5K+ downloads and a 12+ content rating.',
  //           'Built a platform enabling users to sign up and earn by sharing their knowledge and skills.',
  //           'Integrated features for learners to hire experts for quick professional guidance.',
  //           'Designed solutions that help users solve problems efficiently and gain the right direction.',
  //         ],
  //       },
  //       {
  //         'title': 'CTO & Flutter Developer',
  //         'company': 'Harry Clark',
  //         'period': 'Dec 2024 - Present',
  //         'bullets': [
  //           'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads',
  //           'Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension',
  //           'Fouced on delivering a spiritually enriching experience with design and innovative features',
  //           'Achieved 10K+ downloads through robust nerformance. user engagement and continuous undates',
  //         ],
  //       },
  //     ];

  //     // Projects data
  //     final List<Map<String, dynamic>> projects = [
  //       {
  //         'title': 'Sendsorta',
  //         'type': 'Complete Functional App',
  //         'description':
  //             'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.',
  //       },
  //       {
  //         'title': 'Rafeal',
  //         'type': 'Complete Functional App',
  //         'description':
  //             'Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.',
  //       },
  //       {
  //         'title': 'Certainli.se',
  //         'type': 'Complete Functional App',
  //         'description':
  //             'Certainli, born from a deep comprehension of modern challenges in product compliance, is driven by a team with extensive expertise in product development, electronics design, B2B software, and compliance. Co-founded by Hidden Dreams, a Swedish venture builder renowned for innovative software solutions, Certainli is dedicated to simplifying electronic product compliance, with a specific emphasis on supplier documentation. The certain.se portfolio website provides a glimpse into Certainli\'s commitment to addressing these industry challenges.',
  //       },
  //       {
  //         'title': 'Griot Connects',
  //         'type': 'Complete Functional App',
  //         'description':
  //             'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.',
  //       },
  //     ];

  //     return SingleChildScrollView(
  //       child: Container(
  //         color: Colors.white,
  //         child: Padding(
  //           padding: EdgeInsets.only(
  //             left: size.width * 0.0,
  //             right: size.width * 0.0,
  //             top: size.height * 0.0,
  //             bottom: size.height * 0.0,
  //           ),
  //           child: Column(
  //             children: [
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Padding(
  //                     padding: EdgeInsets.only(bottom: size.height * 0.03),
  //                     child: Column(
  //                       mainAxisAlignment: MainAxisAlignment.center,
  //                       crossAxisAlignment: CrossAxisAlignment.center,
  //                       children: [
  //                         Text(
  //                           name,
  //                           style: GoogleFonts.openSans(
  //                             fontSize: 20,
  //                             fontWeight: FontWeight.bold,
  //                             color: Colors.black,
  //                           ),
  //                         ),
  //                         SizedBox(height: size.height * 0.003),
  //                         Row(
  //                           children: [
  //                             Text(
  //                               '$location  |  ',
  //                               style: GoogleFonts.openSans(
  //                                 fontSize: 8,
  //                                 color: Colors.black,
  //                                 fontWeight: FontWeight.normal,
  //                               ),
  //                             ),
  //                             Text(
  //                               email,
  //                               style: GoogleFonts.openSans(
  //                                 fontSize: 8,
  //                                 color: Colors.black,
  //                                 fontWeight: FontWeight.normal,
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //               Divider(color: Colors.grey[400]),

  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.start,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   // Left Column (60% width)
  //                   SizedBox(
  //                     width: size.width * 0.21,
  //                     child: Padding(
  //                       padding: EdgeInsets.only(right: size.width * 0.02),
  //                       child: Column(
  //                         children: [
  //                           // PROFILE SECTION
  //                           Padding(
  //                             padding: EdgeInsets.only(top: size.height * 0.007),
  //                             child: Column(
  //                               mainAxisAlignment: MainAxisAlignment.start,
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               children: [
  //                                 Text(
  //                                   "PROFILE ",
  //                                   style: GoogleFonts.openSans(
  //                                     fontSize: 10,
  //                                     fontWeight: FontWeight.bold,
  //                                     color: Color(0xff8B8B8B),
  //                                   ),
  //                                 ),
  //                                 SizedBox(height: size.height * 0.01),
  //                                 Container(
  //                                   child: Text(
  //                                     profileSummary,
  //                                     style: GoogleFonts.openSans(
  //                                       fontSize: 7,
  //                                       fontWeight: FontWeight.normal,
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 SizedBox(height: size.height * 0.02),
  //                               ],
  //                             ),
  //                           ),

  //                           // EXPERIENCE SECTION
  //                           Container(
  //                             child: Column(
  //                               children: [
  //                                 Row(
  //                                   crossAxisAlignment: CrossAxisAlignment.end,
  //                                   children: [
  //                                     Text(
  //                                       "EXPERIENCE ",
  //                                       style: GoogleFonts.openSans(
  //                                         fontSize: 10,
  //                                         fontWeight: FontWeight.bold,
  //                                         color: Color(0xff8B8B8B),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                                 SizedBox(height: size.height * 0.01),
  //                                 ...experience.map(
  //                                   (exp) => Padding(
  //                                     padding: EdgeInsets.only(bottom: 15),
  //                                     child: _buildExperienceuItem(
  //                                       title: exp['title']!,
  //                                       period: exp['period']!,
  //                                       company: exp['company']!,
  //                                       bullets: exp['bullets']!,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),

  //                           SizedBox(height: size.height * 0.02),

  //                           // PROJECTS SECTION
  //                           Container(
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               children: [
  //                                 Row(
  //                                   crossAxisAlignment: CrossAxisAlignment.end,
  //                                   children: [
  //                                     Text(
  //                                       "PROJECTS ",
  //                                       style: GoogleFonts.openSans(
  //                                         fontSize: 10,
  //                                         fontWeight: FontWeight.bold,
  //                                         color: Color(0xff8B8B8B),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                                 SizedBox(height: size.height * 0.01),
  //                                 ...projects.map(
  //                                   (project) => Padding(
  //                                     padding: EdgeInsets.only(bottom: 15),
  //                                     child: _buildProjectuItem(
  //                                       title: project['title']!,
  //                                       type: project['type']!,
  //                                       description: project['description']!,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),

  //                   // Right Column (23% width)
  //                   Padding(
  //                     padding: EdgeInsets.only(right: 0),
  //                     child: SizedBox(
  //                       width: size.width * 0.10,
  //                       child: Padding(
  //                         padding: EdgeInsets.only(),
  //                         child: Column(
  //                           children: [
  //                             Padding(
  //                               padding: EdgeInsets.only(),
  //                               child: Container(
  //                                 child: Column(
  //                                   crossAxisAlignment: CrossAxisAlignment.start,
  //                                   mainAxisAlignment: MainAxisAlignment.start,
  //                                   children: [
  //                                     // SKILLS SECTION
  //                                     Text(
  //                                       "SKILLS",
  //                                       style: GoogleFonts.openSans(
  //                                         fontWeight: FontWeight.bold,
  //                                         fontSize: 9,
  //                                         color: Color(0xff8B8B8B),
  //                                       ),
  //                                     ),
  //                                     SizedBox(height: size.height * 0.01),
  //                                     Container(
  //                                       child: Column(
  //                                         children: skills
  //                                             .map(
  //                                               (skill) => Padding(
  //                                                 padding: EdgeInsets.only(
  //                                                   bottom: size.height * 0.004,
  //                                                 ),
  //                                                 child: Row(
  //                                                   children: [
  //                                                     Container(
  //                                                       height: 3,
  //                                                       width: 3,
  //                                                       decoration: BoxDecoration(
  //                                                         shape: BoxShape.circle,
  //                                                         color: Colors.black,
  //                                                       ),
  //                                                     ),
  //                                                     Text(
  //                                                       ' $skill',
  //                                                       style: GoogleFonts.openSans(
  //                                                         fontSize:
  //                                                             skill ==
  //                                                                     'Flutter & Dart' ||
  //                                                                 skill ==
  //                                                                     'DevOps & Deployment'
  //                                                             ? 7
  //                                                             : 6,
  //                                                         fontWeight:
  //                                                             FontWeight.normal,
  //                                                       ),
  //                                                     ),
  //                                                   ],
  //                                                 ),
  //                                               ),
  //                                             )
  //                                             .toList(),
  //                                       ),
  //                                     ),
  //                                     SizedBox(height: size.height * 0.02),

  //                                     // EDUCATION SECTION
  //                                     Container(
  //                                       child: Column(
  //                                         children: [
  //                                           Row(
  //                                             crossAxisAlignment:
  //                                                 CrossAxisAlignment.end,
  //                                             children: [
  //                                               Text(
  //                                                 "EDUCATION ",
  //                                                 style: GoogleFonts.openSans(
  //                                                   fontSize: 10,
  //                                                   fontWeight: FontWeight.bold,
  //                                                   color: Color(0xff8B8B8B),
  //                                                 ),
  //                                               ),
  //                                             ],
  //                                           ),
  //                                           SizedBox(height: size.height * 0.01),
  //                                           ...education.map(
  //                                             (edu) => Padding(
  //                                               padding: EdgeInsets.only(
  //                                                 bottom: 15,
  //                                               ),
  //                                               child: _buildEducationuItem(
  //                                                 degree: edu['degree']!,
  //                                                 institution:
  //                                                     edu['institution']!,
  //                                                 period: edu['period']!,
  //                                               ),
  //                                             ),
  //                                           ),
  //                                         ],
  //                                       ),
  //                                     ),

  //                                     // AWARDS SECTION
  //                                     SizedBox(height: size.height * 0.03),
  //                                     Container(
  //                                       child: Column(
  //                                         crossAxisAlignment:
  //                                             CrossAxisAlignment.start,
  //                                         children: [
  //                                           Text(
  //                                             "Awards",
  //                                             style: GoogleFonts.openSans(
  //                                               fontSize: 9,
  //                                               color: Color(0xff8B8B8B),
  //                                               fontWeight: FontWeight.bold,
  //                                             ),
  //                                           ),
  //                                           SizedBox(height: size.height * 0.008),
  //                                           ...awards.map(
  //                                             (award) => Padding(
  //                                               padding: EdgeInsets.only(
  //                                                 bottom: size.height * 0.003,
  //                                               ),
  //                                               child: Row(
  //                                                 children: [
  //                                                   Text(
  //                                                     ' ${award['title']!}',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize: 7,
  //                                                       color: Colors.black,
  //                                                       fontWeight:
  //                                                           FontWeight.normal,
  //                                                     ),
  //                                                   ),
  //                                                   Text(
  //                                                     '| ${award['year']!}',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize: 7,
  //                                                       color: Colors.black,
  //                                                       fontWeight:
  //                                                           FontWeight.normal,
  //                                                     ),
  //                                                   ),
  //                                                 ],
  //                                               ),
  //                                             ),
  //                                           ),
  //                                         ],
  //                                       ),
  //                                     ),

  //                                     // LANGUAGES SECTION
  //                                     SizedBox(height: size.height * 0.03),
  //                                     Container(
  //                                       child: Column(
  //                                         crossAxisAlignment:
  //                                             CrossAxisAlignment.start,
  //                                         children: [
  //                                           Text(
  //                                             "Languages",
  //                                             style: GoogleFonts.openSans(
  //                                               fontSize: 9,
  //                                               color: Color(0xff8B8B8B),
  //                                               fontWeight: FontWeight.bold,
  //                                             ),
  //                                           ),
  //                                           SizedBox(height: size.height * 0.008),
  //                                           ...languages.map(
  //                                             (lang) => Padding(
  //                                               padding: EdgeInsets.only(
  //                                                 bottom: size.height * 0.003,
  //                                               ),
  //                                               child: Row(
  //                                                 children: [
  //                                                   Text(
  //                                                     ' ${lang['language']!}',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize: 7,
  //                                                       color: Colors.black,
  //                                                       fontWeight:
  //                                                           FontWeight.bold,
  //                                                     ),
  //                                                   ),
  //                                                   Text(
  //                                                     ' - ${lang['proficiency']!}',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize: 7,
  //                                                       color: Colors.black,
  //                                                       fontWeight:
  //                                                           FontWeight.normal,
  //                                                     ),
  //                                                   ),
  //                                                 ],
  //                                               ),
  //                                             ),
  //                                           ),
  //                                         ],
  //                                       ),
  //                                     ),

  //                                     // HOBBIES SECTION
  //                                     SizedBox(height: size.height * 0.03),
  //                                     Container(
  //                                       child: Column(
  //                                         crossAxisAlignment:
  //                                             CrossAxisAlignment.start,
  //                                         children: [
  //                                           Text(
  //                                             "HOBBIES",
  //                                             style: GoogleFonts.openSans(
  //                                               fontSize: 9,
  //                                               color: Color(0xff8B8B8B),
  //                                               fontWeight: FontWeight.bold,
  //                                             ),
  //                                           ),
  //                                           SizedBox(height: size.height * 0.008),
  //                                           ...hobbies.map(
  //                                             (hobby) => Padding(
  //                                               padding: EdgeInsets.only(
  //                                                 bottom: size.height * 0.003,
  //                                               ),
  //                                               child: Row(
  //                                                 children: [
  //                                                   Text(
  //                                                     ' $hobby',
  //                                                     style: GoogleFonts.openSans(
  //                                                       fontSize: 7,
  //                                                       color: Colors.black,
  //                                                       fontWeight:
  //                                                           FontWeight.normal,
  //                                                     ),
  //                                                   ),
  //                                                 ],
  //                                               ),
  //                                             ),
  //                                           ),
  //                                         ],
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     );
  //   }

  //   // Helper Methods for Experience Items

  //   // Helper Methods for Project Items
  //   Widget _buildProjectuItem({
  //     required String title,
  //     required String type,
  //     required String description,
  //   }) {
  //     return Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           title,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           type,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           description,
  //           style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
  //         ),
  //       ],
  //     );
  //   }

  //   // Helper Methods for Education Items
  //   Widget _buildEducationuItem({
  //     required String degree,
  //     required String institution,
  //     required String period,
  //   }) {
  //     return Column(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Column(
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               degree,
  //               style: GoogleFonts.openSans(
  //                 fontSize: 7,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             SizedBox(height: 2),
  //             Text(
  //               institution,
  //               style: GoogleFonts.openSans(
  //                 fontSize: 7,
  //                 fontWeight: FontWeight.normal,
  //               ),
  //             ),
  //             SizedBox(height: 2),
  //           ],
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           period,
  //           style: GoogleFonts.openSans(
  //             fontSize: 7,
  //             fontWeight: FontWeight.normal,
  //           ),
  //         ),
  //       ],
  //     );
  //   }

  //   /// CARD 20 PREVIEW - CREATIVE DESIGN TEMPLATE
  //   Widget _buildCard20Preview() {
  //     var size = MediaQuery.of(context).size;
  //     final Color kLeftGreen = Color(0xff0A6B4D);
  //     final double leftColumnWidth = size.width * 0.3;

  //     // یہاں ڈیٹا متغیرات کو میتھڈ کے شروع میں ڈیفائن کریں
  //     final String aboutText = '''
  // Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications that drive innovation.
  // ''';

  //     final List<Map<String, String>> education = [
  //       {
  //         'title': 'Bachelors in Information Technology',
  //         'institution': 'University of Punjab Lahore',
  //         'years': '2019 - 2023',
  //       },
  //       {
  //         'title': 'F.Sc Pre-Engineering',
  //         'institution': 'Islamia College, Lahore',
  //         'years': '2016 - 2019',
  //       },
  //       {
  //         'title': 'Matric',
  //         'institution': 'Islamia High School, Lahore',
  //         'years': '2014 - 2016',
  //       },
  //     ];

  //     final List<Map<String, String>> experiences = [
  //       {
  //         'role': 'Full Stack Developer (Flutter + Backend + Deployments)',
  //         'company': 'SecureHops | www.securehops.com',
  //         'period': 'Sept 2023 - Jan 2025',
  //         'details':
  //             'Developed cross-platform mobile apps using Flutter and Firebase. Integrated backend APIs and implemented CI/CD pipelines.\nDeployed applications on AWS and managed CI/CD pipelines backend APIs',
  //       },
  //       {
  //         'role': 'Team Lead (Flutter + Backend)',
  //         'company': 'SecureHops',
  //         'period': 'Jan 2023 - Jan 2025',
  //         'details':
  //             'Led a team, developed apps, integrated backend systems, mentored juniors.\n ',
  //       },
  //       {
  //         'role': 'Flutter Developer',
  //         'company': 'TYDUP LTD',
  //         'period': 'April 2024 - Sept 2025',
  //         'details':
  //             'Developed mobile apps connecting customers with cleaning services.\nDeveloped cross-platform mobile apps customers using Flutter and Dart',
  //       },
  //       {
  //         'role': 'Flutter Developer _ Salamgram',
  //         'period': 'Mar 2019 _ Jan 2025',
  //         'details':
  //             'As a Flutter Developer, contributing to the success of Salamly: Muslim Daily App,  for Muslims with 50K+ downloads Developed features for daily prayer days, Quran, and Islamic tools to enhance user engagement.\nPlayed a key role in achieving  through optimized performance and user-focused updates.',
  //       },
  //       {
  //         'role': 'Flutter Developer _ Fiverr | Upwork',
  //         'period': 'April 2020 _ Sept 2022',
  //         'details':
  //             'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high-quality Flutter and backend solutions.'
  //             'Completed 5 strong projects with a focus on mobile apps, APIs, and scalable backend systems.\n'
  //             'Maintained a strong reputation through timely delivery, attention to detail, and excellent client communication.\n',
  //       },
  //       {
  //         'role': 'Flutter Developer _ Self',
  //         'period': 'Sept 2024 _ Dec 2024',
  //         'details':
  //             'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.\n'
  //             'Applied leadership skills to manage projects holistically and drive team success.\n'
  //             'Recognized proactively by suggesting innovative ideas beyond assigned tasks.\n'
  //             'Contributed as a reliable asset to teams and projects in Flutter/FlutterFlow development.',
  //       },
  //     ];

  //     final List<Map<String, String>> experiences2 = [
  //       {
  //         'role': 'Flutter Developer _ WeQed',
  //         'period': 'Dec 2024 _ Present',
  //         'details':
  //             'Developed and launched an app with 5K+ downloads and a 12+ content rating.\n'
  //             'Built a performing learning app to sign up and earn by sharing their knowledge and skills.\n'
  //             'Developed features such as user sign-in, rewards system, and teacher/student dashboards.\n'
  //             'Designed solutions to help users solve problems efficiently and gain the right direction.\n',
  //       },
  //       {
  //         'role': 'CTO & Flutter Developer _ Harry Chat',
  //         'period': 'Dec 2024 _ Present',
  //         'details':
  //             'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wordbook, with over 10,000 downloads.\n'
  //             'Helped deliver a spiritually enriching experience with engaging and innovative features.\n'
  //             'Achieved 10K+ downloads through robust performance, user engagement, and continuous updates.',
  //       },
  //       {
  //         'role': 'CTO & FlutterFlow Developer _ Griot Contents',
  //         'period': 'Jan 2024 _ Present',
  //         'details':
  //             'Developed an eBook app for users to buy and sell eBooks online\n.'
  //             'Implemented secure authentication, payment integration, and digital library management.\n'
  //             'Enabled easy upload, search, and purchase of eBooks with a smooth user experience.\n'
  //             'Built complete FlutterFlow-based solution to support growing user and content needs.',
  //       },
  //       {
  //         'role': 'CTO & Flutter Developer _ IQRA Quran App',
  //         'period': 'Jan 2024 _ Present',
  //         'details':
  //             'Led the development of the IQRA Quran App, providing offline access to the Holy Quran.\n'
  //             'Designed the technical strategy and architecture to ensure scalability, security, and smooth user experience.\n'
  //             'Focused on enriching spiritual engagement with interactive features of Surahs and Juz.\n'
  //             'Built and deploy',
  //       },
  //       {
  //         'role': 'CTO & Flutter Developer _ CRO App',
  //         'period': 'Jan 2024 _Present',
  //         'details':
  //             'Developed a Flutter mobile app for students to find jobs.'
  //             'Built Flutter web panels for employers to post jobs and admins to manage features.\n'
  //             'Managed the end-to-end deployment of the platform.',
  //       },
  //       {
  //         'role': 'CTO & Flutter Developer _ On Pio',
  //         'period': 'Jan 2024 _Present',
  //         'details':
  //             'Developed a Flutter mobile app for students to find jobs.'
  //             'Built Flutter web panels for employers to post jobs and admins to manage features.'
  //             'Managed the end-to-end deployment of the platform.',
  //       },
  //     ];

  //     final List<String> coreSkills = [
  //       'Flutter & Dart - Cross-Platform Development, Android',
  //       'Firebase Suite - Auth, Firestore, Storage, Functions',
  //       'Backend Development - Node.js, Laravel, GraphQL',
  //       'State Management - Provider, Riverpod, BLoC, Cubit',
  //       'DevOps & Deployment - CI/CD, Docker, Kubernetes ',
  //       'AI & ML Integration - TensorFlow Lite, Firebase Kit',
  //       'Databases - MySQL, PostgreSQL, MongoDB, SQLite',
  //       'Version Control - Git, GitHub, GitLab, Bitbucket',
  //       'Project Tools - Jira, Trello, ClickUp, Agile/Scrum',
  //     ];

  //     final List<Map<String, String>> projects = [
  //       {
  //         'title': 'Sendsorta',
  //         'tag': 'Mobile Application',
  //         'desc':
  //             'Personalized guidance app with 24/7 support and case resources.',
  //       },
  //       {
  //         'title': 'Griot Connects',
  //         'tag': 'Mobile Application',
  //         'desc':
  //             'Social marketplace for sellers and buyers with secure checkout.',
  //       },
  //       {
  //         'title': 'CircleUp',
  //         'tag': 'Mobile Application',
  //         'desc': 'Platform to create events and connect local businesses.',
  //       },
  //       {
  //         'title': 'InstaCalm Anxiety',
  //         'tag': 'Mobile Application',
  //         'desc': 'Anxiety therapy helper with relaxation sessions and content.',
  //       },
  //       {
  //         'title': 'BargainEx',
  //         'tag': 'Mobile Application',
  //         'desc': 'E-commerce platform for buying and selling categories.',
  //       },
  //       {
  //         'title': 'Salamy',
  //         'tag': 'Mobile Application',
  //         'desc': 'Islamic daily prayer and Quran app.',
  //       },
  //       {
  //         'title': 'Ping',
  //         'tag': 'Mobile Application',
  //         'desc': 'Proximity-based social app connecting nearby contacts.',
  //       },
  //       {
  //         'title': 'Globe',
  //         'tag': 'Website + Backend',
  //         'desc': 'Interactive website with unique user interaction visuals.',
  //       },
  //       {
  //         'title': 'Certainlini',
  //         'tag': 'Website + Backend',
  //         'desc': 'Platform for building compliance and certification workflows.',
  //       },
  //       {
  //         'title': 'Fittechn',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Fittechn provides Arabic and Spanish speakers a fitness-oriented application focusing on daily workouts, calorie tracking, and nutrition. Developed entirely with a focus on Spanish-language users.',
  //       },
  //       {
  //         'title': 'AirMoneRestaurant',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'AirMoneRestaurant app is a specialized application catering to a specific restaurants ordering and delivery system, along with an authentic point-based membership reward system.',
  //       },
  //       {
  //         'title': 'IQRA Quran App',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'IQRA is a Quran app offering features like Quranic content, prayer times, daily Duas, and an offline reading mode. Designed for Muslims seeking Quranic guidance and Islamic practices.',
  //       },
  //       {
  //         'title': 'Reverse Disease',
  //         'tag': 'FlutterFlow Application',
  //         'desc':
  //             'Reverse Disease is a health tracking app that monitors fatigue, sugar, weight, and nutrition, providing a comprehensive tool for users aiming to improve their health and lifestyle.',
  //       },
  //       {
  //         'title': 'Amici',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Amici App is designed to streamline the process of booking a chef for entire events and gatherings.',
  //       },
  //       {
  //         'title': 'United Proposal',
  //         'tag': 'FlutterFlow Application',
  //         'desc':
  //             'United Proposal is a matrimonial matching platform facilitating the search for suitable life partners through detailed algorithms and AI-based compatibility results. The app includes an integrated chat system, premium subscription model, and an admin dashboard for content control.',
  //       },
  //       {
  //         'title': 'PricePro',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Application for managing menus of different branches of restaurants. Copy and sync features for branches and add different taxes.',
  //       },
  //       {
  //         'title': 'MyCash',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'MyCash App is a home-run application designed to provide easy and transparent record-keeping for small business owners and individuals.',
  //       },
  //       {
  //         'title': 'Flavourz Restaurant',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Flavourz is a dedicated food application tailored for a specific restaurant, implementing ordering and specialized platform for customers to place orders.',
  //       },
  //     ];

  //     final List<Map<String, String>> projects2 = [
  //       {
  //         'title': 'OnFekwa',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'OnFekwa is a social media app designed to help users discover the best lifestyle trends. It focuses on building fun, supportive communities based on hobbies and interests. The app includes story uploading, follower/following, messaging, and sharing features, bringing local discovery to life.',
  //       },
  //       {
  //         'title': 'Hikary',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Hikary is a news and information app helping users stay informed with current, verified information. It features an AI-based recommendation system, content filtering, and user engagement through interactive discussions.',
  //       },
  //       {
  //         'title': 'YobleMane',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'YobleMane is an online dining app that connects customers with diners for customized meal selection and food discovery. Exceptionally functional, it provides easy ordering, menus, and food availability through the app.',
  //       },
  //       {
  //         'title': 'Muttaqi Quran App',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Muttaqi Quran App is a digital Quran application serving a larger and growing Muslim community. The app provides Quran reading, tafseer, and prayer notifications with Arabic audio playback for improved accessibility.',
  //       },
  //       {
  //         'title': 'Bissi Player',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Bissi Player is an AI-driven streaming app that allows users to watch movies and music videos through Flutter-based smooth integration. It features smart search, trending recommendations, and card-based interface for easy access.',
  //       },
  //       {
  //         'title': 'Kamacee',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Kamacee is a local African online marketplace app, inspired by platforms like Amazon and Jumia. It provides multi-vendor shopping, delivery status tracking, and rating systems for both sellers and buyers, ensuring safe and reliable transactions.',
  //       },
  //       {
  //         'title': 'WirdBook',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'The WirdBook is a spiritual guide for all-day litanies rooted in Prophetic traditions. Designed by Sufi tech engineers, it serves as an all-in-one platform for learning, practicing, and managing daily Wirds, ensuring users remain consistent with their prayers and remembrance.',
  //       },
  //       {
  //         'title': 'WeTeachs',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'Learn and earn by sharing your knowledge_any skill you learned could help others! The WeTeachs app allows users to teach, learn, and earn in one platform, providing practical guidance for tutors to grow their digital reach.',
  //       },
  //       {
  //         'title': 'Nubes App',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'A seamless platform to purchase clothes, online accessories, and personal items designed for both small-scale eCommerce and global marketplaces.',
  //       },
  //       {
  //         'title': 'OnPilo',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'OnPilo is a digital learning platform designed to keep user data and activities secure through AI-based tracking and gamified learning systems. It includes a course management dashboard, building a sustainable student-centered model.',
  //       },
  //       {
  //         'title': 'Umazing',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Umazing is a multi-functional eCommerce app built to provide users with a platform to buy and sell all categories of goods, products, and services online. The app includes AI recommendation systems, chat features, and advanced search options.',
  //       },
  //       {
  //         'title': 'Visual Fraction Calculator',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Visual Fraction Calculator is a mobile app designed to make fraction calculation interactive and easy. It includes drag-and-drop visual representation of fractions and converts between forms, serving as a digital educational tool for students.',
  //       },
  //     ];

  //     final List<String> references = [
  //       'Melissa Leeds — melissagoldcoast.com | 732-219-0199',
  //       'George Kenny — gkenny@att.com | 888-977-0923',
  //     ];

  //     // اب return statement شروع کریں
  //     return Container(
  //       width: size.width,
  //       height: size.height,
  //       color: Colors.white,
  //       child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           // LEFT COLUMN - GREEN BACKGROUND
  //           Container(
  //             width: leftColumnWidth,
  //             color: kLeftGreen,
  //             padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 // Profile Avatar & Name
  //                 Center(
  //                   child: Column(
  //                     children: [
  //                       CircleAvatar(
  //                         radius: 40,
  //                         backgroundColor: Colors.white,
  //                         child: Text(
  //                           'AS',
  //                           style: TextStyle(
  //                             color: kLeftGreen,
  //                             fontSize: 28,
  //                             fontWeight: FontWeight.bold,
  //                           ),
  //                         ),
  //                       ),
  //                       SizedBox(height: 16),
  //                       Text(
  //                         'ARHAM SARWAR',
  //                         style: TextStyle(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.bold,
  //                           fontSize: 20,
  //                           letterSpacing: 1.2,
  //                         ),
  //                       ),
  //                       SizedBox(height: 8),
  //                       Text(
  //                         'Senior Flutter Developer',
  //                         style: TextStyle(
  //                           color: Colors.white.withOpacity(0.9),
  //                           fontSize: 14,
  //                           fontStyle: FontStyle.italic,
  //                         ),
  //                         textAlign: TextAlign.center,
  //                       ),
  //                     ],
  //                   ),
  //                 ),

  //                 SizedBox(height: 24),
  //                 Divider(color: Colors.white.withOpacity(0.3), thickness: 1),

  //                 // Contact Details
  //                 Text(
  //                   'CONTACT',
  //                   style: TextStyle(
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.bold,
  //                     fontSize: 16,
  //                     letterSpacing: 1.5,
  //                   ),
  //                 ),
  //                 SizedBox(height: 12),

  //                 _buildContactfItem(Icons.phone, '+92 308 4695012'),
  //                 _buildContactfItem(Icons.email, 'arhamsarwar786@gmail.com'),
  //                 _buildContactfItem(Icons.location_on, 'Lahore, Pakistan'),
  //                 _buildContactfItem(Icons.link, 'linkedin.com/in/arham-sarwar'),

  //                 SizedBox(height: 24),
  //                 Divider(color: Colors.white.withOpacity(0.3), thickness: 1),

  //                 // Core Skills
  //                 Text(
  //                   'CORE SKILLS',
  //                   style: TextStyle(
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.bold,
  //                     fontSize: 16,
  //                     letterSpacing: 1.5,
  //                   ),
  //                 ),
  //                 SizedBox(height: 12),

  //                 ...coreSkills.take(6).map((skill) {
  //                   return Padding(
  //                     padding: EdgeInsets.only(bottom: 8),
  //                     child: Row(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         Icon(Icons.circle, size: 6, color: Colors.white),
  //                         SizedBox(width: 8),
  //                         Expanded(
  //                           child: Text(
  //                             skill,
  //                             style: TextStyle(
  //                               color: Colors.white.withOpacity(0.9),
  //                               fontSize: 12,
  //                             ),
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   );
  //                 }).toList(),

  //                 Spacer(),

  //                 // Footer
  //                 Container(
  //                   padding: EdgeInsets.all(12),
  //                   decoration: BoxDecoration(
  //                     color: Colors.white.withOpacity(0.1),
  //                     borderRadius: BorderRadius.circular(8),
  //                   ),
  //                   child: Text(
  //                     'Available for freelance & full-time opportunities',
  //                     style: TextStyle(
  //                       color: Colors.white,
  //                       fontSize: 11,
  //                       fontStyle: FontStyle.italic,
  //                     ),
  //                     textAlign: TextAlign.center,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),

  //           // RIGHT COLUMN - MAIN CONTENT
  //           Expanded(
  //             child: SingleChildScrollView(
  //               padding: EdgeInsets.all(24),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   // Profile Summary
  //                   _buildSectionfTitle('PROFILE SUMMARY'),
  //                   SizedBox(height: 12),
  //                   Container(
  //                     padding: EdgeInsets.all(16),
  //                     decoration: BoxDecoration(
  //                       color: kLeftGreen.withOpacity(0.05),
  //                       borderRadius: BorderRadius.circular(8),
  //                     ),
  //                     child: Text(
  //                       aboutText,
  //                       style: TextStyle(
  //                         fontSize: 13,
  //                         height: 1.6, // lineHeight کی جگہ height استعمال کریں
  //                         color: Colors.grey[800],
  //                       ),
  //                     ),
  //                   ),

  //                   SizedBox(height: 24),

  //                   // Employment History
  //                   _buildSectionfTitle('EMPLOYMENT HISTORY'),
  //                   SizedBox(height: 16),

  //                   ...experiences.map((exp) {
  //                     return _buildExperiencefCard(
  //                       role: exp['role'] ?? '',
  //                       company: exp['company'] ?? '',
  //                       period: exp['period'] ?? '',
  //                       details: exp['details'] ?? '',
  //                     );
  //                   }).toList(),

  //                   SizedBox(height: 24),

  //                   // Experience Part 2
  //                   ...experiences2.map((exp) {
  //                     return _buildExperiencefCard(
  //                       role: exp['role'] ?? '',
  //                       company: exp['company'] ?? '',
  //                       period: exp['period'] ?? '',
  //                       details: exp['details'] ?? '',
  //                     );
  //                   }).toList(),

  //                   SizedBox(height: 24),

  //                   // Education
  //                   _buildSectionfTitle('EDUCATION'),
  //                   SizedBox(height: 16),

  //                   ...education.map((edu) {
  //                     return _buildEducationfCard(
  //                       degree: edu['title'] ?? '',
  //                       institution: edu['institution'] ?? '',
  //                       years: edu['years'] ?? '',
  //                     );
  //                   }).toList(),

  //                   SizedBox(height: 24),

  //                   // Projects
  //                   _buildSectionfTitle('PROJECTS'),
  //                   SizedBox(height: 16),

  //                   Wrap(
  //                     spacing: 16,
  //                     runSpacing: 16,
  //                     children: [
  //                       ...projects.take(6).map((project) {
  //                         return _buildProjectfCard(
  //                           title: project['title'] ?? '',
  //                           tag: project['tag'] ?? '',
  //                           description: project['desc'] ?? '',
  //                         );
  //                       }).toList(),
  //                     ],
  //                   ),

  //                   SizedBox(height: 24),

  //                   // More Projects
  //                   _buildSectionfTitle('ADDITIONAL PROJECTS'),
  //                   SizedBox(height: 16),

  //                   Wrap(
  //                     spacing: 16,
  //                     runSpacing: 16,
  //                     children: [
  //                       ...projects2.take(6).map((project) {
  //                         return _buildProjectfCard(
  //                           title: project['title'] ?? '',
  //                           tag: project['tag'] ?? '',
  //                           description: project['desc'] ?? '',
  //                         );
  //                       }).toList(),
  //                     ],
  //                   ),

  //                   SizedBox(height: 24),

  //                   // References
  //                   _buildSectionfTitle('REFERENCES'),
  //                   SizedBox(height: 16),

  //                   Container(
  //                     padding: EdgeInsets.all(16),
  //                     decoration: BoxDecoration(
  //                       color: kLeftGreen.withOpacity(0.05),
  //                       borderRadius: BorderRadius.circular(8),
  //                     ),
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         ...references.map((ref) {
  //                           return Padding(
  //                             padding: EdgeInsets.only(bottom: 8),
  //                             child: Text(
  //                               '• $ref',
  //                               style: TextStyle(
  //                                 fontSize: 12,
  //                                 color: Colors.grey[700],
  //                               ),
  //                             ),
  //                           );
  //                         }).toList(),
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  //   // Helper Widgets for Card 17
  //   Widget _buildContactfItem(IconData icon, String text) {
  //     return Padding(
  //       padding: EdgeInsets.only(bottom: 12),
  //       child: Row(
  //         children: [
  //           Icon(icon, size: 16, color: Colors.white.withOpacity(0.8)),
  //           SizedBox(width: 12),
  //           Expanded(
  //             child: Text(
  //               text,
  //               style: TextStyle(
  //                 color: Colors.white.withOpacity(0.9),
  //                 fontSize: 12,
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  //   Widget _buildSectionfTitle(String title) {
  //     return Container(
  //       margin: EdgeInsets.only(bottom: 8),
  //       child: Text(
  //         title,
  //         style: TextStyle(
  //           fontSize: 18,
  //           fontWeight: FontWeight.bold,
  //           color: Color(0xff0A6B4D),
  //           letterSpacing: 1.2,
  //         ),
  //       ),
  //     );
  //   }

  //   Widget _buildExperiencefCard({
  //     required String role,
  //     required String company,
  //     required String period,
  //     required String details,
  //   }) {
  //     return Container(
  //       margin: EdgeInsets.only(bottom: 16),
  //       padding: EdgeInsets.all(16),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(8),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.withOpacity(0.1),
  //             blurRadius: 10,
  //             offset: Offset(0, 2),
  //           ),
  //         ],
  //         border: Border.all(color: Colors.grey.withOpacity(0.2)),
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Expanded(
  //                 child: Text(
  //                   role,
  //                   style: TextStyle(
  //                     fontSize: 16,
  //                     fontWeight: FontWeight.bold,
  //                     color: Colors.grey[800],
  //                   ),
  //                 ),
  //               ),
  //               Container(
  //                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //                 decoration: BoxDecoration(
  //                   color: Color(0xff0A6B4D).withOpacity(0.1),
  //                   borderRadius: BorderRadius.circular(4),
  //                 ),
  //                 child: Text(
  //                   period,
  //                   style: TextStyle(
  //                     fontSize: 11,
  //                     fontWeight: FontWeight.w600,
  //                     color: Color(0xff0A6B4D),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),

  //           SizedBox(height: 6),

  //           Text(
  //             company,
  //             style: TextStyle(
  //               fontSize: 13,
  //               color: Colors.grey[600],
  //               fontStyle: FontStyle.italic,
  //             ),
  //           ),

  //           SizedBox(height: 12),

  //           ...details.split('\n').where((line) => line.trim().isNotEmpty).map((
  //             line,
  //           ) {
  //             return Padding(
  //               padding: EdgeInsets.only(bottom: 6),
  //               child: Row(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Icon(Icons.arrow_right, size: 16, color: Color(0xff0A6B4D)),
  //                   SizedBox(width: 8),
  //                   Expanded(
  //                     child: Text(
  //                       line.trim(),
  //                       style: TextStyle(
  //                         fontSize: 12,
  //                         color: Colors.grey[700],
  //                         height: 1.5, // lineHeight کی جگہ height استعمال کریں
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             );
  //           }).toList(),
  //         ],
  //       ),
  //     );
  //   }

  //   Widget _buildEducationfCard({
  //     required String degree,
  //     required String institution,
  //     required String years,
  //   }) {
  //     return Container(
  //       margin: EdgeInsets.only(bottom: 12),
  //       padding: EdgeInsets.all(16),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(8),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.withOpacity(0.05),
  //             blurRadius: 5,
  //             offset: Offset(0, 2),
  //           ),
  //         ],
  //         border: Border.all(color: Colors.grey.withOpacity(0.1)),
  //       ),
  //       child: Row(
  //         children: [
  //           Container(
  //             width: 4,
  //             height: 60,
  //             decoration: BoxDecoration(
  //               color: Color(0xff0A6B4D),
  //               borderRadius: BorderRadius.circular(2),
  //             ),
  //           ),
  //           SizedBox(width: 16),
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   degree,
  //                   style: TextStyle(
  //                     fontSize: 15,
  //                     fontWeight: FontWeight.bold,
  //                     color: Colors.grey[800],
  //                   ),
  //                 ),
  //                 SizedBox(height: 4),
  //                 Text(
  //                   institution,
  //                   style: TextStyle(fontSize: 13, color: Colors.grey[600]),
  //                 ),
  //               ],
  //             ),
  //           ),
  //           Text(
  //             years,
  //             style: TextStyle(
  //               fontSize: 12,
  //               color: Colors.grey[500],
  //               fontWeight: FontWeight.w600,
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  //   Widget _buildProjectfCard({
  //     required String title,
  //     required String tag,
  //     required String description,
  //   }) {
  //     return Container(
  //       width: 250,
  //       padding: EdgeInsets.all(16),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(8),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.withOpacity(0.1),
  //             blurRadius: 8,
  //             offset: Offset(0, 3),
  //           ),
  //         ],
  //         border: Border.all(color: Colors.grey.withOpacity(0.2)),
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Expanded(
  //                 child: Text(
  //                   title,
  //                   style: TextStyle(
  //                     fontSize: 14,
  //                     fontWeight: FontWeight.bold,
  //                     color: Colors.grey[800],
  //                   ),
  //                 ),
  //               ),
  //               Container(
  //                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
  //                 decoration: BoxDecoration(
  //                   color: Color(0xff0A6B4D).withOpacity(0.1),
  //                   borderRadius: BorderRadius.circular(12),
  //                 ),
  //                 child: Text(
  //                   tag,
  //                   style: TextStyle(
  //                     fontSize: 10,
  //                     fontWeight: FontWeight.w600,
  //                     color: Color(0xff0A6B4D),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),

  //           SizedBox(height: 8),

  //           Text(
  //             description,
  //             style: TextStyle(
  //               fontSize: 11,
  //               color: Colors.grey[700],
  //               height: 1.4, // lineHeight کی جگہ height استعمال کریں
  //             ),
  //             maxLines: 3,
  //             overflow: TextOverflow.ellipsis,
  //           ),
  //         ],
  //       ),
  //     );
  //   }

  //   // CARD 19 PREVIEW - CREATIVE DESIGN TEMPLATE
  //   Widget _buildCard19Preview() {
  //     var size = MediaQuery.of(context).size;

  //     // Colors
  //     final Color kLeftColor = Color(0xffB5A2A4); // Light purple color
  //     final Color kHeaderColor = Color(0xffD9CFCE); // Light gray color
  //     final double leftPanelWidth = 240.0;

  //     // Helper function to create bullet points
  //     List<Widget> _buildBulletPoints(String details) {
  //       List<String> sentences = details.split('.');
  //       return sentences.where((sentence) => sentence.trim().isNotEmpty).map((
  //         sentence,
  //       ) {
  //         return Padding(
  //           padding: EdgeInsets.only(bottom: 4),
  //           child: Row(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Padding(
  //                 padding: EdgeInsets.only(top: 6, right: 8),
  //                 child: Container(
  //                   width: 4,
  //                   height: 4,
  //                   decoration: BoxDecoration(
  //                     color: Colors.black,
  //                     shape: BoxShape.circle,
  //                   ),
  //                 ),
  //               ),
  //               Expanded(
  //                 child: Text(
  //                   '${sentence.trim()}.',
  //                   style: TextStyle(fontSize: 10),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       }).toList();
  //     }

  //     // Create local data variables within the method
  //     final String aboutText = '''
  // Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications that drive innovation.
  // ''';

  //     final List<Map<String, String>> experiences = [
  //       {
  //         'role':
  //             'Full Stack Developer (Flutter + Backend + Deployments) [Promoted]',
  //         'company': 'SecureHops | www.securehops.com',
  //         'period': 'Sept 2023 - Jan 2025',
  //         'details':
  //             'Developed cross-platform mobile apps using Flutter and Firebase. Integrated and developed backend APIs (Node.js, Laravel, GraphQL). Implemented CI/CD pipelines and cloud deployments (AWS/GCP).',
  //       },
  //       {
  //         'role': 'Team Lead (Flutter + Backend)',
  //         'company': 'SecureHops',
  //         'period': 'Jan 2023 - Jan 2025',
  //         'details':
  //             'Led team, developed cross-platform apps, integrated backend systems, implemented CI/CD and cloud deployments, mentored junior devs.',
  //       },
  //       {
  //         'role': 'Senior Flutter & Backend Developer',
  //         'company': 'SecureHops',
  //         'period': 'July 2022 - Jan 2025',
  //         'details':
  //             'Built and maintained scalable mobile apps, integrated backend services, and improved app delivery pipelines.',
  //       },
  //       {
  //         'role': 'Flutter Developer _ Salamgram',
  //         'period': 'Mar 2019 _ Jan 2025',
  //         'details':
  //             'As a Flutter Developer, contributing to the success of Salamly: Muslim Daily App, a comprehensive app for Muslims with 50K+ downloads Developed features for daily prayer days, Quran, and Islamic tools to enhance user engagement.\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates.',
  //       },
  //     ];

  //     final List<Map<String, String>> experiences2 = [
  //       {
  //         'role': 'CTO & Flutter Developer _ Harry Chat',
  //         'period': 'Dec 2024 _ Present',
  //         'details':
  //             'Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wordbook, with over 10,000 downloads. Designed and developed core features using Flutter and APIs, improving 70% workflows and boosting user retention. Helped deliver a spiritually enriching experience with engaging and innovative features. Achieved 10K+ downloads through robust performance, user engagement, and continuous updates.',
  //       },
  //       {
  //         'role': 'CTO & FlutterFlow Developer _ Griot Contents',
  //         'period': 'Jan 2024 _ Present',
  //         'details':
  //             'Developed an eBook app for users to buy and sell eBooks online. Implemented secure authentication, payment integration, and digital library management. Enabled easy upload, search, and purchase of eBooks with a smooth user experience. Built complete FlutterFlow-based solution to support growing user and content needs.',
  //       },
  //       {
  //         'role': 'CTO & Flutter Developer _ IQRA Quran App',
  //         'period': 'Jan 2024 _ Present',
  //         'details':
  //             'Led the development of the IQRA Quran App, providing offline access to the Holy Quran. Designed the technical strategy and architecture to ensure scalability, security, and smooth user experience. Focused on enriching spiritual engagement with interactive features of Surahs and Juz. Built and deploy',
  //       },
  //       {
  //         'role': 'CTO & Flutter Developer _ CRO App',
  //         'period': 'Jan 2024 _Present',
  //         'details':
  //             'Developed a Flutter mobile app for students to find jobs. Built Flutter web panels for employers to post jobs and admins to manage features. Managed the end-to-end deployment of the platform.',
  //       },
  //       {
  //         'role': 'Flutter Developer _ Fiverr | Upwork',
  //         'period': 'April 2020 _ Sept 2022',
  //         'details':
  //             'Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high-quality Flutter and backend solutions. Completed 5 strong projects with a focus on mobile apps, APIs, and scalable backend systems. Maintained a strong reputation through timely delivery, attention to detail, and excellent client communication. Helped clients achieve their goals with tailored, innovative solutions.',
  //       },
  //       {
  //         'role': 'Flutter Developer _ Self',
  //         'period': 'Sept 2024 _ Dec 2024',
  //         'details':
  //             'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently. Applied leadership skills to manage projects holistically and drive team success. Recognized proactively by suggesting innovative ideas beyond assigned tasks. Contributed as a reliable asset to teams and projects in Flutter/FlutterFlow development.',
  //       },
  //       {
  //         'role': 'Flutter Developer _ WeQed',
  //         'period': 'Dec 2024 _ Present',
  //         'details':
  //             'Developed and launched an app with 5K+ downloads and a 12+ content rating. Built a performing learning app to sign up and earn by sharing their knowledge and skills. Developed features such as user sign-in, rewards system, and teacher/student dashboards. Designed solutions to help users solve problems efficiently and gain the right direction.',
  //       },
  //     ];

  //     final List<Map<String, String>> education = [
  //       {
  //         'title': 'Bachelors in Information Technology',
  //         'institution': 'University of Punjab Lahore',
  //         'years': '2019 - 2023',
  //       },
  //       {
  //         'title': 'F.Sc Pre-Engineering',
  //         'institution': 'Islamia College, Lahore',
  //         'years': '2016 - 2019',
  //       },
  //       {
  //         'title': 'Matric',
  //         'institution': 'Islamia High School, Lahore',
  //         'years': '2014 - 2016',
  //       },
  //     ];

  //     final List<String> coreSkills = [
  //       'Flutter & Dart - Cross-Platform Development',
  //       'Firebase Suite - Auth, Firestore, Storage',
  //       'Backend Development - Node.js, Laravel, GraphQL',
  //       'State Management - Provider, Riverpod, BLoC, GetX',
  //     ];

  //     final List<Map<String, String>> projects = [
  //       {
  //         'title': 'Sendsorta',
  //         'tag': 'Mobile Application',
  //         'desc':
  //             'Personalized guidance app with 24/7 support and case resources.',
  //       },
  //       {
  //         'title': 'Griot Connects',
  //         'tag': 'Mobile Application',
  //         'desc':
  //             'Social marketplace for sellers and buyers with secure checkout.',
  //       },
  //       {
  //         'title': 'CircleUp',
  //         'tag': 'Mobile Application',
  //         'desc': 'Platform to create events and connect local businesses.',
  //       },
  //       {
  //         'title': 'InstaCalm Anxiety',
  //         'tag': 'Mobile Application',
  //         'desc': 'Anxiety therapy helper with relaxation sessions and content.',
  //       },
  //       {
  //         'title': 'BargainEx',
  //         'tag': 'Mobile Application',
  //         'desc': 'E-commerce platform for buying and selling categories.',
  //       },
  //       {
  //         'title': 'Salamy',
  //         'tag': 'Mobile Application',
  //         'desc': 'Islamic daily prayer and Quran app.',
  //       },
  //       {
  //         'title': 'Ping',
  //         'tag': 'Mobile Application',
  //         'desc': 'Proximity-based social app connecting nearby contacts.',
  //       },
  //       {
  //         'title': 'Globe',
  //         'tag': 'Website + Backend',
  //         'desc': 'Interactive website with unique user interaction visuals.',
  //       },
  //       {
  //         'title': 'Certainlini',
  //         'tag': 'Website + Backend',
  //         'desc': 'Platform for building compliance and certification workflows.',
  //       },
  //       {
  //         'title': 'Fittechn',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Fittechn provides Arabic and Spanish speakers a fitness-oriented application focusing on daily workouts, calorie tracking, and nutrition. Developed entirely with a focus on Spanish-language users.',
  //       },
  //       {
  //         'title': 'AirMoneRestaurant',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'AirMoneRestaurant app is a specialized application catering to a specific restaurants ordering and delivery system, along with an authentic point-based membership reward system.',
  //       },
  //       {
  //         'title': 'IQRA Quran App',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'IQRA is a Quran app offering features like Quranic content, prayer times, daily Duas, and an offline reading mode. Designed for Muslims seeking Quranic guidance and Islamic practices.',
  //       },
  //       {
  //         'title': 'Reverse Disease',
  //         'tag': 'FlutterFlow Application',
  //         'desc':
  //             'Reverse Disease is a health tracking app that monitors fatigue, sugar, weight, and nutrition, providing a comprehensive tool for users aiming to improve their health and lifestyle.',
  //       },
  //     ];

  //     final List<Map<String, String>> projects2 = [
  //       {
  //         'title': 'Amici',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Amici App is designed to streamline the process of booking a chef for entire events and gatherings.',
  //       },
  //       {
  //         'title': 'United Proposal',
  //         'tag': 'FlutterFlow Application',
  //         'desc':
  //             'United Proposal is a matrimonial matching platform facilitating the search for suitable life partners through detailed algorithms and AI-based compatibility results.',
  //       },
  //       {
  //         'title': 'MyCash',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'MyCash App is a home-run application designed to provide easy and transparent record-keeping for small business owners and individuals.',
  //       },
  //       {
  //         'title': 'Flavourz Restaurant',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Flavourz is a dedicated food application tailored for a specific restaurant, implementing ordering and specialized platform for customers to place orders.',
  //       },
  //       {
  //         'title': 'Tritt',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Tritt is a FlutterApp now resembling TrueCaller, with features such as SMS blocking, number searching',
  //       },
  //       {
  //         'title': 'LockSmith Guru',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Locksmith Guru is a specialized app designed for resolving various types of lockouts and guiding customers to the nearest locksmith.',
  //       },
  //       {
  //         'title': 'EkCabFare',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'EkCabFare displays and compares fares between Uber, Careem, and Ola cabs, allowing users to select the best option based on mileage,',
  //       },
  //       {
  //         'title': 'Muttaqi Quran App',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Muttaqi Quran App is a digital Quran application serving a larger and growing Muslim community.',
  //       },
  //       {
  //         'title': 'Bissi Player',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Bissi Player is an AI-driven streaming app that allows users to watch movies and music videos through Flutter-based smooth integration.',
  //       },
  //       {
  //         'title': 'Kamacee',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'Kamacee is a local African online marketplace app, inspired by platforms like Amazon and Jumia. It provides multi-vendor shopping, delivery status tracking.',
  //       },
  //       {
  //         'title': 'WirdBook',
  //         'tag': 'Complete Flutter App',
  //         'desc':
  //             'The WirdBook is a spiritual guide for all-day litanies rooted in Prophetic traditions. Designed by Sufi tech engineers, it serves as an all-in-one platform for learning.',
  //       },
  //       {
  //         'title': 'WeTeachs',
  //         'tag': 'Complete Flutter Application',
  //         'desc':
  //             'Learn and earn by sharing your knowledge_any skill you learned could help others! The WeTeachs app allows users to teach, learn, and earn in one platform.',
  //       },
  //     ];

  //     final List<String> references = [
  //       'Melissa Leeds _ melissagoldcoast.com | 732-219-0199',
  //       'George Kenny _ gkenny@att.com | 888-977-0923',
  //     ];

  //     // Helper widgets
  //     Widget _leftPanelUI() {
  //       return Container(
  //         width: leftPanelWidth,
  //         color: kLeftColor,
  //         padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             SizedBox(height: 25),

  //             // Profile Image Placeholder
  //             Container(
  //               width: 150,
  //               height: 170,
  //               decoration: BoxDecoration(
  //                 shape: BoxShape.circle,
  //                 color: Colors.white,
  //                 border: Border.all(color: Colors.white, width: 4),
  //               ),
  //               child: Center(
  //                 child: Text(
  //                   'AS',
  //                   style: TextStyle(
  //                     fontSize: 32,
  //                     color: kLeftColor,
  //                     fontWeight: FontWeight.bold,
  //                   ),
  //                 ),
  //               ),
  //             ),

  //             SizedBox(height: 30),

  //             // Profile Section
  //             Text(
  //               'PROFILE',
  //               style: TextStyle(
  //                 fontSize: 14,
  //                 color: Colors.white,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),

  //             SizedBox(height: 15),
  //             Text(
  //               'Senior Flutter Developer in mobile app development',
  //               style: TextStyle(fontSize: 11, color: Colors.white),
  //             ),
  //             SizedBox(height: 9),
  //             Text(
  //               'Skilled in Flutter, Firebase, with expertise in backend systems solutions.',
  //               style: TextStyle(fontSize: 11, color: Colors.white),
  //             ),

  //             SizedBox(height: 42),
  //             Text(
  //               'CONTACT ME',
  //               style: TextStyle(
  //                 fontSize: 14,
  //                 color: Colors.white,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),

  //             SizedBox(height: 9),
  //             Text(
  //               'PHONE: +92 308 4695012',
  //               style: TextStyle(fontSize: 9, color: Colors.white),
  //             ),

  //             SizedBox(height: 9),
  //             Row(
  //               children: [
  //                 Text(
  //                   'LINKEDIN: ',
  //                   style: TextStyle(color: Colors.white, fontSize: 9),
  //                 ),
  //                 Expanded(
  //                   child: Text(
  //                     'arham-sarwar-a1b56b176',
  //                     style: TextStyle(color: Colors.white, fontSize: 9),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //             SizedBox(height: 9),

  //             Text(
  //               'EMAIL: arham.sarwar786@gmail.com',
  //               style: TextStyle(fontSize: 9, color: Colors.white),
  //             ),

  //             Spacer(),

  //             // Core Skills
  //             Text(
  //               'CORE SKILLS',
  //               style: TextStyle(
  //                 fontSize: 14,
  //                 color: Colors.white,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             SizedBox(height: 12),

  //             ...coreSkills.map((skill) {
  //               return Padding(
  //                 padding: EdgeInsets.only(bottom: 6),
  //                 child: Text(
  //                   '• $skill',
  //                   style: TextStyle(fontSize: 10, color: Colors.white),
  //                 ),
  //               );
  //             }).toList(),

  //             SizedBox(height: 20),

  //             Text(
  //               'Available for freelance & full-time roles',
  //               style: TextStyle(
  //                 fontSize: 11,
  //                 color: Colors.white,
  //                 fontStyle: FontStyle.italic,
  //               ),
  //               textAlign: TextAlign.center,
  //             ),
  //           ],
  //         ),
  //       );
  //     }

  //     Widget _rightContentUI() {
  //       return Expanded(
  //         child: SingleChildScrollView(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               // Header Section
  //               Container(
  //                 height: 200,
  //                 width: double.infinity,
  //                 color: kHeaderColor,
  //                 padding: EdgeInsets.all(20),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     SizedBox(height: 50),
  //                     Text(
  //                       'ARHAM ',
  //                       style: TextStyle(
  //                         fontSize: 37,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),
  //                     Text(
  //                       'SARWAR',
  //                       style: TextStyle(
  //                         fontSize: 37,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),
  //                     SizedBox(height: 5),
  //                     Text(
  //                       'Senior Flutter Developer',
  //                       style: TextStyle(
  //                         fontSize: 12,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),

  //               SizedBox(height: 14),

  //               Padding(
  //                 padding: EdgeInsets.only(left: 20),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     SizedBox(height: 20),

  //                     // Education Section
  //                     Text(
  //                       'EDUCATION',
  //                       style: TextStyle(
  //                         fontSize: 17,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),

  //                     SizedBox(height: 10),
  //                     ...education.map((ed) {
  //                       return Padding(
  //                         padding: EdgeInsets.only(top: 12),
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Text(
  //                               ed['title'] ?? '',
  //                               style: TextStyle(
  //                                 fontWeight: FontWeight.bold,
  //                                 fontSize: 13,
  //                               ),
  //                             ),
  //                             SizedBox(height: 3),
  //                             Text(
  //                               ed['institution'] ?? '',
  //                               style: TextStyle(
  //                                 fontSize: 10,
  //                                 fontWeight: FontWeight.bold,
  //                               ),
  //                             ),
  //                             SizedBox(height: 3),
  //                             Text(
  //                               ed['years'] ?? '',
  //                               style: TextStyle(fontSize: 10),
  //                             ),
  //                           ],
  //                         ),
  //                       );
  //                     }).toList(),

  //                     SizedBox(height: 20),

  //                     // Experience Section
  //                     Text(
  //                       'Experience',
  //                       style: TextStyle(
  //                         fontSize: 17,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),

  //                     ...experiences.map((e) {
  //                       return Padding(
  //                         padding: EdgeInsets.only(top: 12),
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Text(
  //                               e['role'] ?? '',
  //                               style: TextStyle(
  //                                 fontWeight: FontWeight.bold,
  //                                 fontSize: 11,
  //                               ),
  //                             ),
  //                             SizedBox(height: 2),
  //                             Text(
  //                               e['period'] ?? '',
  //                               style: TextStyle(fontSize: 10),
  //                             ),
  //                             SizedBox(height: 4),
  //                             ..._buildBulletPoints(e['details'] ?? ''),
  //                           ],
  //                         ),
  //                       );
  //                     }).toList(),

  //                     SizedBox(height: 20),

  //                     // Additional Experience (experiences2)
  //                     Text(
  //                       'Additional Experience',
  //                       style: TextStyle(
  //                         fontSize: 17,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),

  //                     ...experiences2.map((e) {
  //                       return Padding(
  //                         padding: EdgeInsets.only(top: 12),
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Text(
  //                               e['role'] ?? '',
  //                               style: TextStyle(
  //                                 fontWeight: FontWeight.bold,
  //                                 fontSize: 11,
  //                               ),
  //                             ),
  //                             SizedBox(height: 2),
  //                             Text(
  //                               e['period'] ?? '',
  //                               style: TextStyle(fontSize: 10),
  //                             ),
  //                             SizedBox(height: 4),
  //                             ..._buildBulletPoints(e['details'] ?? ''),
  //                           ],
  //                         ),
  //                       );
  //                     }).toList(),

  //                     SizedBox(height: 20),

  //                     // Projects Section
  //                     Text(
  //                       'Projects',
  //                       style: TextStyle(
  //                         fontSize: 17,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),

  //                     SizedBox(height: 10),

  //                     // First 6 projects
  //                     Wrap(
  //                       spacing: 12,
  //                       runSpacing: 12,
  //                       children: [
  //                         ...projects.take(6).map((project) {
  //                           return Container(
  //                             width: 180,
  //                             padding: EdgeInsets.all(12),
  //                             decoration: BoxDecoration(
  //                               color: Colors.white,
  //                               borderRadius: BorderRadius.circular(8),
  //                               border: Border.all(
  //                                 color: Colors.grey.withOpacity(0.3),
  //                               ),
  //                             ),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               children: [
  //                                 Text(
  //                                   project['title'] ?? '',
  //                                   style: TextStyle(
  //                                     fontWeight: FontWeight.bold,
  //                                     fontSize: 11,
  //                                   ),
  //                                 ),
  //                                 SizedBox(height: 4),
  //                                 Container(
  //                                   padding: EdgeInsets.symmetric(
  //                                     horizontal: 6,
  //                                     vertical: 2,
  //                                   ),
  //                                   decoration: BoxDecoration(
  //                                     color: kLeftColor.withOpacity(0.2),
  //                                     borderRadius: BorderRadius.circular(4),
  //                                   ),
  //                                   child: Text(
  //                                     project['tag'] ?? '',
  //                                     style: TextStyle(
  //                                       fontSize: 8,
  //                                       color: kLeftColor,
  //                                       fontWeight: FontWeight.w600,
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 SizedBox(height: 6),
  //                                 Text(
  //                                   project['desc'] ?? '',
  //                                   style: TextStyle(fontSize: 9),
  //                                   maxLines: 3,
  //                                   overflow: TextOverflow.ellipsis,
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }).toList(),
  //                       ],
  //                     ),

  //                     SizedBox(height: 20),

  //                     // More Projects
  //                     Text(
  //                       'More Projects',
  //                       style: TextStyle(
  //                         fontSize: 17,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),

  //                     SizedBox(height: 10),

  //                     // Next 6 projects from projects2
  //                     Wrap(
  //                       spacing: 12,
  //                       runSpacing: 12,
  //                       children: [
  //                         ...projects2.take(6).map((project) {
  //                           return Container(
  //                             width: 180,
  //                             padding: EdgeInsets.all(12),
  //                             decoration: BoxDecoration(
  //                               color: Colors.white,
  //                               borderRadius: BorderRadius.circular(8),
  //                               border: Border.all(
  //                                 color: Colors.grey.withOpacity(0.3),
  //                               ),
  //                             ),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               children: [
  //                                 Text(
  //                                   project['title'] ?? '',
  //                                   style: TextStyle(
  //                                     fontWeight: FontWeight.bold,
  //                                     fontSize: 11,
  //                                   ),
  //                                 ),
  //                                 SizedBox(height: 4),
  //                                 Container(
  //                                   padding: EdgeInsets.symmetric(
  //                                     horizontal: 6,
  //                                     vertical: 2,
  //                                   ),
  //                                   decoration: BoxDecoration(
  //                                     color: kLeftColor.withOpacity(0.2),
  //                                     borderRadius: BorderRadius.circular(4),
  //                                   ),
  //                                   child: Text(
  //                                     project['tag'] ?? '',
  //                                     style: TextStyle(
  //                                       fontSize: 8,
  //                                       color: kLeftColor,
  //                                       fontWeight: FontWeight.w600,
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 SizedBox(height: 6),
  //                                 Text(
  //                                   project['desc'] ?? '',
  //                                   style: TextStyle(fontSize: 9),
  //                                   maxLines: 3,
  //                                   overflow: TextOverflow.ellipsis,
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }).toList(),
  //                       ],
  //                     ),

  //                     SizedBox(height: 20),

  //                     // References
  //                     Text(
  //                       'References',
  //                       style: TextStyle(
  //                         fontSize: 17,
  //                         fontWeight: FontWeight.bold,
  //                       ),
  //                     ),

  //                     SizedBox(height: 10),

  //                     ...references.map((ref) {
  //                       return Padding(
  //                         padding: EdgeInsets.only(bottom: 6),
  //                         child: Text('• $ref', style: TextStyle(fontSize: 10)),
  //                       );
  //                     }).toList(),

  //                     SizedBox(height: 30),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     }

  //     // Main return
  //     return Container(
  //       width: size.width,
  //       height: size.height,
  //       color: Colors.white,
  //       child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [_leftPanelUI(), _rightContentUI()],
  //       ),
  //     );
  //   }
}


// Widget _buildEduEntryUI({
  //   required String school,
  //   required String location,
  //   required String date,
  //   required String detail,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 8),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 school,
  //                 style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
  //               ),
  //             ),
  //             Text(date, style: TextStyle(fontSize: 10, color: Colors.grey)),
  //           ],
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           location,
  //           style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
  //         ),
  //         SizedBox(height: 2),
  //         Text(detail, style: TextStyle(fontSize: 11)),
  //         SizedBox(height: 8),
  //         Divider(height: 1, color: Colors.grey.shade300),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildJobEntryUI({
  //   required String title,
  //   required String location,
  //   required String date,
  //   required String description,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 8),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
  //               ),
  //             ),
  //             Text(date, style: TextStyle(fontSize: 10, color: Colors.grey)),
  //           ],
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           location,
  //           style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
  //         ),
  //         SizedBox(height: 4),
  //         Text(description, style: TextStyle(fontSize: 11)),
  //         SizedBox(height: 8),
  //         Divider(height: 1, color: Colors.grey.shade300),
  //       ],
  //     ),
  //   );
  // }

  // // Helper method for skill entries
  // Widget _buildSkillEntryUI({
  //   required String skill,
  //   required String description,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 4),
  //     child: Row(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Expanded(
  //           flex: 2,
  //           child: Text(
  //             skill,
  //             style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
  //           ),
  //         ),
  //         Expanded(
  //           flex: 3,
  //           child: Text(description, style: TextStyle(fontSize: 10)),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // // Helper method for project entries
  // Widget _buildProjectEntryUI({
  //   required String title,
  //   required String type,
  //   required String description,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 8),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
  //               ),
  //             ),
  //             Text(
  //               type,
  //               style: TextStyle(
  //                 fontSize: 10,
  //                 color: Colors.grey,
  //                 fontStyle: FontStyle.italic,
  //               ),
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 4),
  //         Text(description, style: TextStyle(fontSize: 11)),
  //         SizedBox(height: 8),
  //         Divider(height: 1, color: Colors.grey.shade300),
  //       ],
  //     ),
  //   );
  // }

  // // Helper Methods with smaller fonts
  // Widget _buildEducEntryUI({
  //   required String school,
  //   required String location,
  //   required String date,
  //   required String detail,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 6),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 school,
  //                 style: TextStyle(
  //                   fontSize: 11,
  //                   fontWeight: FontWeight.w600,
  //                 ), // Smaller font
  //               ),
  //             ),
  //             Text(
  //               date,
  //               style: TextStyle(fontSize: 9, color: Colors.grey),
  //             ), // Smaller font
  //           ],
  //         ),
  //         SizedBox(height: 2),
  //         Text(
  //           location,
  //           style: TextStyle(
  //             fontSize: 10,
  //             color: Colors.grey.shade700,
  //           ), // Smaller font
  //         ),
  //         SizedBox(height: 2),
  //         Text(detail, style: TextStyle(fontSize: 10)), // Smaller font
  //         SizedBox(height: 6),
  //         Divider(height: 1, color: Colors.grey.shade300),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildJobsEntryUI({
  //   required String title,
  //   required String location,
  //   required String date,
  //   required String description,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 6),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: TextStyle(
  //                   fontSize: 11,
  //                   fontWeight: FontWeight.w600,
  //                 ), // Smaller font
  //               ),
  //             ),
  //             Text(
  //               date,
  //               style: TextStyle(fontSize: 9, color: Colors.grey),
  //             ), // Smaller font
  //           ],
  //         ),
  //         SizedBox(height: 2),
  //         if (location.isNotEmpty)
  //           Text(
  //             location,
  //             style: TextStyle(
  //               fontSize: 10,
  //               color: Colors.grey.shade700,
  //             ), // Smaller font
  //           ),
  //         SizedBox(height: 3),
  //         Text(description, style: TextStyle(fontSize: 10)), // Smaller font
  //         SizedBox(height: 6),
  //         Divider(height: 1, color: Colors.grey.shade300),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildProjectsEntryUI({
  //   required String title,
  //   required String type,
  //   required String description,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 6),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: TextStyle(
  //                   fontSize: 11,
  //                   fontWeight: FontWeight.w600,
  //                 ), // Smaller font
  //               ),
  //             ),
  //             Text(
  //               type,
  //               style: TextStyle(
  //                 fontSize: 9, // Smaller font
  //                 color: Colors.grey,
  //                 fontStyle: FontStyle.italic,
  //               ),
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 3),
  //         Text(description, style: TextStyle(fontSize: 10)), // Smaller font
  //         SizedBox(height: 6),
  //         Divider(height: 1, color: Colors.grey.shade300),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildCustomizeButton(int templateId) {
  //   return Container(
  //     width: double.infinity,
  //     padding: const EdgeInsets.symmetric(vertical: 10), // Smaller padding
  //     decoration: BoxDecoration(
  //       color: AppColors.primaryPurple,
  //       borderRadius: BorderRadius.circular(6),
  //     ),
  //     child: Center(
  //       child: Text(
  //         'Customize This Template',
  //         style: TextStyle(
  //           color: Colors.white,
  //           fontSize: 10, // Smaller font
  //           fontWeight: FontWeight.w600,
  //           fontFamily: 'Sora',
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Color _getTemplateqqColor(int templateId) {
  //   switch (templateId) {
  //     case 1:
  //       return Colors.blue;
  //     case 2:
  //       return Colors.purple;
  //     case 3:
  //       return Colors.orange;
  //     case 4:
  //       return Colors.purple;
  //     default:
  //       return Colors.grey;
  //   }
  // }

  // // Helper Methods
  // // Widget _buildSectionHeader(String title) {
  // //   return Column(
  // //     crossAxisAlignment: CrossAxisAlignment.start,
  // //     children: [
  // //       Container(height: 1, width: double.infinity, color: Color(0xffA2383F)),
  // //       SizedBox(height: 8),
  // //       Text(
  // //         title,
  // //         style: TextStyle(
  // //           fontSize: 14,
  // //           fontWeight: FontWeight.bold,
  // //           fontFamily: "Sora",
  // //           color: Color(0xffA2383F),
  // //         ),
  // //       ),
  // //     ],
  // //   );
  // // }
  // // Widget _buildEdusssEntryUI({
  // //   required String school,
  // //   required String location,
  // //   required String date,
  // //   required String detail,
  // // }) {
  // //   return Padding(
  // //     padding: const EdgeInsets.symmetric(vertical: 8),
  // //     child: Column(
  // //       crossAxisAlignment: CrossAxisAlignment.start,
  // //       children: [
  // //         Row(
  // //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  // //           children: [
  // //             Expanded(
  // //               child: Text(
  // //                 school,
  // //                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  // //               ),
  // //             ),
  // //             Text(date, style: TextStyle(fontSize: 10, color: Colors.grey)),
  // //           ],
  // //         ),
  // //         SizedBox(height: 4),
  // //         Text(
  // //           location,
  // //           style: TextStyle(
  // //             fontSize: 10,
  // //             color: Colors.grey.shade700,
  // //             fontWeight: FontWeight.w500,
  // //           ),
  // //         ),
  // //         SizedBox(height: 4),
  // //         Text(detail, style: TextStyle(fontSize: 10)),
  // //         SizedBox(height: 12),
  // //         Divider(height: 1, color: Colors.grey.shade300),
  // //       ],
  // //     ),
  // //   );
  // // }
  // // Widget _buildJobssssEntryUI({
  // //   required String title,
  // //   required String location,
  // //   required String date,
  // //   required String description,
  // // }) {
  // //   return Padding(
  // //     padding: const EdgeInsets.symmetric(vertical: 8),
  // //     child: Column(
  // //       crossAxisAlignment: CrossAxisAlignment.start,
  // //       children: [
  // //         Row(
  // //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  // //           children: [
  // //             Expanded(
  // //               child: Text(
  // //                 title,
  // //                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  // //               ),
  // //             ),
  // //             Text(date, style: TextStyle(fontSize: 10, color: Colors.grey)),
  // //           ],
  // //         ),
  // //         SizedBox(height: 4),
  // //         Text(
  // //           location,
  // //           style: TextStyle(
  // //             fontSize: 10,
  // //             color: Colors.grey.shade700,
  // //             fontWeight: FontWeight.w500,
  // //           ),
  // //         ),
  // //         SizedBox(height: 8),
  // //         Text(description, style: TextStyle(fontSize: 10, height: 1.4)),
  // //         SizedBox(height: 12),
  // //         Divider(height: 1, color: Colors.grey.shade300),
  // //       ],
  // //     ),
  // //   );
  // // }
  // // Widget _buildSkillsEntryUI({
  // //   required String category,
  // //   required List<String> items,
  // // }) {
  // //   return Padding(
  // //     padding: const EdgeInsets.symmetric(vertical: 8),
  // //     child: Column(
  // //       crossAxisAlignment: CrossAxisAlignment.start,
  // //       children: [
  // //         Text(
  // //           category,
  // //           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  // //         ),
  // //         SizedBox(height: 6),
  // //         Wrap(
  // //           spacing: 8,
  // //           runSpacing: 4,
  // //           children: items
  // //               .map(
  // //                 (item) => Container(
  // //                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  // //                   decoration: BoxDecoration(
  // //                     color: Color(0xffA2383F).withOpacity(0.1),
  // //                     borderRadius: BorderRadius.circular(16),
  // //                     border: Border.all(
  // //                       color: Color(0xffA2383F).withOpacity(0.3),
  // //                     ),
  // //                   ),
  // //                   child: Text(
  // //                     item,
  // //                     style: TextStyle(fontSize: 11, color: Color(0xffA2383F)),
  // //                   ),
  // //                 ),
  // //               )
  // //               .toList(),
  // //         ),
  // //         SizedBox(height: 12),
  // //         Divider(height: 1, color: Colors.grey.shade300),
  // //       ],
  // //     ),
  // //   );
  // // }
  // // Widget _buildProjectsssEntryUI({
  // //   required String title,
  // //   required String type,
  // //   required String description,
  // // }) {
  // //   return Padding(
  // //     padding: const EdgeInsets.symmetric(vertical: 8),
  // //     child: Column(
  // //       crossAxisAlignment: CrossAxisAlignment.start,
  // //       children: [
  // //         Row(
  // //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  // //           children: [
  // //             Expanded(
  // //               child: Text(
  // //                 title,
  // //                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  // //               ),
  // //             ),
  // //             Text(
  // //               type,
  // //               style: TextStyle(
  // //                 fontSize: 11,
  // //                 color: Colors.grey,
  // //                 fontStyle: FontStyle.italic,
  // //               ),
  // //             ),
  // //           ],
  // //         ),
  // //         SizedBox(height: 6),
  // //         Text(description, style: TextStyle(fontSize: 10, height: 1.4)),
  // //         SizedBox(height: 12),
  // //         Divider(height: 1, color: Colors.grey.shade300),
  // //       ],
  // //     ),
  // //   );
  // // }
  // // Widget _buildCustomizesButton(int templateId) {
  // //   return Container(
  // //     width: double.infinity,
  // //     padding: const EdgeInsets.symmetric(vertical: 12),
  // //     decoration: BoxDecoration(
  // //       color: AppColors.primaryPurple,
  // //       borderRadius: BorderRadius.circular(8),
  // //     ),
  // //     child: Center(
  // //       child: Text(
  // //         'Customize This Template',
  // //         style: TextStyle(
  // //           color: Colors.white,
  // //           fontSize: 14,
  // //           fontWeight: FontWeight.w600,
  // //           fontFamily: 'Sora',
  // //         ),
  // //       ),
  // //     ),
  // //   );
  // // }
  // // Color _getTemplatessssColor(int templateId) {
  // //   switch (templateId) {
  // //     case 1:
  // //       return Colors.blue;
  // //     case 2:
  // //       return Colors.green;
  // //     case 3:
  // //       return Colors.orange;
  // //     case 4:
  // //       return Colors.purple;
  // //     case 5:
  // //       return Colors.red;
  // //     case 6:
  // //       return Colors.teal;
  // //     case 7:
  // //       return Colors.indigo;
  // //     case 8:
  // //       return Color(0xffA2383F); // Red theme for template 8
  // //     default:
  // //       return Colors.grey;
  // //   }
  // // }
  // // // Helper Methods for Left Column
  // // Widget _buildExperienceiItem({
  // //   required String title,
  // //   required String period,
  // //   required String company,
  // //   required List<String> bullets,
  // // }) {
  // //   return Column(
  // //     crossAxisAlignment: CrossAxisAlignment.start,
  // //     children: [
  // //       Text(
  // //         title,
  // //         style: TextStyle(
  // //           fontSize: 7,
  // //           fontWeight: FontWeight.bold,
  // //           color: Color(0xFF5CAD82),
  // //           fontFamily: "bold",
  // //         ),
  // //       ),
  // //       Text(
  // //         period,
  // //         style: TextStyle(
  // //           fontSize: 7,
  // //           color: Color(0xFF5CAD82),
  // //           fontFamily: "font1",
  // //         ),
  // //       ),
  // //       SizedBox(height: 2),
  // //       Text(
  // //         company,
  // //         style: TextStyle(
  // //           fontSize: 7,
  // //           color: Colors.grey[700],
  // //           fontFamily: "font1",
  // //         ),
  // //       ),
  // //       SizedBox(height: 2),
  // //       ...bullets.map(
  // //         (bullet) => Padding(
  // //           padding: const EdgeInsets.only(bottom: 2),
  // //           child: Row(
  // //             crossAxisAlignment: CrossAxisAlignment.start,
  // //             children: [
  // //               Container(
  // //                 margin: EdgeInsets.only(top: 3),
  // //                 height: 3,
  // //                 width: 3,
  // //                 decoration: BoxDecoration(
  // //                   shape: BoxShape.circle,
  // //                   color: Colors.grey[700],
  // //                 ),
  // //               ),
  // //               SizedBox(width: 5),
  // //               Expanded(
  // //                 child: Text(
  // //                   bullet,
  // //                   style: TextStyle(
  // //                     fontSize: 7,
  // //                     color: Colors.grey[700],
  // //                     fontFamily: "font1",
  // //                   ),
  // //                 ),
  // //               ),
  // //             ],
  // //           ),
  // //         ),
  // //       ),
  // //     ],
  // //   );
  // // }
  // // Widget _buildProjectiItem({
  // //   required String title,
  // //   required String type,
  // //   required String description,
  // // }) {
  // //   return Column(
  // //     crossAxisAlignment: CrossAxisAlignment.start,
  // //     children: [
  // //       Text(
  // //         title,
  // //         style: TextStyle(
  // //           fontSize: 7,
  // //           fontWeight: FontWeight.bold,
  // //           color: Color(0xFF5CAD82),
  // //           fontFamily: "bold",
  // //         ),
  // //       ),
  // //       SizedBox(height: 2),
  // //       Text(
  // //         type,
  // //         style: TextStyle(
  // //           fontSize: 7,
  // //           color: Colors.grey[700],
  // //           fontFamily: "font1",
  // //         ),
  // //       ),
  // //       SizedBox(height: 2),
  // //       Row(
  // //         children: [
  // //           Expanded(
  // //             child: Text(
  // //               description,
  // //               style: TextStyle(
  // //                 fontSize: 7,
  // //                 color: Colors.grey[700],
  // //                 fontFamily: "font1",
  // //               ),
  // //             ),
  // //           ),
  // //         ],
  // //       ),
  // //     ],
  // //   );
  // // }

  // // // Helper Methods for Right Sidebar
  // // Widget _buildSidebariSection({
  // //   required String title,
  // //   required List<Widget> children,
  // // }) {
  // //   return Column(
  // //     crossAxisAlignment: CrossAxisAlignment.start,
  // //     children: [
  // //       Text(
  // //         title,
  // //         style: TextStyle(
  // //           fontWeight: FontWeight.bold,
  // //           fontSize: 8,
  // //           color: Colors.white,
  // //           fontFamily: "bold",
  // //         ),
  // //       ),
  // //       SizedBox(height: 8),
  // //       ...children,
  // //     ],
  // //   );
  // // }
  // // Widget _buildSidebarBulletiItem(String text) {
  // //   return Row(
  // //     children: [
  // //       Container(
  // //         height: 3,
  // //         width: 3,
  // //         decoration: BoxDecoration(
  // //           shape: BoxShape.circle,
  // //           color: Colors.white,
  // //         ),
  // //       ),
  // //       SizedBox(width: 5),
  // //       Text(text, style: _sidebarTextiStyle(fontSize: 7)),
  // //     ],
  // //   );
  // // }
  // // TextStyle _sidebarTextiStyle({
  // //   double fontSize = 7,
  // //   FontWeight fontWeight = FontWeight.normal,
  // //   String fontFamily = "font1",
  // // }) {
  // //   return TextStyle(
  // //     fontSize: fontSize,
  // //     color: Colors.grey[100],
  // //     fontWeight: fontWeight,
  // //     fontFamily: fontFamily,
  // //   );
  // // }

  // Widget _buildSectionzHeader(String title) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         children: [
  //           Text(
  //             title,
  //             style: GoogleFonts.openSans(
  //               fontSize: 10,
  //               fontWeight: FontWeight.bold,
  //               color: Colors.grey[800],
  //             ),
  //           ),
  //         ],
  //       ),
  //       SizedBox(height: 5),
  //       Divider(color: Colors.grey[400]),
  //       SizedBox(height: 5),
  //     ],
  //   );
  // }

  // Widget _buildDetailRow(String label, String value) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 3),
  //     child: Row(
  //       children: [
  //         Text(
  //           label,
  //           style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
  //         ),
  //         SizedBox(width: _getDetailSpacing(label)),
  //         Text(
  //           value,
  //           style: GoogleFonts.openSans(
  //             fontSize: 7,
  //             fontWeight: FontWeight.bold,
  //             color: Colors.grey[700],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // double _getDetailSpacing(String label) {
  //   switch (label) {
  //     case "Name":
  //       return 80;
  //     case "Address":
  //       return 72;
  //     case "Phone number":
  //       return 48;
  //     case "Email address":
  //       return 52;
  //     case "Driving license":
  //       return 50;
  //     default:
  //       return 60;
  //   }
  // }

  // Widget _buildJobzEntryUI({
  //   required String title,
  //   required String location,
  //   required String date,
  //   required String description,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Expanded(
  //             child: Text(
  //               title,
  //               style: GoogleFonts.openSans(
  //                 fontSize: 7,
  //                 fontWeight: FontWeight.bold,
  //                 color: Colors.grey[700],
  //               ),
  //             ),
  //           ),
  //           Text(
  //             date,
  //             style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
  //           ),
  //         ],
  //       ),
  //       SizedBox(height: 2),
  //       Text(
  //         location,
  //         style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
  //       ),
  //       SizedBox(height: 2),
  //       ...description
  //           .split('\n')
  //           .map(
  //             (point) => Padding(
  //               padding: const EdgeInsets.only(bottom: 2),
  //               child: Row(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Container(
  //                     height: 3,
  //                     width: 3,
  //                     margin: EdgeInsets.only(top: 4, right: 5),
  //                     decoration: BoxDecoration(
  //                       color: Colors.grey[700],
  //                       shape: BoxShape.circle,
  //                     ),
  //                   ),
  //                   Expanded(
  //                     child: Text(
  //                       point,
  //                       style: GoogleFonts.openSans(
  //                         fontSize: 7,
  //                         color: Colors.grey[700],
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           )
  //           .toList(),
  //       SizedBox(height: 10),
  //     ],
  //   );
  // }

  // Widget _buildEduzEntryUI({
  //   required String school,
  //   required String location,
  //   required String date,
  //   required String detail,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   school,
  //                   style: GoogleFonts.openSans(
  //                     fontSize: 7,
  //                     fontWeight: FontWeight.bold,
  //                     color: Colors.grey[700],
  //                   ),
  //                 ),
  //                 SizedBox(height: 2),
  //                 Text(
  //                   location,
  //                   style: GoogleFonts.openSans(
  //                     fontSize: 7,
  //                     color: Colors.grey[700],
  //                   ),
  //                 ),
  //                 SizedBox(height: 2),
  //                 Text(
  //                   detail,
  //                   style: GoogleFonts.openSans(
  //                     fontSize: 7,
  //                     color: Colors.grey[700],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //           Text(
  //             date,
  //             style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
  //           ),
  //         ],
  //       ),
  //       SizedBox(height: 10),
  //     ],
  //   );
  // }

  // Widget _buildProjectzEntryUI({
  //   required String title,
  //   required String type,
  //   required String description,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             title,
  //             style: GoogleFonts.openSans(
  //               fontSize: 7,
  //               fontWeight: FontWeight.bold,
  //               color: Colors.grey[700],
  //             ),
  //           ),
  //           Text(
  //             type,
  //             style: GoogleFonts.openSans(
  //               fontSize: 7,
  //               fontStyle: FontStyle.italic,
  //               color: Colors.grey[700],
  //             ),
  //           ),
  //         ],
  //       ),
  //       SizedBox(height: 2),
  //       Text(
  //         description,
  //         style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
  //       ),
  //       SizedBox(height: 10),
  //     ],
  //   );
  // }

  // Widget _buildSkillszEntryUI({
  //   required String category,
  //   required List<String> items,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         category,
  //         style: GoogleFonts.openSans(
  //           fontSize: 7,
  //           fontWeight: FontWeight.bold,
  //           color: Colors.grey[700],
  //         ),
  //       ),
  //       SizedBox(height: 4),
  //       Wrap(
  //         spacing: 6,
  //         runSpacing: 3,
  //         children: items
  //             .map(
  //               (item) => Container(
  //                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
  //                 decoration: BoxDecoration(
  //                   color: Colors.grey[100],
  //                   borderRadius: BorderRadius.circular(4),
  //                   border: Border.all(color: Colors.grey[300]!),
  //                 ),
  //                 child: Text(
  //                   item,
  //                   style: GoogleFonts.openSans(
  //                     fontSize: 6,
  //                     color: Colors.grey[700],
  //                   ),
  //                 ),
  //               ),
  //             )
  //             .toList(),
  //       ),
  //       SizedBox(height: 8),
  //     ],
  //   );
  // }

  // Widget _buildAwardEntry(String award, String year) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 2),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Row(
  //           children: [
  //             Container(
  //               height: 3,
  //               width: 3,
  //               decoration: BoxDecoration(
  //                 shape: BoxShape.circle,
  //                 color: Colors.grey[700],
  //               ),
  //             ),
  //             SizedBox(width: 5),
  //             Text(
  //               award,
  //               style: GoogleFonts.openSans(
  //                 fontSize: 7,
  //                 color: Colors.grey[700],
  //               ),
  //             ),
  //           ],
  //         ),
  //         Text(
  //           " - $year",
  //           style: GoogleFonts.openSans(fontSize: 7, color: Colors.grey[700]),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildHobbiesEntry(List<String> hobbies) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: hobbies
  //         .map(
  //           (hobby) => Row(
  //             children: [
  //               Container(
  //                 height: 3,
  //                 width: 3,
  //                 decoration: BoxDecoration(
  //                   shape: BoxShape.circle,
  //                   color: Colors.grey[700],
  //                 ),
  //               ),
  //               SizedBox(width: 5),
  //               Text(
  //                 hobby,
  //                 style: GoogleFonts.openSans(
  //                   fontSize: 7,
  //                   color: Colors.grey[700],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         )
  //         .toList(),
  //   );
  // }

  // Widget _buildCertificationsEntry(List<String> certifications) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: certifications
  //         .map(
  //           (cert) => Row(
  //             children: [
  //               Container(
  //                 height: 3,
  //                 width: 3,
  //                 decoration: BoxDecoration(
  //                   shape: BoxShape.circle,
  //                   color: Colors.grey[700],
  //                 ),
  //               ),
  //               SizedBox(width: 5),
  //               Text(
  //                 cert,
  //                 style: GoogleFonts.openSans(
  //                   fontSize: 7,
  //                   color: Colors.grey[700],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         )
  //         .toList(),
  //   );
  // }

  // Widget _buildLanguagesEntry(List<String> languages) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: languages
  //         .map(
  //           (language) => Row(
  //             children: [
  //               Container(
  //                 height: 3,
  //                 width: 3,
  //                 decoration: BoxDecoration(
  //                   shape: BoxShape.circle,
  //                   color: Colors.grey[700],
  //                 ),
  //               ),
  //               SizedBox(width: 5),
  //               Text(
  //                 language,
  //                 style: GoogleFonts.openSans(
  //                   fontSize: 7,
  //                   color: Colors.grey[700],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         )
  //         .toList(),
  //   );
  // }

  // // Widget _buildCustomizezButton(int templateId) {
  // //   return Container(
  // //     width: double.infinity,
  // //     padding: const EdgeInsets.symmetric(vertical: 12),
  // //     decoration: BoxDecoration(
  // //       color: Colors.purple,
  // //       borderRadius: BorderRadius.circular(8),
  // //     ),
  // //     child: Center(
  // //       child: Text(
  // //         'Customize This Template',
  // //         style: TextStyle(
  // //           color: Colors.white,
  // //           fontSize: 14,
  // //           fontWeight: FontWeight.w600,
  // //           fontFamily: 'Sora',
  // //         ),
  // //       ),
  // //     ),
  // //   );
  // // }

  // // Color _getTemplatezColor(int templateId) {
  // //   switch (templateId) {
  // //     case 1:
  // //       return Colors.blue;
  // //     case 2:
  // //       return Colors.green;
  // //     case 3:
  // //       return Colors.orange;
  // //     case 4:
  // //       return Colors.purple;
  // //     case 5:
  // //       return Color(0xffEFEBF6);
  // //     default:
  // //       return Colors.grey;
  // //   }
  // // }
