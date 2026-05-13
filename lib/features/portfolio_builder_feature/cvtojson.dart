// import 'dart:convert';
// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:http/http.dart' as http;
// import 'package:latest/views/portfolio_builder_feature/portfolio_design.dart';
// import 'package:syncfusion_flutter_pdf/pdf.dart';

// class CVToJSONPage extends StatefulWidget {
//   const CVToJSONPage({super.key});

//   @override
//   State<CVToJSONPage> createState() => _CVToJSONPageState();
// }

// class _CVToJSONPageState extends State<CVToJSONPage> {
//   final String apiKey = "AIzaSyAVjLpjWpsUyt_iDAd4bdjKSj39dOuhZUY";
//   bool isLoading = false;
//   String? errorMessage;

//   List<Map<String, dynamic>> allJsonData = [];

//   Future<String> extractTextFromPdf(File? file, Uint8List? fileBytes) async {
//     PdfDocument document;

//     if (kIsWeb) {
//       document = PdfDocument(inputBytes: fileBytes!);
//     } else {
//       final bytes = await file!.readAsBytes();
//       document = PdfDocument(inputBytes: bytes);
//     }

//     String fullText = PdfTextExtractor(document).extractText();
//     document.dispose();
//     return fullText;
//   }

//   Future<Map<String, dynamic>> convertToJson(String cvText) async {
//     final url = Uri.parse(
//       "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey",
//     );

//     final prompt =
//         """
// I have education institute names in my CV. For each institute, suggest professional network connections - other institutes in similar domains, better ranking alternatives, or industry partners. Return JSON array with: original_institute, network_suggestions (array of 3-5 names), relationship_type, and why they're relevant for career networking.
// Convert the following CV text into a structured JSON with clear keys:
// {
//   "common": {
//     "name": "Fiza Noor",
//     "prefix": "I'm",
//     "profession": "Flutter Developer",
//     "profile_image1": "assets/fiza1.png",
//     "profile_image2": "assets/fiza1.png",
//     "email": "fiza28320@gmail.com",
//     "phone": "+92 305-433-4454",
//     "location": "Lahore, Punjab, Pakistan",
//     "social_links": [
//       {
//         "platform": "GitHub",
//         "url": "https://github.com/fizanoor2005",
//         "icon": "assets/github.png"
//       },
//       {
//         "platform": "LinkedIn",
//         "url": "https://www.linkedin.com/in/fizanoor/",
//         "icon": "assets/linkedn1.png"
//       }
//     ]
//   },

//   "home_section": {
//     "greetings": "Hi!",
//     "intro_line": "",
//     "resume": {
//       "label": "Download Resume",
//       "url": "https://drive.google.com/file/d/1s7qm8xsnB2oVNFLlGNcNFZ669fEobLZ2/view?usp=drive_link"
//     }
//   },

//   "about_section": {
//     "title": { "icon": "person", "text_main": "About", "text_highlight": "Me" },
//      "experience":"",
//     "description": "I am a dedicated Flutter developer with a passion for building modern, high-quality mobile applications that deliver smooth performance and great user experiences. I enjoy turning ideas into functional products, solving complex problems, and continuously learning new technologies.",
//     "quote_line":"",
//    "contact": {
//       "email": "fiza28320@gmail.com",
//       "phone": "+92 305-433-4454",
//       "location": "Lahore, Punjab, Pakistan"
//     }
//   },

//   "skills_section": {
//     "title": { "icon": "laptop", "text_main": "Skills &", "text_highlight": "Course" },
//     "skills": [
//       { "name": "Flutter", "icon": "assets/flutter.png" },
//       { "name": "GitHub", "icon": "assets/github.png" },
//       { "name": "HTML5", "icon": "assets/html.png" },
//       { "name": "CSS3", "icon": "assets/css.png" },
//       { "name": "JavaScript", "icon": "assets/js.png" },
//       { "name": "Figma", "icon": "assets/figma.png" },
//       { "name": "Postman", "icon": "assets/post1.png" },
//       { "name": "Visual Studio", "icon": "assets/vs.png" },
//       { "name": "Git", "icon": "assets/git.png" }
//     ],
//     "side_image1": "assets/image1.png",
//     "side_image2": "assets/image1.png"
//   },

//   "education_section": {
//     "title": { "icon": "school", "text_main": "My", "text_highlight": "Education" },
//     "education_list": [
//       {
//         "level": "BSCS",
//         "years": "2022-2026",
//         "institution": "Lahore College for Women University",
//         "image": "assets/uni.jpeg"
//       },
//       {
//         "level": "ICS",
//         "years": "2020-2022",
//         "institution": "Govt. Graduate College for Women",
//         "image": "assets/college.png"
//       },
//       {
//         "level": "Matric",
//         "years": "2018-2020",
//         "institution": "Govt. Girls High School, Lahore",
//         "image": "assets/school.png"
//       }
//     ]
//   },

//   "projects_section": {
//     "title": { "icon": "laptop", "text_main": "Projects", "text_highlight": "Made" },
//     "projects": [
//       {
//         "name": "Weather Forecast",
//         "description": "A sleek and responsive weather app built with Flutter and Provider.",
//         "preview_url": "https://fizanoor2005.github.io/Weather_app-preview/",
//         "image": "assets/weather.png",
//         "technologies": ["Flutter", "Provider", "API"],
//         "github_url": "https://github.com/fizanoor2005/WeatherApp"
//       },
//       {
//         "name": "Lootlo",
//         "description": "A modern E-commerce application with categories, cart, and checkout flow.",
//         "preview_url": "https://fizanoor2005.github.io/Ecommercepreview/",
//         "image": "assets/lootlo.png",
//         "technologies": ["Flutter", "Provider", "UI/UX"],
//         "github_url": "https://github.com/fizanoor2005/Lootlo"
//       },
//       {
//         "name": "Xefag",
//         "description": "A modern responsive UI built using reusable widgets and MVC architecture.",
//         "preview_url": "https://fizanoor2005.github.io/Xefagpreview/",
//         "image": "assets/xefag.png",
//         "technologies": ["Flutter", "MVC", "Responsive Design"],
//         "github_url": "https://github.com/fizanoor2005/Xefag"
//       },
//       {
//         "name": "Noza",
//         "description": "An AI-powered chatbot using Flutter and Provider.",
//         "preview_url": "https://fizanoor2005.github.io/ChatbotAi-preview/",
//         "image": "assets/noza.png",
//         "technologies": ["Flutter", "Provider", "AI Chatbot"],
//         "github_url": "https://github.com/fizanoor2005/Noza"
//       }
//     ]
//   },

//   "experience": [
//     {
//       "company": "Devsinn Technologies",
//       "companyLogo": "assets/devsinn.png",
//       "companyWebsite": "https://www.devsinntechnologies.com/",
//       "role": "Flutter Developer",
//       "duration": "March 2025 - Present",
//       "description": "Developing cross-platform mobile apps using Flutter and Provider. Integrating APIs and building responsive UIs.",
//       "technologies_used": ["Flutter", "Provider", "REST APIs"]
//     }
//   ],

//   "contact_section": {
//     "title": "Get in Touch",
//     "icon": "headphones",
//     "form": {
//       "fields": [
//         { "type": "text", "name": "name", "placeholder": "Name", "icon": "person" },
//         { "type": "email", "name": "email", "placeholder": "Email", "icon": "email" },
//         { "type": "tel", "name": "phone", "placeholder": "Phone", "icon": "call" },
//         { "type": "textarea", "name": "message", "placeholder": "Message", "maxLines": 5 }
//       ],
//       "submitButton": { "text": "Submit"}
//     },
//     "image": "assets/login.jpg"
//   },

//   "footer": {
//     "quickLinks": [
//       { "label": "Home", "scrollTo": "home" },
//       { "label": "About", "scrollTo": "about" },
//       { "label": "Skills", "scrollTo": "skills" },
//       { "label": "Education", "scrollTo": "education" },
//       { "label": "Work", "scrollTo": "work" },
//       { "label": "Experience", "scrollTo": "experience" },
//       { "label": "Contact", "scrollTo": "contact" }
//     ],
//     "aboutText": {
//       "title": "Fiza's Portfolio",
//       "description": "Thank you for visiting my portfolio! I appreciate your time and interest."
//     },
//     "contactInfo": {
//       "phone": "+92 305-433-4454",
//       "email": "fiza28320@gmail.com",
//       "location": "Lahore, Pakistan-540000"
//     },
//     "socialLinks": [
//       { "platform": "GitHub", "url": "https://github.com/fizanoor2005", "icon": "assets/github.png" },
//       { "platform": "LinkedIn", "url": "https://www.linkedin.com/in/fizanoor/", "icon": "assets/linkedn1.png" }
//     ],
//     "bottomBar": {
//       "text": "Designed By Fiza Noor",
//       "icon":  "heart",
//       "link": "https://www.linkedin.com/in/fizanoor/"
//     }
//   }
// }

// CV text:
// $cvText
// """;

//     final response = await http.post(
//       url,
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({
//         "contents": [
//           {
//             "parts": [
//               {"text": prompt},
//             ],
//           },
//         ],
//       }),
//     );

//     print("Gemini API Response: ${response.body}");

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       if (data["candidates"] != null && data["candidates"].isNotEmpty) {
//         final text = data["candidates"][0]["content"]["parts"][0]["text"];
//         try {
//           return jsonDecode(text.replaceAll(RegExp(r"```json|```"), "").trim());
//         } catch (e) {
//           throw Exception(
//             "JSON parsing failed. Raw response: $text \nError: $e",
//           );
//         }
//       } else {
//         throw Exception("No candidates returned from Gemini API");
//       }
//     } else {
//       throw Exception("Gemini API Error: ${response.body}");
//     }
//   }

//   Future<void> pickAndConvertFile() async {
//     final result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//       withData: true,
//     );

//     if (result != null) {
//       setState(() {
//         isLoading = true;
//         errorMessage = null;
//       });

//       try {
//         File? file;
//         Uint8List? fileBytes;

//         if (kIsWeb) {
//           fileBytes = result.files.single.bytes;
//         } else {
//           file = File(result.files.single.path!);
//         }

//         final text = await extractTextFromPdf(file, fileBytes);
//         if (text.trim().isEmpty) {
//           throw Exception("PDF text is empty. Cannot process CV.");
//         }

//         final jsonResult = await convertToJson(text);
//         setState(() => allJsonData.add(jsonResult));
//       } catch (e) {
//         print("Error: $e");
//         setState(() => errorMessage = e.toString());
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text("Error: $e")));
//       } finally {
//         setState(() => isLoading = false);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("CV → JSON Converter"),
//         actions: [
//           if (allJsonData.isNotEmpty)
//             IconButton(
//               icon: const Icon(Icons.person),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => PortfolioDesign(cvData: allJsonData),
//                   ),
//                 );
//               },
//               tooltip: "View Portfolio",
//             ),
//         ],
//       ),
//       body:
//        Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton.icon(
//               icon: const Icon(Icons.upload_file),
//               label: const Text("Upload CV PDF"),
//               onPressed: pickAndConvertFile,
//             ),
//             const SizedBox(height: 20),
//             if (isLoading) const CircularProgressIndicator(),
//             if (errorMessage != null) ...[
//               Text(
//                 "Error: $errorMessage",
//                 style: const TextStyle(color: Colors.red),
//               ),
//               const SizedBox(height: 10),
//             ],
//             if (allJsonData.isNotEmpty)
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: allJsonData.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "CV ${index + 1}",
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           SingleChildScrollView(
//                             scrollDirection: Axis.vertical,
//                             child: Column(
//                               children: [
//                                 Text(
//                                   const JsonEncoder.withIndent(
//                                     '  ',
//                                   ).convert(allJsonData[index]),
//                                   style: const TextStyle(
//                                     fontFamily: 'monospace',
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:showskill/features/portfolio_builder_feature/portfolio_design.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
// Make sure this is your screen file

class PortfolioButton extends StatefulWidget {
  const PortfolioButton({super.key});

  @override
  State<PortfolioButton> createState() => _PortfolioButtonState();
}

class _PortfolioButtonState extends State<PortfolioButton> {
  // Show error dialog helper
  void showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text("OK")),
        ],
      ),
    );
  }

  bool isLoading = false;
  bool isgenerating = false;

  String? selectedFileName;
  Uint8List? selectedFileBytes;
  File? selectedFile;
  List<Map<String, dynamic>> allJsonData = [];

  String? _extractedText;

  // ------------------ Extract PDF text ------------------
  Future<String> extractTextFromPdf(File? file, Uint8List? fileBytes) async {
    PdfDocument document;

    if (kIsWeb) {
      if (fileBytes == null) throw Exception("No file bytes provided.");
      document = PdfDocument(inputBytes: fileBytes);
    } else {
      if (file == null) throw Exception("No file provided.");
      final bytes = await file.readAsBytes();
      document = PdfDocument(inputBytes: bytes);
    }

    final String text = PdfTextExtractor(document).extractText();
    document.dispose();
    return text;
  }

  // ------------------ Convert CV to JSON ------------------
  //   Future<Map<String, dynamic>> convertToJson(String cvText) async {
  //     final url = Uri.parse(
  //     final url = Uri.parse(
  //       "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey",
  //     );

  //     // final prompt = """ Convert the following CV text into a structured JSON.

  // final prompt =
  //         """
  // Convert the following CV text into a structured JSON with clear keys and make sure response should be same before return very important:
  // When I give you any CV text, you must return ONLY the following JSON template, filled with extracted information from the CV.
  // Do NOT add anything extra.
  // Do NOT create new fields.
  // Do NOT remove any existing fields.
  // Do NOT mix sections (About ≠ Experience ≠ Education ≠ Contact).
  // Do NOT merge information incorrectly.
  // do not miss any experience,skills,about description,education,work,url
  // do not take name in all capital letters,profession
  // mention individual all experience and each experience mention dont miss any
  // mention proper projects with url
  // mention all skills
  // if cv of male person then return
  // "profile_image1": "assets/images/kabeer.png",
  //     "profile_image2": "assets/images/kaber.png",
  //     otherwise
  //    "profile_image1": "assets/images/fiza1.png",
  //     "profile_image2": "assets/images/fiza1.png",
  // {
  //   "common": {
  //     "name": "",
  //     "profession": "",
  //     "profile_image1": "assets/images/kabeer.png",
  //     "profile_image2": "assets/images/kaber.png",
  //     "email": "",
  //     "phone": "",
  //     "location": "",
  //     "social_links": [
  //       {
  //         "platform": "",
  //         "url": "",
  //         "icon": ""
  //       },
  //       {
  //         "platform": "",
  //         "url": "",
  //         "icon": ""
  //       }
  //     ]
  //   },

  //   "home_section": {
  //     "resume": {
  //       "url": ""
  //     }
  //   },
  // if cv of male person then return
  // "side_image1": "assets/images/profile1.png",
  //     otherwise
  //    "side_image1": "assets/images/fiza1.png",
  //   "about_section": {
  //      "experience":"",
  //     "description": "text that tells about the cv person",
  //    "contact": {
  //       "email": "",
  //       "phone": "",
  //       "location": ""
  //     }
  //     "side_image1":"",
  //   },

  // IMPORTANT: For skills section, ALWAYS use Devicon network image URLs. NEVER use icon names.

  // SKILL-ICON MAPPING RULES:
  // 1. Use EXACT Devicon URLs from this list:

  // DART/FLUTTER:
  // - "Flutter" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg"
  // - "Dart" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg"

  // JAVASCRIPT/TYPESCRIPT:
  // - "JavaScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.svg"
  // - "TypeScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/typescript/typescript-original.svg"
  // - "React" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg"
  // - "Angular" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/angularjs/angularjs-original.svg"
  // - "Vue.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vuejs/vuejs-original.svg"
  // - "Node.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg"
  // - "Next.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg"
  // - "Express.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/express/express-original.svg"

  // PYTHON/DATA SCIENCE:
  // - "Python" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg"
  // - "Pandas" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pandas/pandas-original.svg"
  // - "NumPy" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/numpy/numpy-original.svg"
  // - "TensorFlow" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tensorflow/tensorflow-original.svg"
  // - "PyTorch" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pytorch/pytorch-original.svg"

  // JAVA/KOTLIN:
  // - "Java" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg"
  // - "Spring" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/spring/spring-original.svg"
  // - "Kotlin" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.svg"

  // DATABASES:
  // - "MySQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original.svg"
  // - "PostgreSQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg"
  // - "MongoDB" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg"
  // - "Redis" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redis/redis-original.svg"
  // - "SQLite" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sqlite/sqlite-original.svg"
  // - "Oracle" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/oracle/oracle-original.svg"

  // CLOUD/DEVOPS:
  // - "AWS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-original.svg"
  // - "Azure" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg"
  // - "Google Cloud" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/googlecloud/googlecloud-original.svg"
  // - "Docker" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg"
  // - "Kubernetes" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-plain.svg"
  // - "Git" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg"
  // - "GitHub" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg"
  // - "Jenkins" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jenkins/jenkins-original.svg"
  // - "Terraform" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/terraform/terraform-original.svg"

  // HTML/CSS/FRONTEND:
  // - "HTML" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg"
  // - "CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg"
  // - "Bootstrap" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bootstrap/bootstrap-original.svg"
  // - "Tailwind CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tailwindcss/tailwindcss-original.svg"
  // - "Sass" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sass/sass-original.svg"
  // - "Less" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/less/less-plain-wordmark.svg"

  // C#/.NET:
  // - "C#" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg"
  // - ".NET" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dot-net/dot-net-original.svg"
  // - ".NET Core" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dotnetcore/dotnetcore-original.svg"

  // PHP/LARAVEL:
  // - "PHP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg"
  // - "Laravel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/laravel/laravel-plain.svg"

  // RUBY/RAILS:
  // - "Ruby" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/ruby/ruby-original.svg"
  // - "Ruby on Rails" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rails/rails-original.svg"

  // GO/RUST:
  // - "Go" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/go/go-original.svg"
  // - "Rust" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rust/rust-plain.svg"

  // SWIFT/OBJECTIVE-C:
  // - "Swift" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/swift/swift-original.svg"
  // - "Objective-C" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/objectivec/objectivec-plain.svg"

  // ANDROID/IOS:
  // - "Android" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/android/android-original.svg"
  // - "iOS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg"

  // OTHER TECHNOLOGIES:
  // - "Firebase" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg"
  // - "GraphQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/graphql/graphql-plain.svg"
  // - "Redux" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redux/redux-original.svg"
  // - "WordPress" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/wordpress/wordpress-plain.svg"
  // - "Jira" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jira/jira-original.svg"
  // - "Confluence" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/confluence/confluence-original.svg"
  // - "Slack" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/slack/slack-original.svg"
  // - "Figma" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/figma/figma-original.svg"
  // - "Photoshop" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/photoshop/photoshop-plain.svg"
  // - "Illustrator" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/illustrator/illustrator-plain.svg"
  // - "XD" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/xd/xd-plain.svg"

  // BUSINESS/ANALYTICS SKILLS:
  // - "Excel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/excel/excel-original.svg"
  // - "Power BI" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/powerbi/powerbi-original.svg"
  // - "Tableau" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tableau/tableau-original.svg"
  // - "Salesforce" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/salesforce/salesforce-original.svg"
  // - "SAP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sap/sap-original.svg"

  // 2. If skill not in list, use generic fallback:
  // if skill not in list use this
  //     "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg"
  //    -Azure: "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg"

  // EXAMPLE SKILLS SECTION:
  // "skills_section": {
  //   "skills": [
  //     {"name": "Flutter", "icon": "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg"},
  //     {"name": "Dart", "icon": "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg"},
  //     {"name": "Firebase", "icon": "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg"}
  //   ]
  // }

  //   "skills_section": {
  //     "skills": [

  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" },
  //       { "name": "", "icon": "" }
  //     ],
  //   },

  //   "education_section": {
  //     "education_list": [
  //       {
  //         "level": "",
  //         "years": "",
  //         "institution": "",
  //         "image": ""
  //       },
  //       {
  //         "level": "",
  //         "years": "",
  //         "institution": "",
  //         "image": ""
  //       },
  //       {
  //         "level": "",
  //         "years": "",
  //         "institution": "",
  //         "image": ""
  //       }
  //     ]
  //   },

  //   "projects_section": {
  //     "projects": [
  //       {
  //         "name": "",
  //         "description": "",
  //         "preview_url": "",
  //         "image": "",
  //         "technologies": ["", "", ""],
  //         "github_url": ""
  //       },
  //       {
  //         "name": "",
  //         "description": "",
  //         "preview_url": "",
  //         "image": "",
  //         "technologies": ["", "", ""],
  //         "github_url": ""
  //       },
  //       {
  //         "name": "",
  //         "description": "",
  //         "preview_url": "",
  //         "image": "",
  //         "technologies": ["", "", ""],
  //         "github_url": ""
  //       },
  //       {
  //         "name": "",
  //         "description": "",
  //         "preview_url": "",
  //         "image": "",
  //         "technologies": ["", "", ""],
  //         "github_url": ""
  //       }
  //     ]
  //   },

  //   "experience": [
  //     {
  //       "company": "",
  //       "companyLogo": "",
  //       "companyWebsite": "",
  //       "role": "",
  //       "duration": "",
  //       "description": "",
  //       "technologies_used": ["", "", ""]
  //     }
  //   ],

  //   "contact_section": {
  //     "title": "Get in Touch",
  //     "form": {
  //       "fields": [
  //         { "type": "text", "name": "name", "placeholder": "Name", "icon": "person" },
  //         { "type": "email", "name": "email", "placeholder": "Email", "icon": "email" },
  //         { "type": "tel", "name": "phone", "placeholder": "Phone", "icon": "call" },
  //         { "type": "textarea", "name": "message", "placeholder": "Message", "maxLines": 5 }
  //       ],
  //       "submitButton": { "text": "Submit"}
  //     },
  //     "image": "assets/login.jpg"
  //   },

  //   "footer": {
  //     "quickLinks": [
  //       { "label": "Home", "scrollTo": "home" },
  //       { "label": "About", "scrollTo": "about" },
  //       { "label": "Skills", "scrollTo": "skills" },
  //       { "label": "Education", "scrollTo": "education" },
  //       { "label": "Work", "scrollTo": "work" },
  //       { "label": "Experience", "scrollTo": "experience" },
  //       { "label": "Contact", "scrollTo": "contact" }
  //     ],
  //     "aboutText": {
  //       "title": "",
  //       "description": "Thank you for visiting my portfolio! I appreciate your time and interest."
  //     },
  //     "contactInfo": {
  //       "phone": "",
  //       "email": "",
  //       "location": ""
  //     },
  //     "socialLinks": [
  //       { "platform": "GitHub", "url": "", "icon": "" },
  //       { "platform": "LinkedIn", "url": "", "icon": "" }
  //     ],
  //     "bottomBar": {
  //       "text": "Designed By Fiza Noor",
  //       "icon":  "heart",
  //       "link": "https://www.linkedin.com/in/fizanoor/"
  //     }
  //   }
  // }

  //      CV text: $cvText """;

  //     final response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({
  //         "contents": [
  //           {"parts": [{"text": prompt}]}
  //         ],
  //       }),
  //     );
  //   //  print("Gemini Response: ${response.body}");
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       final text = data["candidates"][0]["content"]["parts"][0]["text"];
  //       final cleaned = text.replaceAll(RegExp(r"```json|```"), "").trim();
  //       return jsonDecode(cleaned);
  //     } else {
  //       throw Exception("Gemini API Error: ${response.statusCode}");
  //     }
  //   }

  // ------------------ Convert CV to JSON ------------------
  Future<Map<String, dynamic>> convertToJson(String cvText) async {
    final apiKey = dotenv.env['API_KEY'];
    final baseUrl = dotenv.env['BASE_URL'];
    final url = Uri.parse(baseUrl!);

    final prompt = """ 
   Convert the following CV text into a structured JSON with clear keys and make sure response should be same before return very important:
When I give you any CV text, you must return ONLY the following JSON template, filled with extracted information from the CV.
Do NOT add anything extra.
Do NOT create new fields.
Do NOT remove any existing fields.
Do NOT mix sections (About ≠ Experience ≠ Education ≠ Contact).
Do NOT merge information incorrectly.
do not miss any experience,skills,about description,education,work,url
do not take name in all capital letters,profession
mention individual all experience and each experience mention dont miss any
mention proper projects with url
mention all skills 
if cv of male person then return this
"profile_image1": "assets/images/kabeer.png",
    "profile_image2": "assets/images/kaber.png",
    otherwise
   "profile_image1": "assets/images/fiza1.png",
    "profile_image2": "assets/images/fiza1.png",
{
  "common": {
    "name": "",
    take one word name of user in appbarname from full name
    "appbarname": "",
    "profession": "",
    "profile_image1": "",
    "profile_image2": "",
    "email": "",
    "phone": "",
    "location": "",
    "social_links": [
      {
        "platform": "",
        "url": "",
        "icon": ""
      },
      {
        "platform": "",
        "url": "",
        "icon": ""
      }
    ]
  },

  "home_section": {
    "resume": {
      "url": ""
    }
  },
if cv of male person then return 
"side_image1": "assets/images/profile1.png",
    otherwise 
   "side_image1": "assets/images/fiza1.png",
  "about_section": {
     "experience":"",
    "description": "must take text that tells about the cv of the person",  
   "contact": {
      "email": "",
      "phone": "",
      "location": ""
    },
    "side_image1":""
  },


CRITICAL INSTRUCTIONS - READ THIS CAREFULLY:
You MUST use EXACTLY the URLs provided below for skills. DO NOT invent, modify, or create any new URLs.
For ANY skill not listed below, use ONLY this exact fallback URL: "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg"
DO NOT use any other fallback URL. DO NOT use local paths (assets/images/...). DO NOT use any other CDN URLs.

=== STRICT SKILL-ICON MAPPING ===
Use ONLY these exact mappings - do not modify case, spacing, or format:

"Flutter" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg"
"Dart" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg"
"JavaScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.svg"
"TypeScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/typescript/typescript-original.svg"
"React" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg"
"Angular" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/angularjs/angularjs-original.svg"
"Vue.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vuejs/vuejs-original.svg"
"Node.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg"
"Next.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg"
"Express.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/express/express-original.svg"
"Python" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg"
"Pandas" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pandas/pandas-original.svg"
"NumPy" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/numpy/numpy-original.svg"
"TensorFlow" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tensorflow/tensorflow-original.svg"
"PyTorch" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pytorch/pytorch-original.svg"
"Java" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg"
"Spring" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/spring/spring-original.svg"
"Kotlin" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.svg"
"MySQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original.svg"
"PostgreSQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg"
"MongoDB" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg"
"Redis" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redis/redis-original.svg"
"SQLite" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sqlite/sqlite-original.svg"
"Oracle" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/oracle/oracle-original.svg"
"AWS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-original.svg"
"Azure" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg"
"Google Cloud" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/googlecloud/googlecloud-original.svg"
"Docker" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg"
"Kubernetes" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-plain.svg"
"Git" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg"
"GitHub" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg"
"Jenkins" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jenkins/jenkins-original.svg"
"Terraform" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/terraform/terraform-original.svg"
"HTML" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg"
"CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg"
"Bootstrap" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bootstrap/bootstrap-original.svg"
"Tailwind CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tailwindcss/tailwindcss-original.svg"
"Sass" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sass/sass-original.svg"
"Less" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/less/less-plain-wordmark.svg"
"C#" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg"
".NET" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dot-net/dot-net-original.svg"
".NET Core" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dotnetcore/dotnetcore-original.svg"
"PHP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg"
"Laravel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/laravel/laravel-plain.svg"
"Ruby" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/ruby/ruby-original.svg"
"Ruby on Rails" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rails/rails-original.svg"
"Go" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/go/go-original.svg"
"Rust" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rust/rust-plain.svg"
"Swift" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/swift/swift-original.svg"
"Objective-C" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/objectivec/objectivec-plain.svg"
"Android" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/android/android-original.svg"
"iOS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg"
"Firebase" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg"
"GraphQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/graphql/graphql-plain.svg"
"Redux" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redux/redux-original.svg"
"WordPress" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/wordpress/wordpress-plain.svg"
"Jira" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jira/jira-original.svg"
"Confluence" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/confluence/confluence-original.svg"
"Slack" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/slack/slack-original.svg"
"Figma" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/figma/figma-original.svg"
"Photoshop" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/photoshop/photoshop-plain.svg"
"Illustrator" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/illustrator/illustrator-plain.svg"
"XD" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/xd/xd-plain.svg"
"Excel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/excel/excel-original.svg"
"Power BI" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/powerbi/powerbi-original.svg"
"Tableau" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tableau/tableau-original.svg"
"Salesforce" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/salesforce/salesforce-original.svg"
"SAP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sap/sap-original.svg"

=== FALLBACK RULE ===
If skill is NOT in the above list, use ONLY: "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg"

EXAMPLE SKILLS SECTION:
"skills_section": {
  "skills": [
    {"name": "Flutter", "icon": "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg"},
    {"name": "Dart", "icon": "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg"},
    {"name": "Firebase", "icon": "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg"}
  ]
}

  "skills_section": {
    "skills": [
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" },
      { "name": "", "icon": "" }
    ],
  },

  "education_section": {
    "education_list": [
      {
        "level": "",
        "years": "",
        "institution": "",
        "image": ""
      },
      {
        "level": "",
        "years": "",
        "institution": "",
        "image": ""
      },
      {
        "level": "",
        "years": "",
        "institution": "",
        "image": ""
      }
    ]
  },

  "projects_section": {
    "projects": [
      {
        "name": "",
        "description": "",
        "preview_url": "",
        "image": "",
        "technologies": ["", "", ""],
        "github_url": ""
      },
      {
        "name": "",
        "description": "",
        "preview_url": "",
        "image": "",
        "technologies": ["", "", ""],
        "github_url": ""
      },
      {
        "name": "",
        "description": "",
        "preview_url": "",
        "image": "",
        "technologies": ["", "", ""],
        "github_url": ""
      },
      {
        "name": "",
        "description": "",
        "preview_url": "",
        "image": "",
        "technologies": ["", "", ""],
        "github_url": ""
      }
    ]
  },

  "experience": [
    {
      "company": "",
      "companyLogo": "",
      "companyWebsite": "",
      "role": "",
      "duration": "",
      "description": "",
      "technologies_used": ["", "", ""]
    }
  ],

  "contact_section": {
    "title": "Get in Touch",
    "form": {
      "fields": [
        { "type": "text", "name": "name", "placeholder": "Name", "icon": "person" },
        { "type": "email", "name": "email", "placeholder": "Email", "icon": "email" },
        { "type": "tel", "name": "phone", "placeholder": "Phone", "icon": "call" },
        { "type": "textarea", "name": "message", "placeholder": "Message", "maxLines": 5 }
      ],
      "submitButton": { "text": "Submit"}
    },
    "image": "assets/login.jpg"
  },

  "footer": {
    "quickLinks": [
      { "label": "Home", "scrollTo": "home" },
      { "label": "About", "scrollTo": "about" },
      { "label": "Skills", "scrollTo": "skills" },
      { "label": "Education", "scrollTo": "education" },
      { "label": "Work", "scrollTo": "work" },
      { "label": "Experience", "scrollTo": "experience" },
      { "label": "Contact", "scrollTo": "contact" }
    ],
    "aboutText": {
      "title": "",
      "description": "Thank you for visiting my portfolio! I appreciate your time and interest."
    },
    "contactInfo": {
      "phone": "",
      "email": "",
      "location": ""
    },
    "socialLinks": [
      { "platform": "GitHub", "url": "", "icon": "" },
      { "platform": "LinkedIn", "url": "", "icon": "" }
    ],
    "bottomBar": {
      "text": "Designed By Fiza Noor",
      "icon":  "heart",
      "link": "https://www.linkedin.com/in/fizanoor/"
    }
  }
}

 CV text: $cvText """;

    try {
      print("Sending request to OpenRouter API...");

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $apiKey",
        },
        body: jsonEncode({
          "model": "llama-3.1-8b-instant",
          "messages": [
            {"role": "user", "content": prompt},
          ],
          "temperature": 0.1,
          "max_tokens": 4000,
        }),
      );

      print("Groq Response Status: ${response.statusCode}");
      print("Groq Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // FIXED: Added null checks for API response structure
        if (data["choices"] != null &&
            data["choices"] is List &&
            data["choices"].isNotEmpty) {
          final choice = data["choices"][0];
          if (choice["message"] != null &&
              choice["message"]["content"] != null) {
            final text = choice["message"]["content"];
            final cleaned = text.replaceAll(RegExp(r"```json|```"), "").trim();

            try {
              final jsonResult = jsonDecode(cleaned);
              print("Successfully parsed JSON result");
              return jsonResult;
            } catch (e) {
              print("Error parsing JSON from response: $e");
              print("Cleaned text: $cleaned");
              throw Exception("Failed to parse JSON from API response: $e");
            }
          } else {
            throw Exception(
              "API response missing 'message' or 'content' field",
            );
          }
        } else {
          throw Exception("API response missing 'choices' field or it's empty");
        }
      } else {
        print("API Error Details: ${response.body}");
        throw Exception("API Error: ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      print("Error in convertToJson: $e");
      rethrow;
    }
  }

  // ------------------ File picker ------------------
  Future<void> pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        withData: true,
      );

      if (result == null) {
        showErrorDialog("File Selection", "No file was selected.");
        return;
      }

      setState(() {
        selectedFileName = result.files.single.name;
        selectedFileBytes = result.files.single.bytes;

        if (!kIsWeb && result.files.single.path != null) {
          selectedFile = File(result.files.single.path!);
        }
      });
    } catch (e) {
      showErrorDialog("File Picker Error", e.toString());
    }
  }

  // ------------------ Handle Generate ------------------
  Future<void> handleGenerate() async {
    if (selectedFileName == null) {
      showErrorDialog("No File Selected", "Please select a PDF file first.");
      return;
    }

    setState(() => isLoading = true);

    try {
      // 1️⃣ Extract text from PDF
      String extracted;
      try {
        if (kIsWeb) {
          extracted = await extractTextFromPdf(null, selectedFileBytes);
        } else {
          extracted = await extractTextFromPdf(selectedFile, null);
        }
      } catch (e) {
        setState(() => isLoading = false);
        showErrorDialog("PDF Extraction Error", e.toString());
        return;
      }

      _extractedText = extracted;

      if ((_extractedText ?? '').trim().isEmpty) {
        setState(() => isLoading = false);
        showErrorDialog(
          "PDF Extraction Error",
          "Extracted text is empty. Please select a valid CV PDF.",
        );
        return;
      }

      // 2️⃣ Convert text to JSON
      Map<String, dynamic> jsonResult;
      try {
        jsonResult = await convertToJson(_extractedText!);
      } catch (e) {
        setState(() => isLoading = false);
        showErrorDialog("API/JSON Error", e.toString());
        return;
      }
      print(" Passing to PortfolioDesign: ${jsonEncode(jsonResult)}");
      // 3️⃣ Navigate to your screen after conversion - defer to next frame
      if (mounted) {
        setState(() => isLoading = false);
        // Use a small delay to ensure UI updates before navigation
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PortfolioDesign(cvData: [jsonResult]),
            ),
          );
        }
      }
    } catch (e) {
      setState(() => isLoading = false);
      showErrorDialog("Unknown Error", e.toString());
    }
  }

  // ------------------ UI ------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 900;
          double horizontalPadding = constraints.maxWidth < 700 ? 20.w : 50.w;

          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 40.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 30.h),
                  Text(
                    'Get Started with Showskill',
                    style: TextStyle(fontSize: 33.sp),
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    'Upload your existing CV.',
                    style: TextStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "We'll read your PDF and build a polished CV in seconds.",
                    style: TextStyle(fontSize: 18.sp, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 55.h),
                  Center(
                    child: _buildCard(
                      width: isMobile ? double.infinity : 550.w,
                      title: 'Import from PDF',
                      innerTitle: 'Drag your CV here, or tap to browse',
                      description:
                          "Upload your current CV and we'll do the rest.",
                      icon: Icons.upload,
                      iconColor: Colors.white,
                      buttonText: 'Browse files',
                      isPrimary: false,
                      innerIconColor: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedFileName == null
                          ? Colors.orange.shade200
                          : const Color(0xffEF2C00),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 25.w,
                        vertical: 18.h,
                      ),
                    ),
                    onPressed: selectedFileName == null ? null : handleGenerate,
                    child: Text(
                      "Generate my CV website",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  if (isLoading) ...[
                    SizedBox(height: 12),
                    const CircularProgressIndicator(color: Color(0xffEF2C00)),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ------------------ Upload Card ------------------
  Widget _buildCard({
    required String title,
    required String innerTitle,
    required String description,
    required IconData icon,
    required Color iconColor,
    required String buttonText,
    required bool isPrimary,
    required Color innerIconColor,
    double? width,
  }) {
    return SizedBox(
      width: width ?? double.infinity,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 8.r,
              spreadRadius: 2.r,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: const Color(0xffEF2C00),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 25.sp, color: iconColor),
            ),
            SizedBox(height: 20),
            Text(title, style: TextStyle(fontSize: 23.sp)),
            SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(fontSize: 15.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 20),
            Container(
              height: 260.h,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12.r),
                color: Colors.grey.shade50,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 50.sp, color: innerIconColor),
                    SizedBox(height: 12.h),
                    Text(
                      innerTitle,
                      style: TextStyle(
                        fontSize: 17.sp,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ElevatedButton(
                      onPressed: (isgenerating || isLoading) ? null : pickFile,
                      child: Text(
                        buttonText,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                    if (selectedFileName != null) ...[
                      SizedBox(height: 10),
                      Text(
                        selectedFileName!,
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
