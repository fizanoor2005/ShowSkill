import 'package:flutter/material.dart';

class Card12Preview extends StatelessWidget {
  const Card12Preview({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    // Define all the data locally within this method
    final String name = 'Arham Sarwar';
    final String title = 'Senior Flutter Developer';
    final String location = 'Punjab, Pakistan';
    final String email = 'arhamsarwar786@gmail.com';
    final String phone = '+92 308 4695012';
    final String linkedIn = 'Linkedin/arham-sarwar-a1b56b176';
    final String portfolio1 = 'www.elixr.media';
    final String portfolio2 = 'bit.ly/3efczTs';

    final String profileSummary =
        'Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and AI solutions. Passionate about building scalable, high-quality applications that drive innovation.';

    // Education data
    final List<Map<String, dynamic>> education = [
      {
        'degree': 'Bachelors in Information Technology',
        'institution': 'University of Punjab Lahore',
        'period': '2019 - 2023',
        'gpa': '4.0 GPA',
      },
      {
        'degree': 'FSc Pre-Engineering',
        'institution': 'Islamia College, Lahore',
        'period': '2016 - 2019',
      },
      {
        'degree': 'Matric',
        'institution': 'Islamia High School, Lahore',
        'period': '2014 - 2016',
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
          'Content marketing en content management',
          'Promoted for delivering high-quality solutions and mentoring junior developers.',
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
      {
        'title': 'Flutter Developer',
        'company': 'Sendsorta',
        'period': 'Sept 2024 - Dec 2024',
        'bullets': [
          'Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.',
          'Applied leadership skills to manage projects holistically and drive team success.',
          'Contributed proactively by suggesting innovative ideas beyond assigned tickets',
          'Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.',
        ],
      },
      // Add more experiences as needed...
    ];

    // Skills data (categorized into 3 columns)
    final List<List<String>> skillsColumns = [
      [
        'Flutter & Dart',
        'Firebase Suite',
        'Backend Development',
        'State Management',
      ],
      [
        'DevOps & Deployment',
        'AI & ML Integration',
        'Databases',
        'State Management',
      ],
      ['Version Control', 'Project Tools', 'Google Ad Words', 'Philosphizing'],
    ];

    // Projects data
    final List<Map<String, dynamic>> projects = [
      {
        'title': 'Sendsorta',
        'type': 'Complete Functional App',
        'description':
            'SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs. It empowers families with tools to manage education, care, and development in an accessible and holistic way.',
      },
      {
        'title': 'Griot Connects',
        'type': 'Complete Functional App',
        'description':
            'Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.',
      },
      // Add more projects as needed...
    ];

    // Certifications data
    final List<String> certifications = ['Google Analytics', 'Google Adwords'];

    // Awards data
    final List<Map<String, String>> awards = [
      {'title': 'Thining Rights', 'year': '2015'},
      {'title': 'Chairman\'s', 'year': '2010'},
    ];

    // Languages data
    final List<Map<String, String>> languages = [
      {'language': 'English', 'proficiency': 'Native'},
      {'language': 'Urdu', 'proficiency': 'Native'},
      {'language': 'Hindi', 'proficiency': 'Native'},
      {'language': 'Punjabi', 'proficiency': 'Native'},
      {'language': 'Arabic', 'proficiency': 'Native'},
    ];

    // Hobbies data
    final List<String> hobbies = ['Boxing', 'Running', 'Surfing'];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFF5CAD82), width: 2),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: size.width * 0.03,
          right: size.width * 0.03,
          top: size.height * 0.02,
          bottom: size.height * 0.02,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Content Section
            Expanded(
              flex: 7,
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(right: size.width * 0.05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      Row(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF5CAD82),
                            ),
                          ),
                          SizedBox(width: size.width * 0.03),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "bold",
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                title,
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Color(0xFF5CAD82),
                                  fontFamily: "font1",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.01),

                      // Summary
                      Text(
                        profileSummary,
                        style: TextStyle(
                          fontSize: 7,
                          color: Colors.grey[800],
                          fontFamily: "font1",
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),

                      Divider(color: Color(0xFF5CAD82)),

                      // Skills Section
                      Text(
                        "Skills & Strengths",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          fontFamily: "font1",
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: skillsColumns
                            .map(
                              (columnSkills) => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: columnSkills
                                    .map(
                                      (skill) => Padding(
                                        padding: EdgeInsets.only(
                                          bottom: size.height * 0.004,
                                        ),
                                        child: Row(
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
                                              skill,
                                              style: TextStyle(
                                                fontSize: 6,
                                                color: Colors.grey[700],
                                                fontFamily: "font1",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            )
                            .toList(),
                      ),
                      SizedBox(height: size.height * 0.02),

                      Divider(color: Color(0xFF5CAD82)),

                      // Experience Section
                      Text(
                        "Experience - 6 years",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          fontFamily: "font1",
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),

                      ...experience.map(
                        (exp) => Padding(
                          padding: EdgeInsets.only(bottom: size.height * 0.02),
                          child: _buildExperienceiItem(
                            title: exp['title']!,
                            period: exp['period']!,
                            company: exp['company']!,
                            bullets: exp['bullets']!,
                          ),
                        ),
                      ),

                      // Projects Section
                      Divider(color: Color(0xFF5CAD82)),
                      SizedBox(height: size.height * 0.01),

                      Text(
                        "PROJECTS",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          fontFamily: "bold",
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),

                      ...projects.map(
                        (project) => Padding(
                          padding: EdgeInsets.only(bottom: size.height * 0.02),
                          child: _buildProjectiItem(
                            title: project['title']!,
                            type: project['type']!,
                            description: project['description']!,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Right Sidebar
            Container(
              width: size.width * 0.27,
              color: Color(0xFF5CAD82),
              child: Padding(
                padding: EdgeInsets.only(
                  top: size.height * 0.02,
                  left: size.width * 0.02,
                  right: size.width * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Contact Info
                    _buildSidebariSection(
                      title: 'Contact Info',
                      children: [
                        Text(location, style: _sidebarTextiStyle()),
                        Text(email, style: _sidebarTextiStyle()),
                        Text(phone, style: _sidebarTextiStyle()),
                      ],
                    ),

                    Divider(color: Colors.white),
                    SizedBox(height: size.height * 0.02),

                    // Education
                    _buildSidebariSection(
                      title: 'Education',
                      children: education
                          .expand(
                            (edu) => [
                              Text(
                                edu['institution']!,
                                style: _sidebarTextiStyle(fontSize: 6),
                              ),
                              Text(
                                edu['degree']!,
                                style: _sidebarTextiStyle(fontSize: 6),
                              ),
                              Text(
                                edu['period']!,
                                style: _sidebarTextiStyle(fontSize: 6),
                              ),
                              if (edu.containsKey('gpa'))
                                Text(
                                  edu['gpa']!,
                                  style: _sidebarTextiStyle(fontSize: 6),
                                ),
                              SizedBox(height: size.height * 0.008),
                            ],
                          )
                          .toList(),
                    ),

                    SizedBox(height: size.height * 0.03),

                    // Certifications
                    _buildSidebariSection(
                      title: 'Certifications',
                      children: certifications
                          .map(
                            (cert) => Padding(
                              padding: EdgeInsets.only(bottom: 2),
                              child: Row(
                                children: [
                                  Container(
                                    height: 3,
                                    width: 3,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    cert,
                                    style: _sidebarTextiStyle(fontSize: 7),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    SizedBox(height: size.height * 0.03),

                    // Awards
                    _buildSidebariSection(
                      title: 'Awards',
                      children: awards
                          .map(
                            (award) => Padding(
                              padding: EdgeInsets.only(
                                bottom: size.height * 0.003,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 3,
                                    width: 3,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    award['title']!,
                                    style: _sidebarTextiStyle(fontSize: 7),
                                  ),
                                  Text(
                                    '│${award['year']}',
                                    style: _sidebarTextiStyle(fontSize: 7),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    SizedBox(height: size.height * 0.03),

                    // Portfolio & Websites
                    _buildSidebariSection(
                      title: 'Portfolio│Websites',
                      children: [
                        _buildSidebarBulletiItem(portfolio1),
                        SizedBox(height: size.height * 0.003),
                        _buildSidebarBulletiItem(portfolio2),
                      ],
                    ),

                    SizedBox(height: size.height * 0.03),

                    // Languages
                    _buildSidebariSection(
                      title: 'Languages',
                      children: languages
                          .map(
                            (lang) => Padding(
                              padding: EdgeInsets.only(
                                bottom: size.height * 0.003,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 3,
                                    width: 3,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    lang['language']!,
                                    style: _sidebarTextiStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "bold",
                                    ),
                                  ),
                                  Text(
                                    ' - ${lang['proficiency']!}',
                                    style: _sidebarTextiStyle(fontSize: 7),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    SizedBox(height: size.height * 0.03),

                    // Hobbies
                    _buildSidebariSection(
                      title: 'Hobbies',
                      children: hobbies
                          .map(
                            (hobby) => Padding(
                              padding: EdgeInsets.only(
                                bottom: size.height * 0.003,
                              ),
                              child: _buildSidebarBulletiItem(hobby),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectiItem({
    required String title,
    required String type,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.bold,
            color: Color(0xFF5CAD82),
            fontFamily: "bold",
          ),
        ),
        SizedBox(height: 2),
        Text(
          type,
          style: TextStyle(
            fontSize: 7,
            color: Colors.grey[700],
            fontFamily: "font1",
          ),
        ),
        SizedBox(height: 2),
        Row(
          children: [
            Expanded(
              child: Text(
                description,
                style: TextStyle(
                  fontSize: 7,
                  color: Colors.grey[700],
                  fontFamily: "font1",
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSidebarBulletiItem(String text) {
    return Row(
      children: [
        Container(
          height: 3,
          width: 3,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
        ),
        SizedBox(width: 5),
        Text(text, style: _sidebarTextiStyle(fontSize: 7)),
      ],
    );
  }

  TextStyle _sidebarTextiStyle({
    double fontSize = 7,
    FontWeight fontWeight = FontWeight.normal,
    String fontFamily = "font1",
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: Colors.grey[100],
      fontWeight: fontWeight,
      fontFamily: fontFamily,
    );
  }

  Widget _buildSidebariSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 8,
            color: Colors.white,
            fontFamily: "bold",
          ),
        ),
        SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _buildExperienceiItem({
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
          style: TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.bold,
            color: Color(0xFF5CAD82),
            fontFamily: "bold",
          ),
        ),
        Text(
          period,
          style: TextStyle(
            fontSize: 7,
            color: Color(0xFF5CAD82),
            fontFamily: "font1",
          ),
        ),
        SizedBox(height: 2),
        Text(
          company,
          style: TextStyle(
            fontSize: 7,
            color: Colors.grey[700],
            fontFamily: "font1",
          ),
        ),
        SizedBox(height: 2),
        ...bullets.map(
          (bullet) => Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 3),
                  height: 3,
                  width: 3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: 5),
                Expanded(
                  child: Text(
                    bullet,
                    style: TextStyle(
                      fontSize: 7,
                      color: Colors.grey[700],
                      fontFamily: "font1",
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
}
