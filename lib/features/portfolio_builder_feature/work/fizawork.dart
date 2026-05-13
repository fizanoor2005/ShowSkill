import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/fizawork_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

// Shared project validators
final RegExp _projNameReg = RegExp(r'^[A-Za-z0-9 .\-]{3,100}$');
final RegExp _projDescReg = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,500}$');

class FizaProjectsSection extends StatelessWidget {
  final Size size;
  final GlobalKey projectsKey;
  final List<Map<String, dynamic>> projectsList;
  final bool isPreviewmode;

  const FizaProjectsSection({
    super.key,
    required this.size,
    required this.projectsKey,
    required this.projectsList,
    this.isPreviewmode = false,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize the root FizaProjectsProvider with the provided list
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final provider = Provider.of<FizaProjectsProvider>(context, listen: false);
        provider.initializeProjects(projectsList);
      } catch (_) {}
    });

    return _ProjectsContent(
      size: size,
      projectsKey: projectsKey,
      isPreviewmode: isPreviewmode,
    );
  }
}

class _ProjectsContent extends StatelessWidget {
  final Size size;
  final GlobalKey projectsKey;
  final bool isPreviewmode;

  const _ProjectsContent({
    required this.size,
    required this.projectsKey,
    required this.isPreviewmode,
  });

  void _showAddDialog(BuildContext context) {
    final provider = Provider.of<FizaProjectsProvider>(context, listen: false);
    final nameController = TextEditingController();
    final descController = TextEditingController();
    final urlController = TextEditingController();
    // URLs are validated with Uri.tryParse in validators to avoid brittle regex escaping
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Add New Project",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 .\-]", unicode: true),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Project Name ', style: kFormLabelStyle),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Project name required';
                      final v = value.trim();
                      if (v.length < 3) return 'Too short (min 3 chars)';
                      if (v.length > 100) return 'Too long (max 100 chars)';
                      if (!_projNameReg.hasMatch(v)) return 'Invalid characters in project name';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: descController,
                    maxLines: 3,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9\.,!\?\-() ]", unicode: true),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Description ', style: kFormLabelStyle),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 500,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Description required';
                      final v = value.trim();
                      if (v.length < 20) return 'Too short (min 20 chars)';
                      if (v.length > 500) return 'Too long (max 500 chars)';
                      if (!_projDescReg.hasMatch(v)) return 'Invalid characters in description';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: urlController,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Preview URL (optional)",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                      maxLength: 200,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return null;
                        final v = value.trim();
                        if (v.length > 200) return 'URL too long (max 200 chars)';
                        final uri = Uri.tryParse(v);
                        if (uri == null || !(uri.isAbsolute && (uri.scheme == 'http' || uri.scheme == 'https'))) {
                          return 'Enter a valid URL (http/https)';
                        }
                        return null;
                      },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey[700])),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.addProject(
                    nameController.text.trim(),
                    descController.text.trim(),
                    urlController.text.trim(),
                  );
                  context.pop();
                }
              },
              child: Text("Add", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, int index) {
    final provider = Provider.of<FizaProjectsProvider>(context, listen: false);
    final projects = provider.projectsList;

    if (index < 0 || index >= projects.length) return;

    final nameController = TextEditingController(text: projects[index]['name']);
    final descController = TextEditingController(
      text: projects[index]['description'],
    );
    final urlController = TextEditingController(
      text: projects[index]['preview_url'] ?? '',
    );
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Edit Project",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9 .\-]", unicode: true),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Project Name ', style: kFormLabelStyle),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Project name required';
                      final v = value.trim();
                      if (v.length < 3) return 'Too short (min 3 chars)';
                      if (v.length > 100) return 'Too long (max 100 chars)';
                      if (!_projNameReg.hasMatch(v)) return 'Invalid characters in project name';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: descController,
                    maxLines: 3,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[\p{L}0-9\.,!\?\-() ]", unicode: true),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(text: 'Description ', style: kFormLabelStyle),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 500,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Description required';
                      final v = value.trim();
                      if (v.length < 20) return 'Too short (min 20 chars)';
                      if (v.length > 500) return 'Too long (max 500 chars)';
                      if (!_projDescReg.hasMatch(v)) return 'Invalid characters in description';
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: urlController,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Preview URL",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 200,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final v = value.trim();
                      if (v.length > 200) return 'URL too long (max 200 chars)';
                      final uri = Uri.tryParse(v);
                      if (uri == null || !(uri.isAbsolute && (uri.scheme == 'http' || uri.scheme == 'https'))) {
                        return 'Enter a valid URL (http/https)';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey[700])),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF6500),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  provider.editProject(
                    index,
                    nameController.text.trim(),
                    descController.text.trim(),
                    urlController.text.trim(),
                  );
                  context.pop();
                }
              },
              child: Text("Save", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteProject(BuildContext context, int index) {
    final provider = Provider.of<FizaProjectsProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            "Delete Project",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Text(
            "Are you sure you want to delete this project?",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: Text("Cancel", style: TextStyle(color: Colors.grey[700])),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                provider.deleteProject(index);
                context.pop();
              },
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FizaProjectsProvider>(
      builder: (context, provider, child) {
        final projects = provider.projectsList;

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.05),
              child: Container(
                key: projectsKey,
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.laptop, size: 60, color: Color(0xFF344C36)),
                    Text(
                      " Projects ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                        color: Color(0xFF344C36),
                        fontFamily: "font",
                      ),
                    ),
                    Text(
                      "Made ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                        color: Color(0xFFFAAD1A),
                        fontFamily: "font",
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: size.height * 0.05),
            Padding(
              padding: EdgeInsets.only(
                left: size.width * 0.05,
                right: size.width * 0.05,
              ),
              child: Container(
                child: Wrap(
                  alignment: WrapAlignment.spaceAround,
                  spacing: 40,
                  runSpacing: 20,
                  children: List.generate(projects.length, (index) {
                    final project = projects[index];
                    return Stack(
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Container(
                            width: 420,
                            decoration: BoxDecoration(
                              color: Color(0xFF344C36),
                              border: Border.all(color: Color(0xFF344C36)),
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: size.width >= 768
                                    ? size.width * 0.02
                                    : size.width * 0.05,
                                right: size.width >= 768
                                    ? size.width * 0.02
                                    : size.width * 0.05,
                                top: size.height * 0.04,
                                bottom: size.height * 0.04,
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    project['name']!,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 25,
                                      color: Color(0xFFFAAD1A),
                                      fontFamily: "font",
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.02),
                                  Column(
                                    children: [
                                      Text(
                                        project['description']!,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontFamily: "font1",
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (project['preview_url'] != null &&
                                      project['preview_url']!.isNotEmpty)
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.02,
                                      ),
                                      child: Container(
                                        height: 40,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(15),
                                          ),
                                          border: Border.all(
                                            color: Color(0xFFFAAD1A),
                                          ),
                                        ),
                                        child: Center(
                                          child: InkWell(
                                            onTap: () {
                                              launchUrl(
                                                Uri.parse(
                                                  project['preview_url']!,
                                                ),
                                              );
                                            },
                                            child: Text(
                                              "View",
                                              style: TextStyle(
                                                color: Color(0xFFFAAD1A),
                                                fontFamily: "font1",
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        if (!isPreviewmode)
                          Positioned(
                            top: 5,
                            right: 5,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tight(Size(28, 28)),
                  visualDensity: VisualDensity.compact,
                                  onPressed: () =>
                                      _showEditDialog(context, index),
                                  icon: Icon(
                                    Icons.edit,
                                    color: Color(0xffFF6500),
                                    size: 20,
                                  ),
                                  tooltip: "Edit",
                                ),
                                IconButton(
                                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tight(Size(28, 28)),
                  visualDensity: VisualDensity.compact,
                                  onPressed: () =>
                                      _deleteProject(context, index),
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                  tooltip: "Delete",
                                ),
                              ],
                            ),
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ),
            SizedBox(height: size.height * 0.02),
            if (!isPreviewmode)
              Padding(
                padding: EdgeInsets.only(right: size.width * 0.05),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    FloatingActionButton(
                      heroTag: null,
                      onPressed: () => _showAddDialog(context),
                      tooltip: "Add Project",
                      backgroundColor: Color(0xffFF6500),
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
            SizedBox(height: size.height * 0.05),
          ],
        );
      },
    );
  }
}
