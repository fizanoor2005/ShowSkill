
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showskill/core/uitls/app_colour.dart';

class Card11Preview extends StatelessWidget {
  const Card11Preview({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          Container(
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: Colors.white,
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // NAME
                        Text(
                          "ARHAM SARWAR",
                          style: GoogleFonts.openSans(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF004F8B),
                          ),
                        ),

                        SizedBox(height: 10),

                        // CONTACT INFO ROW 1
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildContactkItem(
                              iconColor: Colors.blue[800]!,
                              text: "Punjab, Pakistan  ",
                              textColor: Colors.blue[800]!,
                            ),
                            _buildContactkItem(
                              iconColor: Colors.blue[800]!,
                              text: "arhamsarwar786@gmail.com  ",
                              textColor: Colors.blue[800]!,
                            ),
                            _buildContactkItem(
                              iconColor: Colors.blue[800]!,
                              text: "+92 308 4695012  ",
                              textColor: Colors.blue[800]!,
                            ),
                          ],
                        ),

                        // CONTACT INFO ROW 2
                        SizedBox(height: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                              "Linkedin/arham-sarwar-a1b56b176",
                              style: GoogleFonts.openSans(
                                fontSize: 7,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF25669C),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        // PROFILE SECTION
                        _buildSectionkHeader("PROFILE"),
                        SizedBox(height: 15),
                        Text(
                          "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions.Passionate about building scalable, high-quality applications that drive innovation.",
                          style: GoogleFonts.openSans(
                            fontSize: 7,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 15),

                        // WORK EXPERIENCE SECTION
                        _buildSectionkHeader("WORK EXPERIENCE"),
                        SizedBox(height: 15),

                        // Experience 1
                        _buildExperiencekItem(
                          title:
                              "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
                          period: "Sept 2023 - Jan 2025",
                          company: "SecureHops | www.securehops.com",
                          bulletPoints: [
                            "Developed cross-platform mobile apps using Flutter and Firebase.",
                            "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                            "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                            "Promoted for delivering high-quality solutions and mentoring junior developers.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 2
                        _buildExperiencekItem(
                          title: "Team Lead (Flutter + Backend) [Promoted]",
                          period: "Jan 2023 - Jan 2025",
                          company: "SecureHops | www.securehops.com",
                          bulletPoints: [
                            "Developed cross-platform mobile apps using Flutter and Firebase.",
                            "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                            "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                            "Promoted for delivering high-quality solutions and mentoring junior developers.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 3
                        _buildExperiencekItem(
                          title:
                              "Senior Flutter Developer + Backend [Promoted]",
                          period: "July 2022 - Jan 2025",
                          company: "SecureHops | www.securehops.com",
                          bulletPoints: [
                            "Developed cross-platform mobile apps using Flutter and Firebase.",
                            "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                            "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                            "Promoted for delivering high-quality solutions and mentoring junior developers.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 4
                        _buildExperiencekItem(
                          title: "Flutter Developer",
                          period: "April 2024 - Sept 2025",
                          company: "TYDIUP LIMITED",
                          bulletPoints: [
                            "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.",
                            "Implemented user-friendly booking, scheduling, and service management features.",
                            "Built secure payment and customer profile modules to streamline the service process.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 5
                        _buildExperiencekItem(
                          title: "Flutter Developer",
                          period: "Mar 2019 - Jan 2025",
                          company: "Salamgram.inc",
                          bulletPoints: [
                            "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download",
                            "Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement",
                            "Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 6
                        _buildExperiencekItem(
                          title: "Flutter Developer",
                          period: "April 2020 - Sept 2022",
                          company: "Fiverr | Upwork",
                          bulletPoints: [
                            "Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.",
                            "Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems",
                            "Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication",
                            "Helped clients achieve their goals with tailored, innovative solutions",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 7
                        _buildExperiencekItem(
                          title: "Flutter Developer",
                          period: "Sept 2024 - Dec 2024",
                          company: "Sendsorta",
                          bulletPoints: [
                            "Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.",
                            "Applied leadership skills to manage projects holistically and drive team success.",
                            "Contributed proactively by suggesting innovative ideas beyond assigned tickets",
                            "Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 8
                        _buildExperiencekItem(
                          title: "Senior Flutter Developer",
                          period: "2023 - Present",
                          company: "NubesSIM",
                          bulletPoints: [
                            "Developed the Nubes app for online eSIM purchase and global usage.",
                            "Implemented secure transactions, account management, and eSIM activation features.",
                            "Delivered a reliable Flutter solution enabling worldwide connectivity.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 9
                        _buildExperiencekItem(
                          title: "Flutter Developer",
                          period: "Dec 2024 - Present",
                          company: "WeTeach",
                          bulletPoints: [
                            "Developed and launched an app with 5K+ downloads and a 12+ content rating.",
                            "Built a platform enabling users to sign up and earn by sharing their knowledge and skills.",
                            "Integrated features for learners to hire experts for quick professional guidance.",
                            "Designed solutions that help users solve problems efficiently and gain the right direction.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 10
                        _buildExperiencekItem(
                          title: "CTO & Flutter Developer",
                          period: "2023 - Present",
                          company: "Harry Clark",
                          bulletPoints: [
                            "Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads",
                            "Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retension",
                            "Focused on delivering a spiritually enriching experience with design and innovative features",
                            "Achieved 10K+ downloads through robust performance, user engagement and continuous updates",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 11
                        _buildExperiencekItem(
                          title: "CTO & FlutterFlow Developer",
                          period: "2023 - Present",
                          company: "Griot Connects",
                          bulletPoints: [
                            "Developed a mobile app for users to buy and sell eBooks online.",
                            "Implemented secure authentication, payment integration, and digital library management.",
                            "Enabled easy upload, search, and purchase of eBooks with a smooth user experience.",
                            "Built a scalable FlutterFlow-based solution to support growing user and content needs.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // Experience 12
                        _buildExperiencekItem(
                          title: "Senior Flutter & Backend Developer",
                          period: "2023 - Present",
                          company: "OnPlo",
                          bulletPoints: [
                            "Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.",
                            "Developed the Flutter mobile app and NestjS backend for scalability and security.",
                            "Delivered a unified digital solution under one roof.",
                          ],
                        ),
                        SizedBox(height: 15),

                        // PROJECTS SECTION
                        _buildSectionHeader("PROJECTS"),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Sendsorta",
                          type: "Complete Functional App",
                          description:
                              "SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-led resources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Griot Connects",
                          type: "Complete Functional App",
                          description:
                              "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access to meaningful digital content.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "CircleUp",
                          type: "Complete Functional App",
                          description:
                              "The JOBs platform connects students with employment opportunities while e employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full control and management",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "OnFekwa",
                          type: "Complete Functional App",
                          description:
                              "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intuitive user experiences. The app is set to launch soon, bringing local discovery to users in France.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Hikary",
                          type: "Complete Functional App",
                          description:
                              "Hikary is a smart vehicle management app that helps users track current,past, and future maintenance schedules. it allows monitoring of vehicle condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smooth functionality and a user-friendly experience.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Yobbalema",
                          type: "Complete Functional App",
                          description:
                              "Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an Ionic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and iOS platforms.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Mutaqi Quran App",
                          type: "Complete Functional App",
                          description:
                              "Mutagi Quran App is a digital Quran application serving a large and growing community of users. it provides easy access to the Holy Quran with features that enhance the reading and learning experience. I worked in React Native o manage and handle the core business logic of the mobile app.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Bissi Player",
                          type: "Complete Functional App",
                          description:
                              "Bissi Player is an Africa-based streaming app that allows users to watch, movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as the CTO, leading development and overseeing the end-to-end implementation",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Kamaee",
                          type: "Complete Functional App",
                          description:
                              "Kamaee is a local Pakistani online marketplace app, inspired by platforms like for drivers to monitor routes and Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "WirdBook",
                          type: "Complete Functional App",
                          description:
                              "The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "WeTeachs",
                          type: "Complete Functional App",
                          description:
                              "Sign up and earn by sharing your knowledge-any skill you've learned could help someone in need. If you're stuck and can't solve a problem, hire an expert for quick, professional guidance to get you on the right path.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Nubes App",
                          type: "Complete Functional App",
                          description:
                              "A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, global coverage, and easy activation for travelers and professionals.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "OnPlo",
                          type: "Complete Functional App",
                          description:
                              "OnPlo is a digital ecosystem designed to keep user data and activities secure under one platform. It brings together chat, storage, jobs, accounts, and payments all in one roof. I am working as a Senior Flutter Developer and Backend NestJS Developer, building a seamless and secure experience.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Hp Appen Production",
                          type: "Complete Functional App",
                          description:
                              "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "United Proposal",
                          type: "Full Stack (Frontend+Backend)",
                          description:
                              "United Proposal is an online matchmaking platform facilitating the search for ideal life partners while also offering features like discovering wedding venues and related services. The comprehensive app includes an admin panel developed in Flutter web for efficient management and control.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "PricePro",
                          type: "Specific Sections",
                          description:
                              "Application to manage menus of different branches of restaurant. Copy/Move items across branches and set different rates.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Umazing",
                          type: "Complete Functional App",
                          description:
                              "Umazing is a feature-rich eCommerce app built to provide users with a seamless online shopping experience. It offers product browsing, secure payments, and smooth order management within one platform. I worked as a Senior Flutter Developer at Umazing, focusing on building a high- performing and user-friendly app.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Visual Fraction Calculator",
                          type: "Complete Functional App",
                          description:
                              "Visual Fraction Calculator is a mobile app designed to make fraction calculations easy and accessible on the go. It was developed for both Android and iOS platforms, providing a simple yet powerful tool for students and professionals. I contributed to building and refining the app to deliver accurate and user-friendly functionality.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Rafeal",
                          type: "Complete Functional App",
                          description:
                              "Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "PizzaPlay",
                          type: "Complete Functional App",
                          description:
                              "PizzaPlay is an Italian app that merges pizza delivery with fun in-app games for customers. I worked as a Flutter and FlutterFlow Developer, integrating dynamic games and improving delivery management.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "FAMS",
                          type: "Complete Functional App",
                          description:
                              "FAMS is a live tracking app built for drivers to monitor routes and performance. I worked as a Flutter Developer, fixing major bugs and improving the real-time tracking features.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "BargainEx",
                          type: "Complete Functional App",
                          description:
                              "Bargain Exchange is your ultimate platform for buying and selling, offering a diverse range of categories from electronics to fashion and collectibles.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Salamy",
                          type: "Specific Sections",
                          description:
                              "Discover the ultimate Islamic app for Quran reading, Islamic quotes, and social networking.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "ohReady",
                          type: "Complete Functional App",
                          description:
                              "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "IQRA Quran App",
                          type: "Complete Functional App",
                          description:
                              "IQRA is a Quran app offering features like Quranic content, prayer times, tasbeeh, and information on names of Allah and Prophet Muhammad (PBUH). Designed for offline use, it provides a comprehensive resource for users seeking Quranic guidance and Islamic practices.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Reverse Disease",
                          type: "Full Stack (Frontend+Backend)",
                          description:
                              "Reverse Disease is a health tracking app that monitors fasting, steps, weight, and more, providing a comprehensive tool for users aiming to improve their overall well-being.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Amici",
                          type: "Specific Sections",
                          description:
                              "Amici App is designed to streamline the process of booking a chef for entire days to cater to your culinary needs at home.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "MyCash",
                          type: "Complete Functional App",
                          description:
                              "MyCash is a no-interest loan application designed to provide easy and compassionate financial assistance to users in need, offering a user-friendly",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Flavourz Restaurant",
                          type: "Complete Functional App",
                          description:
                              "Flavourz is a dedicated food application tailored for a specific restaurant, offering a seamless and specialized platform for customers to explore.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Hp Appen",
                          type: "Complete Functional App",
                          description:
                              "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "InstaCalm Anxiety",
                          type: "Complete Functional App",
                          description:
                              "InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist employs 30+ Cognitive Behavioural Hypnotherapy Sessions for instant anxiety relief.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Funky",
                          type: "Full Stack (Frontend+Backend)",
                          description:
                              "Funky is a multifaceted social media application offering modes for creators,kids, and advertisers to engage and earn",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "Roshi Career",
                          type: "Complete Functional App",
                          description:
                              "Roshi is a specialized career app akin to Linkedin, tailored for recruiters and job seekers, featuring a built-in CV generator for streamlined professional profile creation.",
                        ),
                        SizedBox(height: 15),

                        _buildProjectkItem(
                          title: "EkCabFare",
                          type: "Full Stack (Frontend+Backend)",
                          description:
                              "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
                        ),
                        SizedBox(height: 15),

                        // EDUCATION AND QUALIFICATIONS
                        _buildSectionkHeader("EDUCATION AND QUALIFICATIONS"),
                        SizedBox(height: 15),

                        _buildEducationkItem(
                          degree: "Bachelors in Information Technology",
                          institution: "University of Punjab Lahore",
                          period: "2019 - 2023",
                          details:
                              "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                        ),
                        SizedBox(height: 15),

                        _buildEducationkItem(
                          degree: "FSc Pre-Engineering",
                          institution: "Islamia College, Lahore",
                          period: "2016 - 2019",
                          details:
                              "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                        ),
                        SizedBox(height: 15),

                        _buildEducationkItem(
                          degree: "Matric",
                          institution: "Islamia High School, Lahore",
                          period: "2014 - 2016",
                          details:
                              "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                        ),
                        SizedBox(height: 20),

                        // SKILLS & STRENGTHS
                        _buildSectionkHeader("SKILLS & STRENGTHS"),
                        SizedBox(height: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSkillkBullet(
                              "Flutter & Dart - Cross-Platform Development, iOS & Android",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "Firebase Suite - Auth, Firestore, Storage, Cloud Functions, Messaging",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "Backend Development - Node.js, Laravel, REST, GraphQL, Express.js",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "State Management - Provider, Riverpod, BLoC, GetX, Cubit",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "DevOps & Deployment - CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "Al & ML Integration - TensorFlow Lite, Firebase ML Kit, OpenAI APIs",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "Databases - MySQL, PostgreSQL, MongoDB, SQLite",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "Version Control - Git, GitHub, GitLab, Bitbucket",
                            ),
                            SizedBox(height: 2),
                            _buildSkillkBullet(
                              "Project Tools - Jira, Trello, ClickUp, Agile/Scrum",
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // AWARDS
                        _buildSectionkHeader("AWARDS"),
                        SizedBox(height: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAwardkItem("Thining Rights", "2007"),
                            SizedBox(height: 2),
                            _buildAwardkItem("Chairman's", "2006"),
                          ],
                        ),
                        SizedBox(height: 20),

                        // HOBBIES
                        _buildSectionHeader("HOBBIES"),
                        SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildHobbykItem("Boxing"),
                            _buildHobbykItem("Running"),
                            _buildHobbykItem("Surfing"),
                          ],
                        ),
                        SizedBox(height: 20),

                        // CERTIFICATIONS
                        _buildSectionHeader("CERTIFICATIONS"),
                        SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildCertificationkItem("Google Analytics"),
                            _buildCertificationkItem("Google Adwords"),
                          ],
                        ),
                        SizedBox(height: 20),

                        // LANGUAGES
                        _buildSectionHeader("LANGUAGES"),
                        SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildLanguagekItem("Urdu"),
                            _buildLanguagekItem("English"),
                            _buildLanguagekItem("Hindi"),
                          ],
                        ),
                      ],
                    ),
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
                                color: _getTemplatekColor(10).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _getTemplatekColor(
                                    10,
                                  ).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Compact',
                                style: TextStyle(
                                  color: _getTemplatekColor(10),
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
                          'Compact Professional',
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
                          'Compact resume layout with blue accent theme, designed for comprehensive information presentation',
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
                  _buildCustomizekButton(10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionkHeader(String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "$title ",
          style: GoogleFonts.openSans(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25669C),
          ),
        ),
        Expanded(child: Container(height: 1, color: Color(0xFF25669C))),
      ],
    );
  }

  Widget _buildContactkItem({
    required Color iconColor,
    required String text,
    required Color textColor,
  }) {
    return Row(
      children: [
        Container(
          height: 5,
          width: 5,
          decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle),
        ),
        SizedBox(width: 2),
        Text(
          text,
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildExperiencekItem({
    required String title,
    required String period,
    required String company,
    required List<String> bulletPoints,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.openSans(
                        fontSize: 7,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    period,
                    style: GoogleFonts.openSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Text(
                company,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
              ...bulletPoints
                  .map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(top: 2),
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
                              point,
                              style: GoogleFonts.openSans(
                                fontSize: 7,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  ,
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProjectkItem({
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

  Widget _buildEducationkItem({
    required String degree,
    required String institution,
    required String period,
    required String details,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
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
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2),
              Text(
                details,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Text(
          period,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildSkillkBullet(String text) {
    return Row(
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
            text,
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAwardkItem(String award, String year) {
    return Row(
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
        Text(
          award,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
        Expanded(
          child: Text(
            " - $year",
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }

  Widget _buildHobbykItem(String hobby) {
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
        SizedBox(width: 2),
        Text(
          hobby,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildCertificationkItem(String certification) {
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
        SizedBox(width: 2),
        Text(
          certification,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildLanguagekItem(String language) {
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
        SizedBox(width: 2),
        Text(
          language,
          style: GoogleFonts.openSans(fontSize: 7, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildCustomizekButton(int templateId) {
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

  Color _getTemplatekColor(int templateId) {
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
        return Color(0xffEFEBF6);
      case 10:
        return Color(0xFF25669C); // Blue theme for template 10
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
