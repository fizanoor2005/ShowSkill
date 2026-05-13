class Template {
  final int id;
  final String title;
  final String subtitle;
  final String tag;

  Template({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tag,
  });
}

class TemplateCategory {
  static List<Template> templates = [
    Template(
      id: 0,
      title: "Modern Professional",
      subtitle: "Clean and professional design with blue accents",
      tag: "Professional",
    ),
    Template(
      id: 1,
      title: "Minimal Clean",
      subtitle: "Simple and elegant design with minimal styling",
      tag: "Minimal",
    ),
    Template(
      id: 2,
      title: "Creative Bold",
      subtitle: "Eye-catching design with colorful header",
      tag: "Creative",
    ),
    Template(
      id: 3,
      title: "Executive",
      subtitle: "Professional design for executive positions",
      tag: "Executive",
    ),
  ];
}