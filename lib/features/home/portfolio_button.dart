import 'dart:convert';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/features/portfolio_builder_feature/portfolio_design.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
// Make sure this is your screen file

class PortfolioButton extends StatefulWidget {
  const PortfolioButton({super.key});

  @override
  State<PortfolioButton> createState() => _PortfolioButtonState();
}

class _PortfolioButtonState extends State<PortfolioButton> {
  bool isLoading = false;
  bool isgenerating = false;

  String? selectedFileName;
  Uint8List? selectedFileBytes;
  File? selectedFile;
  List<Map<String, dynamic>> allJsonData = [];

  String? _extractedText;
  static const Color primaryColor = Color(0xffFF6500);
  static const String apiKey = '';
  static const List<String> _preferredGeminiModels = [
    'gemini-2.0-flash',
    'gemini-2.0-flash-lite',
    'gemini-2.5-flash',
    'gemini-2.5-flash-lite',
    'gemini-1.5-flash',
    'gemini-1.5-flash-8b',
  ];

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

  Future<List<String>> _getAvailableGeminiModels() async {
    final listModelsUrl = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models?key=$apiKey',
    );

    try {
      final response = await http.get(
        listModelsUrl,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        return _preferredGeminiModels;
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final modelList = data['models'];
      if (modelList is! List) {
        return _preferredGeminiModels;
      }

      final discovered = <String>{};
      for (final rawModel in modelList) {
        if (rawModel is! Map<String, dynamic>) continue;

        final name = rawModel['name'];
        final methods = rawModel['supportedGenerationMethods'];
        final supportsGenerate =
            methods is List && methods.any((m) => m == 'generateContent');

        if (name is! String || !supportsGenerate) continue;

        final normalized = name.startsWith('models/')
            ? name.substring('models/'.length)
            : name;

        if (normalized.contains('gemini')) {
          discovered.add(normalized);
        }
      }

      if (discovered.isEmpty) {
        return _preferredGeminiModels;
      }

      final ordered = <String>[];
      for (final preferred in _preferredGeminiModels) {
        if (discovered.remove(preferred)) {
          ordered.add(preferred);
        }
      }

      final remaining = discovered.toList()..sort();
      ordered.addAll(remaining);
      return ordered;
    } catch (_) {
      return _preferredGeminiModels;
    }
  }

  // ------------------ Convert CV to JSON ------------------
  Future<Map<String, dynamic>> convertToJson(String cvText) async {
    final models = await _getAvailableGeminiModels();
    final trimmedCvText = cvText.length > 12000
        ? cvText.substring(0, 12000)
        : cvText;

    // final prompt = """ Convert the following CV text into a structured JSON.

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
  
     "profile_image1": "",
      "profile_image2": "",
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
  // if cv of male person then return
  "side_image1": "",
    //   otherwise
    //  "side_image1": "assets/images/fiza1.png",
    "about_section": {
       "experience":"",
      "description": "text that tells about the cv person",
     "contact": {
        "email": "",
        "phone": "",
        "location": ""
      }
      "side_image1":"",
    },

  IMPORTANT: For skills section, ALWAYS use Devicon network image URLs. NEVER use icon names.

  SKILL-ICON MAPPING RULES:
  1. Use EXACT Devicon URLs from this list:

  DART/FLUTTER:
  - "Flutter" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg"
  - "Dart" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg"

  JAVASCRIPT/TYPESCRIPT:
  - "JavaScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.svg"
  - "TypeScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/typescript/typescript-original.svg"
  - "React" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg"
  - "Angular" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/angularjs/angularjs-original.svg"
  - "Vue.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vuejs/vuejs-original.svg"
  - "Node.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg"
  - "Next.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg"
  - "Express.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/express/express-original.svg"

  PYTHON/DATA SCIENCE:
  - "Python" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg"
  - "Pandas" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pandas/pandas-original.svg"
  - "NumPy" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/numpy/numpy-original.svg"
  - "TensorFlow" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tensorflow/tensorflow-original.svg"
  - "PyTorch" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pytorch/pytorch-original.svg"

  JAVA/KOTLIN:
  - "Java" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg"
  - "Spring" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/spring/spring-original.svg"
  - "Kotlin" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.svg"

  DATABASES:
  - "MySQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original.svg"
  - "PostgreSQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg"
  - "MongoDB" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg"
  - "Redis" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redis/redis-original.svg"
  - "SQLite" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sqlite/sqlite-original.svg"
  - "Oracle" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/oracle/oracle-original.svg"

  CLOUD/DEVOPS:
  - "AWS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-original.svg"
  - "Azure" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg"
  - "Google Cloud" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/googlecloud/googlecloud-original.svg"
  - "Docker" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg"
  - "Kubernetes" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-plain.svg"
  - "Git" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg"
  - "GitHub" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg"
  - "Jenkins" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jenkins/jenkins-original.svg"
  - "Terraform" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/terraform/terraform-original.svg"

  HTML/CSS/FRONTEND:
  - "HTML" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg"
  - "CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg"
  - "Bootstrap" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bootstrap/bootstrap-original.svg"
  - "Tailwind CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tailwindcss/tailwindcss-original.svg"
  - "Sass" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sass/sass-original.svg"
  - "Less" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/less/less-plain-wordmark.svg"

  C#/.NET:
  - "C#" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg"
  - ".NET" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dot-net/dot-net-original.svg"
  - ".NET Core" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dotnetcore/dotnetcore-original.svg"

  PHP/LARAVEL:
  - "PHP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg"
  - "Laravel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/laravel/laravel-plain.svg"

  RUBY/RAILS:
  - "Ruby" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/ruby/ruby-original.svg"
  - "Ruby on Rails" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rails/rails-original.svg"

  GO/RUST:
  - "Go" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/go/go-original.svg"
  - "Rust" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rust/rust-plain.svg"

  SWIFT/OBJECTIVE-C:
  - "Swift" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/swift/swift-original.svg"
  - "Objective-C" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/objectivec/objectivec-plain.svg"

  ANDROID/IOS:
  - "Android" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/android/android-original.svg"
  - "iOS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg"

  OTHER TECHNOLOGIES:
  - "Firebase" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg"
  - "GraphQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/graphql/graphql-plain.svg"
  - "Redux" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redux/redux-original.svg"
  - "WordPress" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/wordpress/wordpress-plain.svg"
  - "Jira" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jira/jira-original.svg"
  - "Confluence" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/confluence/confluence-original.svg"
  - "Slack" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/slack/slack-original.svg"
  - "Figma" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/figma/figma-original.svg"
  - "Photoshop" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/photoshop/photoshop-plain.svg"
  - "Illustrator" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/illustrator/illustrator-plain.svg"
  - "XD" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/xd/xd-plain.svg"

  BUSINESS/ANALYTICS SKILLS:
  - "Excel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/excel/excel-original.svg"
  - "Power BI" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/powerbi/powerbi-original.svg"
  - "Tableau" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tableau/tableau-original.svg"
  - "Salesforce" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/salesforce/salesforce-original.svg"
  - "SAP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sap/sap-original.svg"

  2. If skill not in list, use generic fallback:
  if skill not in list use this
      "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg"
     -Azure: "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg"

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

       CV text: $trimmedCvText """;

    final attemptErrors = <String>[];

    for (final model in models) {
      final url = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey',
      );

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt},
              ],
            },
          ],
          'generationConfig': {'temperature': 0.1},
        }),
      );

      if (response.statusCode != 200) {
        attemptErrors.add(
          'Model $model failed (${response.statusCode}): ${response.body}',
        );
        continue;
      }

      try {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final candidates = data['candidates'];
        if (candidates is List && candidates.isNotEmpty) {
          final firstCandidate = candidates.first;
          if (firstCandidate is Map<String, dynamic>) {
            final content = firstCandidate['content'];
            if (content is Map<String, dynamic>) {
              final parts = content['parts'];
              if (parts is List && parts.isNotEmpty) {
                final firstPart = parts.first;
                if (firstPart is Map<String, dynamic> &&
                    firstPart['text'] is String) {
                  final text = firstPart['text'] as String;
                  final cleaned = text
                      .replaceAll(RegExp(r'```json|```'), '')
                      .trim();
                  return jsonDecode(cleaned) as Map<String, dynamic>;
                }
              }
            }
          }
        }

        attemptErrors.add(
          'Model $model returned unexpected body: ${response.body}',
        );
      } catch (e) {
        attemptErrors.add(
          'Model $model parse error: $e | body: ${response.body}',
        );
      }
    }

    final errorDetails = attemptErrors.isNotEmpty
        ? attemptErrors.join(' || ')
        : 'No supported Gemini model could generate a response.';

    throw Exception('Gemini API Error: $errorDetails');
  }

  // ------------------ Convert CV to JSON ------------------
  //   Future<Map<String, dynamic>> convertToJson(String cvText) async {
  //     final baseUrl = 'https://api.groq.com/openai/v1/chat/completions';
  //     final url = Uri.parse(baseUrl!);

  //     final prompt = """
  //    Convert the following CV text into a structured JSON with clear keys and make sure response should be same before return very important:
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
  // if cv of male person then return this
  // "profile_image1": "assets/images/kabeer.png",
  //     "profile_image2": "assets/images/kaber.png",
  //     otherwise
  //    "profile_image1": "assets/images/fiza1.png",
  //     "profile_image2": "assets/images/fiza1.png",
  // {
  //   "common": {
  //     "name": "",
  //     take one word name of user in appbarname from full name
  //     "appbarname": "",
  //     "profession": "",
  //     "profile_image1": "",
  //     "profile_image2": "",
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
  //     "description": "must take text that tells about the cv of the person",
  //    "contact": {
  //       "email": "",
  //       "phone": "",
  //       "location": ""
  //     },
  //     "side_image1":""
  //   },

  // CRITICAL INSTRUCTIONS - READ THIS CAREFULLY:
  // You MUST use EXACTLY the URLs provided below for skills. DO NOT invent, modify, or create any new URLs.
  // For ANY skill not listed below, use ONLY this exact fallback URL: "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg"
  // DO NOT use any other fallback URL.
  // If the skill name is not in the mapping list below → ALWAYS use the fallback URL
  // === STRICT SKILL-ICON MAPPING ===
  // Use ONLY these exact mappings - do not modify case, spacing, or format:

  // "Flutter" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg"
  // "Dart" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg"
  // "JavaScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.svg"
  // "TypeScript" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/typescript/typescript-original.svg"
  // "React" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg"
  // "Angular" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/angularjs/angularjs-original.svg"
  // "Vue.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vuejs/vuejs-original.svg"
  // "Node.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg"
  // "Next.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg"
  // "Express.js" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/express/express-original.svg"
  // "Python" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg"
  // "Pandas" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pandas/pandas-original.svg"
  // "NumPy" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/numpy/numpy-original.svg"
  // "TensorFlow" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tensorflow/tensorflow-original.svg"
  // "PyTorch" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pytorch/pytorch-original.svg"
  // "Java" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg"
  // "Spring" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/spring/spring-original.svg"
  // "Kotlin" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.svg"
  // "MySQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original.svg"
  // "PostgreSQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg"
  // "MongoDB" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg"
  // "Redis" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redis/redis-original.svg"
  // "SQLite" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sqlite/sqlite-original.svg"
  // "Oracle" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/oracle/oracle-original.svg"
  // "AWS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-original.svg"
  // "Azure" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg"
  // "Google Cloud" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/googlecloud/googlecloud-original.svg"
  // "Docker" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg"
  // "Kubernetes" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-plain.svg"
  // "Git" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg"
  // "GitHub" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg"
  // "Jenkins" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jenkins/jenkins-original.svg"
  // "Terraform" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/terraform/terraform-original.svg"
  // "HTML" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg"
  // "CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg"
  // "Bootstrap" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bootstrap/bootstrap-original.svg"
  // "Tailwind CSS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tailwindcss/tailwindcss-original.svg"
  // "Sass" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sass/sass-original.svg"
  // "Less" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/less/less-plain-wordmark.svg"
  // "C#" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg"
  // ".NET" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dot-net/dot-net-original.svg"
  // ".NET Core" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dotnetcore/dotnetcore-original.svg"
  // "PHP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg"
  // "Laravel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/laravel/laravel-plain.svg"
  // "Ruby" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/ruby/ruby-original.svg"
  // "Ruby on Rails" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rails/rails-original.svg"
  // "Go" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/go/go-original.svg"
  // "Rust" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rust/rust-plain.svg"
  // "Swift" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/swift/swift-original.svg"
  // "Objective-C" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/objectivec/objectivec-plain.svg"
  // "Android" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/android/android-original.svg"
  // "iOS" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg"
  // "Firebase" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg"
  // "GraphQL" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/graphql/graphql-plain.svg"
  // "Redux" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redux/redux-original.svg"
  // "WordPress" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/wordpress/wordpress-plain.svg"
  // "Jira" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jira/jira-original.svg"
  // "Confluence" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/confluence/confluence-original.svg"
  // "Slack" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/slack/slack-original.svg"
  // "Figma" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/figma/figma-original.svg"
  // "Photoshop" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/photoshop/photoshop-plain.svg"
  // "Illustrator" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/illustrator/illustrator-plain.svg"
  // "XD" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/xd/xd-plain.svg"
  // "Excel" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/excel/excel-original.svg"
  // "Power BI" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/powerbi/powerbi-original.svg"
  // "Tableau" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tableau/tableau-original.svg"
  // "Salesforce" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/salesforce/salesforce-original.svg"
  // "SAP" → "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sap/sap-original.svg"

  // === FALLBACK RULE ===
  // If skill is NOT in the above list, use ONLY: "https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg"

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

  //  CV text: $cvText """;

  //     try {
  //       print("Sending request to OpenRouter API...");

  //       final response = await http.post(
  //         url,
  //         headers: {
  //           "Content-Type": "application/json",
  //           "Authorization": "Bearer $apiKey",
  //         },
  //         body: jsonEncode({
  //           "model": "moonshotai/kimi-k2-instruct",
  //           "messages": [
  //             {"role": "user", "content": prompt},
  //           ],
  //           "temperature": 0.1,
  //           "max_tokens": 4000,
  //         }),
  //       );

  //       print("Groq Response Status: ${response.statusCode}");
  //       print("Groq Response Body: ${response.body}");

  //       if (response.statusCode == 200) {
  //         final data = jsonDecode(response.body);

  //         // FIXED: Added null checks for API response structure
  //         if (data["choices"] != null &&
  //             data["choices"] is List &&
  //             data["choices"].isNotEmpty) {
  //           final choice = data["choices"][0];
  //           if (choice["message"] != null &&
  //               choice["message"]["content"] != null) {
  //             final text = choice["message"]["content"];
  //             final cleaned = text.replaceAll(RegExp(r"```json|```"), "").trim();

  //             try {
  //               final jsonResult = jsonDecode(cleaned);
  //               print("Successfully parsed JSON result");
  //               return jsonResult;
  //             } catch (e) {
  //               print("Error parsing JSON from response: $e");
  //               print("Cleaned text: $cleaned");
  //               throw Exception("Failed to parse JSON from API response: $e");
  //             }
  //           } else {
  //             throw Exception(
  //               "API response missing 'message' or 'content' field",
  //             );
  //           }
  //         } else {
  //           throw Exception("API response missing 'choices' field or it's empty");
  //         }
  //       } else {
  //         print("API Error Details: ${response.body}");
  //         throw Exception("API Error: ${response.statusCode}: ${response.body}");
  //       }
  //     } catch (e) {
  //       print("Error in convertToJson: $e");
  //       rethrow;
  //     }
  //   }

  // ------------------ File picker ------------------
  Future<void> pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        withData: true,
      );

      if (result == null) return;

      setState(() {
        selectedFileName = result.files.single.name;
        selectedFileBytes = result.files.single.bytes;

        if (!kIsWeb && result.files.single.path != null) {
          selectedFile = File(result.files.single.path!);
        }
      });
    } catch (e) {
      // handle errors silently
    }
  }

  // ------------------ Handle Generate ------------------
  Future<void> handleGenerate() async {
    if (selectedFileName == null) return;

    setState(() {
      isLoading = true;
      isgenerating = true;
    });

    try {
      // 1️⃣ Extract text from PDF
      String extracted;
      if (kIsWeb) {
        extracted = await extractTextFromPdf(null, selectedFileBytes);
      } else {
        extracted = await extractTextFromPdf(selectedFile, null);
      }

      _extractedText = extracted;

      if ((_extractedText ?? '').trim().isEmpty)
        throw Exception("Extracted text is empty.");

      // 2️⃣ Convert text to JSON
      final jsonResult = await convertToJson(_extractedText!);

      // ------------------ SANITIZE SKILL ICONS ------------------
      // Enforce a whitelist of allowed icon URLs mapped from skill names.
      const fallbackIcon =
          'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/codeigniter/codeigniter-plain.svg';
      final Map<String, String> skillIconMap = {
        'flutter':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/flutter/flutter-original.svg',
        'dart':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dart/dart-original.svg',
        'javascript':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/javascript/javascript-original.svg',
        'typescript':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/typescript/typescript-original.svg',
        'react':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original.svg',
        'angular':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/angularjs/angularjs-original.svg',
        'vue':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vuejs/vuejs-original.svg',
        'vue.js':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/vuejs/vuejs-original.svg',
        'node':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg',
        'node.js':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg',
        'next':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg',
        'next.js':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nextjs/nextjs-original.svg',
        'express':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/express/express-original.svg',
        'python':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg',
        'pandas':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pandas/pandas-original.svg',
        'numpy':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/numpy/numpy-original.svg',
        'tensorflow':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tensorflow/tensorflow-original.svg',
        'pytorch':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/pytorch/pytorch-original.svg',
        'java':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg',
        'spring':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/spring/spring-original.svg',
        'kotlin':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kotlin/kotlin-original.svg',
        'mysql':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original.svg',
        'postgresql':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg',
        'mongodb':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg',
        'redis':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redis/redis-original.svg',
        'sqlite':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sqlite/sqlite-original.svg',
        'aws':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-original.svg',
        'azure':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg',
        'google cloud':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/googlecloud/googlecloud-original.svg',
        'docker':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/docker/docker-original.svg',
        'kubernetes':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/kubernetes/kubernetes-plain.svg',
        'git':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/git/git-original.svg',
        'github':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/github/github-original.svg',
        'jenkins':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jenkins/jenkins-original.svg',
        'terraform':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/terraform/terraform-original.svg',
        'html':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/html5/html5-original.svg',
        'css':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/css3/css3-original.svg',
        'bootstrap':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bootstrap/bootstrap-original.svg',
        'tailwind':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/tailwindcss/tailwindcss-original.svg',
        'sass':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sass/sass-original.svg',
        'c#':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg',
        'csharp':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/csharp/csharp-original.svg',
        '.net':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/dot-net/dot-net-original.svg',
        'php':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg',
        'laravel':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/laravel/laravel-plain.svg',
        'ruby':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/ruby/ruby-original.svg',
        'rails':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rails/rails-original.svg',
        'go':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/go/go-original.svg',
        'rust':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/rust/rust-plain.svg',
        'swift':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/swift/swift-original.svg',
        'android':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/android/android-original.svg',
        'ios':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg',
        'firebase':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/firebase/firebase-plain.svg',
        'graphql':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/graphql/graphql-plain.svg',
        'redux':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/redux/redux-original.svg',
        'wordpress':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/wordpress/wordpress-plain.svg',
        'figma':
            'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/figma/figma-original.svg',
      };

      try {
        if (jsonResult is Map && jsonResult['skills_section'] is Map) {
          final skills = jsonResult['skills_section']['skills'];
          if (skills is List) {
            for (var s in skills) {
              if (s is Map) {
                final rawName = (s['name'] ?? '').toString().trim();
                final rawIcon = (s['icon'] ?? '').toString().trim();
                final nameKey = rawName.toLowerCase();

                // If icon is a network URL but not one of the allowed URLs, ignore it
                if (rawIcon.startsWith('http')) {
                  if (!skillIconMap.values.contains(rawIcon)) {
                    // replace with mapping or fallback
                    s['icon'] = skillIconMap[nameKey] ?? fallbackIcon;
                  }
                } else {
                  // No valid URL provided — map from name or use fallback
                  s['icon'] = skillIconMap[nameKey] ?? fallbackIcon;
                }
              }
            }
          }
        }
      } catch (e) {
        // If sanitization fails, do not block generation — fall back to noop
        print('Skill icon sanitization failed: $e');
      }

      final responseString = const JsonEncoder.withIndent(
        '  ',
      ).convert(jsonResult);
      print(" Passing to PortfolioDesign: ${jsonEncode(jsonResult)}");

      // 3️⃣ Show API response in an alert, allow user to proceed to generated site
      if (mounted) {
        setState(() => isLoading = false);
        // brief delay to ensure UI updates
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) {
          await showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('API response'),
              content: SingleChildScrollView(child: Text(responseString)),
              actions: [
                TextButton(
                  onPressed: () {
                    setState(() => isgenerating = false);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Close'),
                ),
                TextButton(
                  onPressed: () {
                    setState(() => isgenerating = false);
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PortfolioDesign(cvData: [jsonResult]),
                      ),
                    );
                  },
                  child: const Text('Proceed'),
                ),
              ],
            ),
          );
        }
      }
    } catch (e) {
      print("Error: $e");
      if (mounted) {
        setState(() {
          isLoading = false;
          isgenerating = false;
        });
      }
    }
  }

  // ------------------ UI ------------------
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    final bool isPortrait = orientation == Orientation.portrait;
    final bool isMobile = size.width < 700;
    final bool isTablet = size.width >= 700 && size.width < 1100;
    final bool isDesktop = size.width >= 1100;

    /// ---------------- TEXT SIZES ----------------
    final double titleSize = isDesktop
        ? 40
        : isMobile
            ? (isPortrait ? 24 : 22)
            : isTablet
                ? (isPortrait ? 30 : 26)
                : 34;

    final double subtitleSize = isDesktop
        ? 18
        : isMobile
            ? (isPortrait ? 14 : 13)
            : isTablet
                ? 16
                : 18;

    final double bodyTextSize =
        isDesktop ? 16 : (isMobile ? (isPortrait ? 15 : 14) : 16);

    final double buttonTextSize = isMobile ? (isPortrait ? 16 : 15) : 16;

    /// ---------------- PADDING ----------------
    final double horizontalPadding = isMobile
        ? (isPortrait ? size.width * 0.06 : size.width * 0.08)
        : isTablet
            ? size.width * 0.10
            : size.width * 0.16;

    // Card width responsive
    final cardWidth = isMobile ? size.width - 2 * horizontalPadding : 550.0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1B1B1B)),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
              return;
            }
            context.go(AppRoutes.home);
          },
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                // vertical: 40.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// ---------------- TITLE ----------------
                  Text(
                    'Turn your CV into a Personal Website',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: isDesktop ? FontWeight.w600 : FontWeight.w800,
                      height: isDesktop ? 1.15 : 1.2,
                      letterSpacing: isDesktop ? -0.5 : 0,
                      fontFamily: 'Poppins',
                      color:Color(0xffFF6500),
                      
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Build your professional portfolio in seconds.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: subtitleSize,
                      fontWeight: FontWeight.w500,
                      fontFamily:  'Poppins',
                      color: const Color(0xFF1B1B1B),
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// ---------------- SUBTITLE ----------------
                 

                  /// ---------------- UPLOAD CARD ----------------
                  Center(
                    child: _buildUploadCard(
                      width: cardWidth,
                      title: 'Import your PDF',
                      innerTitle: 'Tap to browse',
                      description:
                          "Upload your latest CV/Resume (PDF format) and we'll extract your skills, experience, and projects for your site.",
                      icon: Icons.upload_file_outlined,
                      iconColor: Colors.white,
                      buttonText: 'Select PDF File',
                      isPrimary: false,
                      innerIconColor: Colors.grey,
                      bodyTextSize: bodyTextSize,
                      buttonTextSize: buttonTextSize,
                      isMobile: isMobile,
                      isPortrait: isPortrait,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// ---------------- GENERATE BUTTON ----------------
                  Center(
                    child: SizedBox(
                      width: isMobile ? double.infinity : 400,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              (selectedFileName == null || isgenerating)
                                  ? primaryColor.withOpacity(0.5)
                                  : primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: (selectedFileName == null || isgenerating)
                              ? 0
                              : 6,
                        ),
                        onPressed: (selectedFileName == null || isgenerating)
                            ? null
                            : handleGenerate,
                        child: Text(
                          isgenerating
                              ? "Generating..."
                              : "Generate my CV website",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: buttonTextSize,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (isLoading) ...[
                    const SizedBox(height: 16),
                    const CircularProgressIndicator(color: primaryColor),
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
  Widget _buildUploadCard({
    required double? width,
    required String title,
    required String innerTitle,
    required String description,
    required IconData icon,
    required Color iconColor,
    required String buttonText,
    required bool isPrimary,
    required Color innerIconColor,
    required double bodyTextSize,
    required double buttonTextSize,
    required bool isMobile,
    required bool isPortrait,
  }) {
    return SizedBox(
      width: width ?? double.infinity,
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------------- ICON ----------------
          

            /// ---------------- CARD TITLE ----------------
            Text(
              title,
              style: TextStyle(
                fontSize: isMobile ? (isPortrait ? 22 : 20) : 24,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 6),

            /// ---------------- DESCRIPTION ----------------
            Text(
              description,
              style: TextStyle(
                fontSize: bodyTextSize,
                color: Colors.grey[700],
                height: 1.6,
              ),
            ),

            const SizedBox(height: 20),

            /// ---------------- UPLOAD AREA ----------------
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade50,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 50, color: innerIconColor),
                    const SizedBox(height: 12),
                    Text(
                      innerTitle,
                      style: TextStyle(
                        fontSize: bodyTextSize,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(color: Colors.grey.shade400),
                        ),
                      ),
                      onPressed: (isgenerating || isLoading) ? null : pickFile,
                      child: Text(
                        buttonText,
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: buttonTextSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    if (selectedFileName != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        selectedFileName!,
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: bodyTextSize,
                        ),
                        textAlign: TextAlign.center,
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
