
import 'package:flutter/material.dart';
import 'package:showskill/core/uitls/app_colour.dart';

class Card6Preview extends StatelessWidget {
  const Card6Preview({super.key});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            child: Center(
              child: SizedBox(
                width: s.width * 0.70,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Section
                    Text(
                      "ARHAM SARWAR",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Sora",
                      ),
                    ),
                    SizedBox(height: 0),
                    Text(
                      "Senior Flutter Developer (Backend + AI + Deployment)",
                      style: TextStyle(fontSize: 10),
                    ),
                    Text("+92 300 0000000", style: TextStyle(fontSize: 10)),
                    Text(
                      "arhamsarwar@gmail.com",
                      style: TextStyle(fontSize: 10),
                    ),
                    Text(
                      "Linkedin/arhamsarwar",
                      style: TextStyle(fontSize: 10),
                    ),
                    SizedBox(height: 16),

                    // Professional Summary
                    Text(
                      "PROFESSIONAL SUMMARY",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Container(
                      height: 2,
                      width: double.infinity,
                      color: Colors.black,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions. Passionate about building scalable, high-quality applications that drive innovation.",
                      style: TextStyle(fontSize: 10),
                    ),
                    SizedBox(height: 20),

                    // Education
                    Text(
                      "EDUCATION",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(thickness: 2, color: Colors.black),
                    SizedBox(height: 2),
                    _buildEduEntryUI(
                      school: "Bachelors in Information Technology",
                      location: "University of Punjab Lahore",
                      date: "2019-2023",
                      detail: "Bachelor of Computer Science (BSCS)",
                    ),
                    _buildEduEntryUI(
                      school: "Fs.c Pre-Engineering",
                      location: "Islamia College, Lahore",
                      date: "2016-2019",
                      detail: "Intermediate in Science (ICS)",
                    ),
                    _buildEduEntryUI(
                      school: "Matric",
                      location: "Islamia High School, Lahore",
                      date: "2014-2016",
                      detail:
                          "10 GCSEs including Maths (A), Business Studies (B), ICT (C)",
                    ),
                    SizedBox(height: 10),

                    // Experience
                    Text(
                      "EXPERIENCE",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(thickness: 2, color: Colors.black),
                    SizedBox(height: 2),
                    _buildJobEntryUI(
                      title:
                          "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
                      location: "SecureHops www.securehops.com",
                      date: "Sept 2023- Jan 2025",
                      description:
                          "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                    ),
                    _buildJobEntryUI(
                      title: "Team Lead (Flutter + Backend) [Promoted]",
                      location: "SecureHops | www.securehops.com",
                      date: "Jan 2023 - Jan 2025",
                      description:
                          "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                    ),
                    _buildJobEntryUI(
                      title: "Senior Flutter Developer + Backend [Promoted]",
                      location: "SecureHops | www.securehops.com",
                      date: "July 2022 - Jan 2025",
                      description:
                          "Developed cross-platform mobile apps using Flutter and Firebase.\nIntegrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.\nImplemented CI/CD pipelines and cloud deployments (AWS/GCP).\nPromoted for delivering high-quality solutions and mentoring junior developers.",
                    ),
                    _buildJobEntryUI(
                      title: "Flutter Developer",
                      location: "TYDIUP LIMITED",
                      date: "April 2024 - Sept 2025",
                      description:
                          "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.\nImplemented user-friendly booking, scheduling, and service management features.\nBuilt secure payment and customer profile modules to streamline the service process",
                    ),
                    _buildJobEntryUI(
                      title: "Flutter Developer",
                      location: "Salamgram.inc",
                      date: "Mar 2019-Jan 2025",
                      description:
                          "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for\nMuslims with 50K + download\nDeveloped features for daily prayers, Quran and Islamic tools to enhance user engagement\nPlayed a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
                    ),
                    SizedBox(height: 10),

                    // Core Skills
                    Text(
                      "CORE SKILLS",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(thickness: 2, color: Colors.black),
                    SizedBox(height: 2),
                    _buildSkillEntryUI(
                      skill: "Flutter & Dart",
                      description: "Cross-Platform Development, iOS & Android",
                    ),
                    _buildSkillEntryUI(
                      skill: "Firebase Suite",
                      description:
                          "Auth, Firestore, Storage, Cloud Functions, Messaging",
                    ),
                    _buildSkillEntryUI(
                      skill: "Backend Development",
                      description:
                          "Node.js, Laravel, REST, GraphQL, Express.js",
                    ),
                    _buildSkillEntryUI(
                      skill: "State Management",
                      description: "Provider, Riverpod, BLoC, GetX, Cubit",
                    ),
                    _buildSkillEntryUI(
                      skill: "DevOps & Deployment",
                      description:
                          "CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines, App Store / Play Store Deployment",
                    ),
                    _buildSkillEntryUI(
                      skill: "AI & ML Integration",
                      description:
                          "TensorFlow Lite, Firebase ML Kit, OpenAI APIs",
                    ),
                    _buildSkillEntryUI(
                      skill: "Databases",
                      description: "MySQL, PostgreSQL, MongoDB, SQLite",
                    ),
                    _buildSkillEntryUI(
                      skill: "Version Control",
                      description: "Git, GitHub, GitLab, Bitbucket",
                    ),
                    _buildSkillEntryUI(
                      skill: "Project Tools",
                      description: "Jira, Trello, ClickUp, Agile/Scrum",
                    ),
                    SizedBox(height: 10),

                    // Projects
                    Text(
                      "PROJECTS",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(thickness: 2, color: Colors.black),
                    SizedBox(height: 2),
                    Text(
                      "Mobile Applications",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    SizedBox(height: 2),

                    // Selected Projects (limited to 5 for brevity)
                    _buildProjectEntryUI(
                      title: "Sendsorta",
                      type: "Complete Functional App",
                      description:
                          "SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs.",
                    ),
                    _buildProjectEntryUI(
                      title: "Griot Connects",
                      type: "Complete Functional App",
                      description:
                          "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place.",
                    ),
                    _buildProjectEntryUI(
                      title: "CircleUp",
                      type: "Complete Functional App",
                      description:
                          "The JOBs platform connects students with employment opportunities while enabling employers to post jobs easily.",
                    ),
                    _buildProjectEntryUI(
                      title: "OnFekwa",
                      type: "Complete Functional App",
                      description:
                          "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location.",
                    ),
                    _buildProjectEntryUI(
                      title: "Hikary",
                      type: "Complete Functional App",
                      description:
                          "Hikary is a smart vehicle management app that helps users track current, past, and future maintenance schedules.",
                    ),

                    SizedBox(height: 10),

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
                                  color: _getTemplateColor(4).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: _getTemplateColor(
                                      4,
                                    ).withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  'Simple',
                                  style: TextStyle(
                                    color: _getTemplateColor(4),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Sora',
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryPurple.withOpacity(
                                    0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: AppColors.primaryPurple,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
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
                          const SizedBox(height: 16),
                          Text(
                            'Simple Format',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                              fontFamily: 'Sora',
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Simple resume layout for conservative industries, which is a minimalistic upgrade from the traditional resumes',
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
                    // _buildCustomizeButton(4),
                  ],
                ),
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
                        color: Colors.black,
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
                        color: Colors.black,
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
}
