import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Card9Preview extends StatelessWidget {
  const Card9Preview({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Row(
        children: [
          Container(
            width: 30,
            color: Color(0xff434A54),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 10, top: 20, right: 30, bottom: 20),
              child: SingleChildScrollView(
                child: Container(
                  width: 520,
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Personal Details",
                                style: GoogleFonts.openSans(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Divider(color: Colors.grey[400]),
                          SizedBox(height: 5),
                          _buildPersonalDetailRow("Name", "Arham Sarwar"),
                          _buildPersonalDetailRow("Address", "Punjab, Pakistan"),
                          _buildPersonalDetailRow("Phone number", "+92 300 0000000"),
                          _buildPersonalDetailRow("Email address", "arhamsarwar@gmail.com"),
                          _buildPersonalDetailRow("Driving license", "B, AM, A"),
                        ],
                      ),
                      SizedBox(height: 15),

                      // Profile Section
                      _buildSection(
                        title: "Profile",
                        child: Text(
                          "Senior Flutter Developer with 6+ years of experience in mobile app development, backend integration, and cloud deployment. Skilled in Flutter, Firebase, CI/CD, and DevOps, with expertise in backend systems and Al solutions.Passionate about building scalable, high-quality applications that drive innovation.",
                          style: GoogleFonts.openSans(
                            fontSize: 7,
                            color: Colors.grey[700],
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      SizedBox(height: 15),

                      // Work Experience Section
                      _buildSection(
                        title: "Work Experience",
                        child: Column(
                          children: [
                            _buildJobExperience(
                              title: "Full Stack Developer (Flutter + Backend + Deployments) [Promoted]",
                              period: "Sept 2023 - Jan 2025",
                              company: "SecureHops | www.securehops.com",
                              responsibilities: [
                                "Developed cross-platform mobile apps using Flutter and Firebase.",
                                "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                                "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                                "Promoted for delivering high-quality solutions and mentoring junior developers.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Team Lead (Flutter + Backend) [Promoted]",
                              period: "Jan 2023 - Jan 2025",
                              company: "SecureHops | www.securehops.com",
                              responsibilities: [
                                "Developed cross-platform mobile apps using Flutter and Firebase.",
                                "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                                "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                                "Content marketing en content management",
                                "Promoted for delivering high-quality solutions and mentoring junior developers.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Senior Flutter Developer + Backend [Promoted]",
                              period: "July 2022 - Jan 2025",
                              company: "SecureHops | www.securehops.com",
                              responsibilities: [
                                "Developed cross-platform mobile apps using Flutter and Firebase.",
                                "Integrated and developed backend APIs (Node.js, Laravel, GraphQL) for scalable applications.",
                                "Implemented CI/CD pipelines and cloud deployments (AWS/GCP).",
                                "Promoted for delivering high-quality solutions and mentoring junior developers.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Flutter Developer",
                              period: "April 2024 - Sept 2025",
                              company: "TYDIUP LIMITED",
                              responsibilities: [
                                "Designed and developed a mobile app to connect customers with on-demand cleaning services across the UK.",
                                "Implemented user-friendly booking, scheduling, and service management features.",
                                "Built secure payment and customer profile modules to streamline the service process.",
                                "On-site SEO research and writing optimalisation rapports",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Flutter Developer",
                              period: "Mar 2019 - Jan 2025",
                              company: "Salamgram.inc",
                              responsibilities: [
                                "As a Flutter Developer, Contributing to the success of Salamly: Muslim Daily App a comprehensive app for Muslimes with 50K + download",
                                "Developed features for daily daily prayers, Quran and Islamic tools to enhance user engagement",
                                "Played a key role in achieving over 50,000 downloads through optimized performance and user-focused updates",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Flutter Developer",
                              period: "April 2020 - Sept 2022",
                              company: "Fiverr | Upwork",
                              responsibilities: [
                                "Worked as a Freelance Flutter Developer on Fiverr, Upwork delivering high quality flutter and backend solutions.",
                                "Completed diverse projects with a focus on mobile apps, APIs, and scalable backend systems",
                                "Maintained a Strong reputation through timely delivery, attention to detail, and excellent client communication",
                                "Helped clients achieve their goals with tailored, innovative solutions",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Flutter Developer",
                              period: "Sept 2024 - Dec 2024",
                              company: "Sendsorta",
                              responsibilities: [
                                "Delivered high-quality solutions with strong technical expertise, ensuring tasks of any size were completed efficiently.",
                                "Applied leadership skills to manage projects holistically and drive team success.",
                                "Contributed proactively by suggesting innovative ideas beyond assigned tickets",
                                "Recognized for being a reliable asset to teams and projects in Flutter/FlutterFlow development.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Flutter Developer",
                              period: "Dec 2024 - Present",
                              company: "WeTeach",
                              responsibilities: [
                                "Developed and launched an app with 5K+ downloads and a 12+ content rating.",
                                "Built a platform enabling users to sign up and earn by sharing their knowledge and skills.",
                                "Integrated features for learners to hire experts for quick professional guidance.",
                                "Designed solutions that help users solve problems efficiently and gain the right direction.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "CTO & Flutter Developer",
                              period: "",
                              company: "Harry Clark",
                              responsibilities: [
                                "Currently working as a CTO & Senior Flutter Developer for an Islamic App, Wirdbook, with over 10,000 downloads",
                                "Built and maintained core features using Flutter and APIs, improving load times 70% and boosting user retention",
                                "Focused on delivering a spiritually enriching experience with design and innovative features",
                                "Achieved 10K+ downloads through robust performance, user engagement and continuous updates",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "CTO & FlutterFlow Developer",
                              period: "",
                              company: "Griot Connects",
                              responsibilities: [
                                "Developed a mobile app for users to buy and sell eBooks online.",
                                "Implemented secure authentication, payment integration, and digital library management.",
                                "Enabled easy upload, search, and purchase of eBooks with a smooth user experience.",
                                "Built a scalable FlutterFlow-based solution to support growing user and content needs.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "CTO & Flutter Developer",
                              period: "",
                              company: "IQRA QURAN APP",
                              responsibilities: [
                                "Led the development of the IQRA Quran App, providing offline access to the Holy Quran.",
                                "Directed the technical strategy and architecture to ensure scalability, security, and smooth user experience.",
                                "Focused on ease of use, designing an intuitive interface for seamless navigation of Surahs and Juz.",
                                "Oversaw end-to-end development, ensuring the app met high performance and accessibility standards.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "CTO & Flutter Developer",
                              period: "",
                              company: "JoinCircleUp",
                              responsibilities: [
                                "Developed a Flutter mobile app for students to find jobs.",
                                "Built Flutter web panels for employers to post jobs and admins to manage features.",
                                "Managed the end-to-end development and deployment of the platform.",
                                "On-site SEO research and writing optimalisation rapports",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Senior Flutter & Backend Developer",
                              period: "",
                              company: "OnPlo",
                              responsibilities: [
                                "Built a secure all-in-one platform with chat, storage, jobs, accounts, and payments.",
                                "Developed the Flutter mobile app and NestJS backend for scalability and security.",
                                "Delivered a unified digital solution under one roof.",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Senior Flutter Developer",
                              period: "",
                              company: "OnPlo",
                              responsibilities: [
                                "Developed the Umazing eCommerce app with seamless product browsing and purchasing features.",
                                "Built a scalable Flutter solution ensuring smooth UI/UX and secure transactions.",
                                "Contributed to the end-to-end development and deployment of the app.",
                                "On-site SEO research and writing optimalisation rapports",
                              ],
                            ),
                            SizedBox(height: 10),
                            _buildJobExperience(
                              title: "Senior Flutter Developer",
                              period: "",
                              company: "NubesSIM",
                              responsibilities: [
                                "Developed the Nubes app for online eSIM purchase and global usage.",
                                "Implemented secure transactions, account management, and eSIM activation features.",
                                "Delivered a reliable Flutter solution enabling worldwide connectivity.",
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Education Section
                      _buildSection(
                        title: "Education and Qualifications",
                        child: Column(
                          children: [
                            _buildEducationItem(
                              degree: "Bachelors in Information Technology",
                              institution: "University of Punjab Lahore",
                              description: "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                              period: "2019 - 2023",
                            ),
                            SizedBox(height: 10),
                            _buildEducationItem(
                              degree: "FSc Pre-Engineering",
                              institution: "Islamia College, Lahore",
                              description: "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                              period: "2016 - 2019",
                            ),
                            SizedBox(height: 10),
                            _buildEducationItem(
                              degree: "Matric",
                              institution: "Islamia High School, Lahore",
                              description: "BSc Computer Science and Software Engineering with Industrial year. Predicted 2:1. Modules include object oriented programming, mobile applications, Al and systems development.",
                              period: "2014 - 2016",
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Projects Section
                      _buildSection(
                        title: "Projects",
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildProjectItem(
                              title: "Sendsorta",
                              type: "Complete Functional App",
                              description: "SENDSORTA is a dedicated parent-carer app that provides personalized guidance, 24/7 support, and expert-ledresources for raising children with special needs.It empowers families with tools to manage education, care,and development in an accessible and holistic way.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Griot Connects",
                              type: "Complete Functional App",
                              description: "Griot Connects is an online platform to sell and purchase eBooks with ease, bringing authors and readers together in one place. It empowers storytellers to share their works globally while giving readers instant access tomeaningful digital content.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "CircleUp",
                              type: "Complete Functional App",
                              description: "The JOBs platform connects students with employment opportunities while e employers to post jobs easily. Built with Flutter, it features a mobile app for students and a web-based panel for employees and admins with full contrel and management",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "OnFekwa",
                              type: "Complete Functional App",
                              description: "OnFekwa is a French mobile app designed to help users discover the best nearby places based on their current location. I contributed as a Senior FlutterFlow Developer, focusing on building smooth and intultive user experiences. The app is set to launch soon, bringing local discovery to users in France.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Hikary",
                              type: "Complete Functional App",
                              description: "Hikary is a smart vehicle management app that helps users track current,past, and future maintenance schedules. it allows monitoring of wehkcie condition, mileage, and overall performance from a single platform. I worked as a Senior Flutter Developer, ensuring smocth functionality and a user-friendly experience.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Yobbalema",
                              type: "Complete Functional App",
                              description: "Yobbalema is an online driving app that connects customers with drivers for convenient rides. I worked as an lonic Developer (Capacitor), focusing on fixing critical issues and ensuring smooth functionality. The app is available on both Android and 105 platforms,",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Mutaqi Quran App",
                              type: "Complete Functional App",
                              description: "Mutagi Quran App is a digital Quran application serving a large and growing community of users. it provides easy access to the Holy Quran with features that enhance the reading and learning experience. I worked in React Native o manage and handle the core business logic of the mobile app.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Bissi Player",
                              type: "Complete Functional App",
                              description: "Bissi Player is an Africa-based streaming app that allows users to watch movies and news online using IPTV APIs. The app was built with both Pro and Lite versions to cater to different user needs. I worked as the CTO, leading development and overseeing the end-to-end implementaticon",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Kamaee",
                              type: "Complete Functional App",
                              description: "Kamaee is a local Pakistani online marketplace app, inspired by platforms like for drivers to monitor routes and Fiverr, where users can offer and hire services. It enables freelancers and clients to connect easily within the local ecosystem. I worked in React Native to manage and implement the business logic of the application.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "WirdBook",
                              type: "Complete Functional App",
                              description: "The Wird Book is a spiritual guide of daily litanies rooted in Prophetic traditions, compiled by Shaykh Hazem Abughazaleh. It serves as an accessible path for seekers of God, inspired by the teachings of Imam Abulhasan Al-Shadhili.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "WeTeachs",
                              type: "Complete Functional App",
                              description: "Sign up and earn by sharing your knowledge-any skill you've learned could help someone in need. If you're stuck and can't solve a problem, hire an expert for quick, professional guidance to get you on the right path.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Nubes App",
                              type: "Complete Functional App",
                              description: "A seamless platform to purchase eSIMs online and use them worldwide without the hassle of physical SIM cards. It offers instant connectivity, global coverage, and easy activation for travelers and professionals.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "OnPlo",
                              type: "Complete Functional App",
                              description: "OnPlo is a digital ecosystem designed to keep user data and activities secure under one platform. It brings together chat, storage, jobs, accounts, and payments all in one roof. I am working as a Senior Flutter Developer and Backend NestJS Developer, building a seamless and secure experience.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Umazing",
                              type: "Complete Functional App",
                              description: "Umazing is a feature-rich eCommerce app built to provide users with a seamless online shopping experience. It offers product browsing, secure payments, and smooth order management within one platform. I worked as a Senior Flutter Developer at Umazing, focusing on building a high- performing and user-friendly app.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Visual Fraction Calculator",
                              type: "Complete Functional App",
                              description: "Visual Fraction Calculator is a mobile app designed to make fraction calculations easy and accessible on the go. It was developed for both Android and iOS platforms, providing a simple yet powerful tool for students and professionals. I contributed to building and refining the app to deliver accurate and user-friendly functionality.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Rafeal",
                              type: "Complete Functional App",
                              description: "Rafeal is a mobile app developed for small organizations to streamline business formula calculations. It helps users analyze data and predict potential correlations for smarter decision-making. The app is designed to be efficient, accurate, and user-friendly for professional use.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "PizzaPlay",
                              type: "Complete Functional App",
                              description: "PizzaPlay is an Italian app that merges pizza delivery with fun in-app games for customers. I worked as a Flutter and FlutterFlow Developer, integrating dynamic games and improving delivery management.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "FAMS",
                              type: "Complete Functional App",
                              description: "FAMS is a live tracking app built for drivers to monitor routes and performance. I worked as a Flutter Developer, fixing major bugs and improving the real-time tracking features.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "BargainEx",
                              type: "Complete Functional App",
                              description: "Bargain Exchange is your ultimate platform for buying and selling, offering a diverse range of categories from electronics to fashion and collectibles.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Salamy",
                              type: "Specific Sections",
                              description: "Discover the ultimate Islamic app for Quran reading, Islamic quotes, and social networking.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "ohReady",
                              type: "Complete Functional App",
                              description: "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "IQRA Quran App",
                              type: "Complete Functional App",
                              description: "IQRA is a Quran app offering features like Quranic content, prayer times, tasbeeh, and information on names of Allah and Prophet Muhammad (PBUH). Designed for offline use, it provides a comprehensive resource for users seeking Quranic guidance and Islamic practices.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Reverse Disease",
                              type: "Full Stack (Frontend+Backend)",
                              description: "Reverse Disease is a health tracking app that monitors fasting, steps, weight, and more, providing a comprehensive tool for users aiming to improve their overall well-being.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Amici",
                              type: "Specific Sections",
                              description: "Amici App is designed to streamline the process of booking a chef for entire days to cater to your culinary needs at home.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "InstaCalm Anxiety",
                              type: "Complete Functional App",
                              description: "InstaCalm Anxiety Treatment app, developed by a top U.S. anxiety therapist employs 30+ Cognitive Behavioural Hypnotherapy Sessions for instant anxiety relief. Easy and accessible on the go.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Funky",
                              type: "Full Stack (Frontend+Backend)",
                              description: "Funky is a multifaceted social media application offering modes for creators,kids, and advertisers to engage and earn",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Roshi Career",
                              type: "Complete Functional App",
                              description: "Roshi is a specialized career app akin to Linkedin, tailored for recruiters and job seekers, featuring a built-in CV generator for streamlined professional profile creation.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "ohReady Admin",
                              type: "Complete Functional App",
                              description: "With Oh Ready you can order food from your mobile phone in your town. OhReady will delivery your food at your door step.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Fittech",
                              type: "Complete Functional App",
                              description: "Fittech App, designed for gyms and Spanish speakers, is a fitness-oriented application facilitating daily fitness tracking. Tailored to enhance the workout experience, it integrates seamlessly with a focus on Spanish-language users.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Ping",
                              type: "Complete Functional App",
                              description: "Ping, a dynamic social media app, facilitates local connections with features like nearby contacts, friend connections, news feeds, and posts.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "AirHomeRestaurant",
                              type: "Complete Functional App",
                              description: "AirHomeRestaurant is a specialized application catering to a specific restaurant, featuring a dual interface for sellers and buyers, akin to platforms like FoodPanda, It streamlines the process, showcasing a comprehensive list of food items for a seamless dining experience.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Certainli.se",
                              type: "Complete Functional App",
                              description: "Certainli, born from a deep comprehension of modern challenges in product compliance, is driven by a team with extensive expertise in product development, electronics design, B2B software, and compliance. Co-founded by Hidden Dreams, a Swedish venture builder renowned for innovative software solutions, Certainli is dedicated to simplifying electronic product compliance, with a specific emphasis on supplier documentation. The certain.se portfolio website provides a glimpse into Certainli's commitment to addressing these industry challenges.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Certainli",
                              type: "Full Stack (Frontend+Backend)",
                              description: "Certainli is a robust platform specializing in scraping electronic components interaction and certificates from diverse sources, presenting the information in an organized manner. Employing MicroServices architecture powered by Docker, Certainli ensures efficient and scalable data handling for a seamless user experience.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "FemClinic",
                              type: "Deployment + Web Security",
                              description: "Revolutionizing women's health with HarmonyHealth, a modern E-doctor platform seamlessly integrating conventional medicine and alternative healthcare for holistic well-being and hormonal health understanding.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Globe",
                              type: "Three JS Implementation",
                              description: "A Globe is a unique website where each user interaction results in a dot on a Three.js globe, creating a visual representation. As 1 million unique IP users engage, the globe illuminates, symbolizing the collective impact of global interaction.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Globe Deployment",
                              type: "",
                              description: "A Globe is a unique website where each user interaction results in a dot on a Three.js globe, creating a visual representation. As 1 million unique IP users engage, the globe illuminates, symbolizing the collective impact of global interaction.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Hp Appen",
                              type: "",
                              description: "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Hp Appen Production",
                              type: "",
                              description: "Hpappen, a Swedish-based MCQ website, is your go-to platform for efficient slaybus preparation, offering a streamlined and comprehensive approach to mastering multiple-choice questions",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "United Proposal",
                              type: "Full Stack (Frontend+Backend)",
                              description: "United Proposal is an online matchmaking platform facilitating the search for ideal life partners while also offering features like discovering wedding venues and related services. The comprehensive app includes an admin panel developed in Flutter web for efficient management and control.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "PricePro",
                              type: "Specific Sections",
                              description: "Application to manage menus of different branches of restaurant. Copy/Move items across branches and set different rates.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "MyCash",
                              type: "Complete Functional App",
                              description: "MyCash is a no-interest loan application designed to provide easy and compassionate financial assistance to users in need, offering a user-friendly",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Flavourz Restaurant",
                              type: "Complete Functional App",
                              description: "Flavourz is a dedicated food application tailored for a specific restaurant, offering a seamless and specialized platform for customers to explore.",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "Tritt",
                              type: "Complete Functional App",
                              description: "Tritt is a FlutterFlow app resembling TrueCaller, with features such as SMS fetching and storage to Firestore, as well as Agora chat and call functionalities",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "LockSmith Guru",
                              type: "Complete Functional App",
                              description: "Locksmith Guru is a specialized app designed for resolving various types of locks in Dubai, including those on cars, doors, and more",
                            ),
                            SizedBox(height: 10),
                            _buildProjectItem(
                              title: "EkCabFare",
                              type: "Full Stack (Frontend+Backend)",
                              description: "This app displays and compares fares between Uber, Careem, and Ola cabs,utilizing scraping techniques to showcase real-time pricing information. Built on Flutter, it provides users with a convenient way to make informed choices for their rides based on fare comparisons.",
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Skills Section
                      _buildSection(
                        title: "Skills",
                        child: Column(
                          children: [
                            _buildSkillItem("Flutter & Dart - Cross-Platform Development, iOS & Android"),
                            _buildSkillItem("Firebase Suite - Auth, Firestore, Storage, Cloud Functions, Messaging"),
                            _buildSkillItem("Backend Development - Node.js, Laravel, REST, GraphQL, Express.js"),
                            _buildSkillItem("State Management - Provider, Riverpod, BLoC, GetX, Cubit"),
                            _buildSkillItem("DevOps & Deployment - CI/CD, Docker, Kubernetes, GitHub Actions, Bitbucket Pipelines."),
                            _buildSkillItem("Al & ML Integration - TensorFlow Lite, Firebase ML Kit, OpenAI APIs"),
                            _buildSkillItem("Databases - MySQL, PostgreSQL, MongoDB, SQLite"),
                            _buildSkillItem("Version Control - Git, GitHub, GitLab, Bitbucket"),
                            _buildSkillItem("Project Tools - Jira, Trello, ClickUp, Agile/Scrum"),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Awards Section
                      _buildSection(
                        title: "AWARDS",
                        child: Column(
                          children: [
                            _buildAwardItem("Thining Rights", "2007"),
                            _buildAwardItem("Chairman's", "2006"),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Hobbies Section (Languages)
                      _buildSection(
                        title: "HOBBIES",
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildHobbyItem("Urdu"),
                            _buildHobbyItem("English"),
                            _buildHobbyItem("Hindi"),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Certifications Section
                      _buildSection(
                        title: "CERTIFICATIONS",
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildCertificationItem("Google Analytics"),
                            _buildCertificationItem("Google Adwards"),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      // Languages Section
                      _buildSection(
                        title: "LANGUAGES",
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildLanguageItem("Boxing"),
                            _buildLanguageItem("Running"),
                            _buildLanguageItem("Surfing"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.openSans(
              fontSize: 7,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(width: label == "Name" ? 80 : label == "Address" ? 72 : label == "Phone number" ? 48 : label == "Email address" ? 52 : 50),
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

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: GoogleFonts.openSans(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Divider(color: Colors.grey[400]),
        SizedBox(height: 5),
        child,
      ],
    );
  }

  Widget _buildJobExperience({
    required String title,
    required String period,
    required String company,
    required List<String> responsibilities,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
            ),
            if (period.isNotEmpty)
              Text(
                period,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  color: Colors.grey[700],
                ),
              ),
          ],
        ),
        SizedBox(height: 2),
        Text(
          company,
          style: GoogleFonts.openSans(
            fontSize: 7,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 2),
        ...responsibilities.map((resp) => _buildBulletPoint(resp)).toList(),
      ],
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 3,
            margin: EdgeInsets.only(top: 4, right: 5),
            decoration: BoxDecoration(
              color: Colors.grey[700],
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.openSans(
                fontSize: 7,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationItem({
    required String degree,
    required String institution,
    required String description,
    required String period,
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
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 2),
              Text(
                institution,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 2),
              Text(
                description,
                style: GoogleFonts.openSans(
                  fontSize: 7,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
        Text(
          period,
          style: GoogleFonts.openSans(
            fontSize: 7,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildProjectItem({
    required String title,
    required String type,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.openSans(
            fontSize: 7,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        if (type.isNotEmpty) ...[
          SizedBox(height: 2),
          Text(
            type,
            style: GoogleFonts.openSans(
              fontSize: 7,
              fontStyle: FontStyle.italic,
              color: Colors.grey[700],
            ),
          ),
        ],
        SizedBox(height: 2),
        Text(
          description,
          style: GoogleFonts.openSans(
            fontSize: 7,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildSkillItem(String skill) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 3,
            margin: EdgeInsets.only(top: 4, right: 5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[700],
            ),
          ),
          Expanded(
            child: Text(
              skill,
              style: GoogleFonts.openSans(
                fontSize: 7,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAwardItem(String award, String year) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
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
            style: GoogleFonts.openSans(
              fontSize: 7,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHobbyItem(String hobby) {
    return Row(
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
    );
  }

  Widget _buildCertificationItem(String certification) {
    return Row(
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
          certification,
          style: GoogleFonts.openSans(
            fontSize: 7,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageItem(String language) {
    return Row(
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
    );
  }
}