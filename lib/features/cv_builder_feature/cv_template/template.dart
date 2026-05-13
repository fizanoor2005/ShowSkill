
class Template {
  final int id;
  final String title;
  final String subtitle;
  final String tag;
  final String imagePath;

  Template({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.imagePath,
  });
}

class TemplateCategory {
  static List<Template> templates = [
    Template(
      id: 1,
      title: "Brand Studio",
      subtitle:
          "Land your dream job in creative industries by using this resume template, which will make your application stand out",
      tag: "Creative",
      imagePath: "assets/images/templates/cv1.png",
    ),
    Template(
      id: 2,
      title: "Core Standard",
      subtitle:
          "Easily personalize this basic resume layout that can be completed in under ten minutes through our intuitive process",
      tag: "Basic",
      imagePath: "assets/images/templates/cv2.png",
    ),
    Template(
      id: 3,
      title: "Urban Modern",
      subtitle:
          "It can be hard to stand out from the crowd, but this modern resume sample will take care of this",
      tag: "Modern",
      imagePath: "assets/images/templates/cv3.png",
    ),
    Template(
      id: 4,
      title: "Boardroom Executive",
      subtitle:
          "Executive resume sample with a contemporary approach and eye-catching design that makes sure spotted first",
      tag: "Executive",
      imagePath: "assets/images/templates/cv4.png",
    ),
    Template(
      id: 5,
      title: "Essential Classic",
      subtitle:
          "Simple resume layout for conservative industries, which is a minimalistic upgrade from the traditional resumes",
      tag: "Simple",
      imagePath: "assets/images/templates/cv5.png",
    ),
    Template(
      id: 6,
      title: "Corporate Prime",
      subtitle:
          "Professional resume template designed for corporate environments and business professionals",
      tag: "Professional",
      imagePath: "assets/images/templates/cv6.png",
    ),
    Template(
      id: 7,
      title: "Minimal Column",
      subtitle:
          "Clean and minimalist resume format that focuses on your content without unnecessary distractions",
      tag: "Minimalist",
      imagePath: "assets/images/templates/cv7.png",
    ),
    Template(
      id: 8,
      title: "Technical Matrix",
      subtitle:
          "Specialized template for technical professionals highlighting skills, projects, and certifications",
      tag: "Technical",
      imagePath: "assets/images/templates/cv8.png",
    ),
    Template(
      id: 9,
      title: "Scholarly Profile",
      subtitle:
          "Comprehensive academic curriculum vitae perfect for researchers, scholars, and academic positions",
      tag: "Academic",
      imagePath: "assets/images/templates/cv9.png",
    ),
    Template(
      id: 10,
      title: "Creative Showcase",
      subtitle:
          "Artistic resume template that showcases creativity and works as both resume and portfolio",
      tag: "Portfolio",
      imagePath: "assets/images/templates/cv10.png",
    ),
  ];
}
