
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/models/kabeerworkprovider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';

// Shared project validators
final RegExp _projNameReg = RegExp(r'^[A-Za-z0-9 .\-]{3,100}$');
final RegExp _projDescReg = RegExp(r'^[A-Za-z0-9.,!?\-() ]{20,500}$');

class KabeerProjectsSection extends StatelessWidget {
  final Size size;
  final GlobalKey projectsKey;
  final List<Map<String, dynamic>> projectsList;
  final bool isPreviewmode;

  const KabeerProjectsSection({
    super.key,
    required this.size,
    required this.projectsKey,
    required this.projectsList,
    this.isPreviewmode = false,
  });

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        Provider.of<KabeerProjectsProvider>(context, listen: false)
            .initializeProjects(projectsList);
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
    final provider = Provider.of<KabeerProjectsProvider>(context, listen: false);
    final nameController = TextEditingController();
    final descController = TextEditingController();
    final previewUrlController = TextEditingController();
    final githubUrlController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
                    labelText: "Project Name",
                    labelStyle: kFormLabelStyle.copyWith(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r"[\p{L}0-9\.,!\?\-() ]", unicode: true),
                    ),
                  ],
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Description",
                    labelStyle: kFormLabelStyle.copyWith(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                  controller: previewUrlController,
                  decoration: InputDecoration(
                    labelText: "Preview URL (optional)",
                    labelStyle: kFormLabelStyle.copyWith(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                // SizedBox(height: 10),
                // TextFormField(
                //   controller: githubUrlController,
                //   decoration: InputDecoration(
                //     labelText: "GitHub URL (optional)",
                //     labelStyle: kFormLabelStyle.copyWith(color: Colors.grey.shade700),
                //     border: OutlineInputBorder(
                //       borderSide: BorderSide(color: Colors.grey.shade400),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderSide: BorderSide(color: Color(0xff7c2824), width: 2),
                //     ),
                //     enabledBorder: OutlineInputBorder(
                //       borderSide: BorderSide(color: Colors.grey.shade400),
                //     ),
                //   ),
                //   maxLength: 200,
                //   validator: (value) {
                //     if (value == null || value.trim().isEmpty) return null;
                //     final v = value.trim();
                //     if (v.length > 200) return 'URL too long (max 200 chars)';
                //     final uri = Uri.tryParse(v);
                //     if (uri == null || !(uri.isAbsolute && (uri.scheme == 'http' || uri.scheme == 'https'))) {
                //       return 'Enter a valid URL (http/https)';
                //     }
                //     return null;
                //   },
                // ),
              
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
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
                  previewUrlController.text.trim(),
                  githubUrlController.text.trim(),
                );
                context.pop();
              }
            },
            child: Text(
              "Add",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, int index) {
    final provider = Provider.of<KabeerProjectsProvider>(context, listen: false);
    final projects = provider.projectsList;
    
    if (index < 0 || index >= projects.length) return;
    
    final nameController = TextEditingController(text: projects[index]['name']);
    final descController = TextEditingController(text: projects[index]['description']);
    final previewUrlController = TextEditingController(text: projects[index]['preview_url'] ?? '');
    final githubUrlController = TextEditingController(text: projects[index]['github_url'] ?? '');
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
                    labelText: "Project Name",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r"[\p{L}0-9\.,!\?\-() ]", unicode: true),
                    ),
                  ],
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Description",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                  controller: previewUrlController,
                  decoration: InputDecoration(
                    labelText: "Preview URL",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
                SizedBox(height: 10),
                TextFormField(
                  controller: githubUrlController,
                  decoration: InputDecoration(
                    labelText: "GitHub URL",
                    labelStyle: TextStyle(color: Colors.grey.shade700),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xffFF6500), width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade400),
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
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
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
                  previewUrlController.text.trim(),
                  githubUrlController.text.trim(),
                );
                context.pop();
              }
            },
            child: Text(
              "Save",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _deleteProject(BuildContext context, int index) {
    final provider = Provider.of<KabeerProjectsProvider>(context, listen: false);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
          style: TextStyle(fontSize: 16, color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              provider.deleteProject(index);
              context.pop();
            },
            child: Text(
              "Delete",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KabeerProjectsProvider>(
      builder: (context, provider, child) {
        final projects = provider.projectsList;
        
        return Column(
          children: [
            Container(
              child: size.width >= 768
                  ? Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: size.height * 0.04),
                          child: Container(
                            key: projectsKey,
                            height: 60,
                            width: 300,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: size.height * 0.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.work_outline,
                                    size: 40,
                                    color: Color(0xff7c2824),
                                  ),
                                  SizedBox(width: size.width * 0.03),
                                  Text(
                                    "Projects",
                                    style: TextStyle(
                                      color: Color(0xff7c2824),
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 30,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          child: Column(
                            children: [
                              Container(
                                width: size.width * 0.95,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.08,
                                        bottom: size.height * 0.08,
                                      ),
                                      child: Container(
                                        width: size.width * 0.85,
                                        decoration: BoxDecoration(
                                          color: Color(0xff7c2824).withOpacity(0.8),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: size.height * 0.04,
                                            bottom: size.height * 0.04,
                                            left: size.width * 0.04,
                                            right: size.width * 0.04,
                                          ),
                                          child: Wrap(
                                            spacing: size.width * 0.02,
                                            runSpacing: size.height * 0.04,
                                            alignment: WrapAlignment.center,
                                            children: List.generate(projects.length, (index) {
                                              final project = projects[index];
                                              String previewUrl = project['preview_url']?.toString() ?? '';
                                              String githubUrl = project['github_url']?.toString() ?? '';
                                              bool hasPreviewUrl = previewUrl.isNotEmpty;
                                              bool hasGithubUrl = githubUrl.isNotEmpty;
                                              
                                              return Stack(
                                                children: [
                                                  Container(
                                                    width: 350,
                                                    decoration: BoxDecoration(
                                                      color: Color(0xffFDEDCD),
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    child: Padding(
                                                      padding: EdgeInsets.only(
                                                        top: size.height * 0.04,
                                                        left: size.width * 0.02,
                                                        right: size.width * 0.02,
                                                        bottom: size.height * 0.04,
                                                      ),
                                                      child: Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          // Project Name
                                                          Text(
                                                            project['name']!,
                                                            style: TextStyle(
                                                              fontSize: 25,
                                                              fontWeight: FontWeight.bold,
                                                              color: Color(0xff7c2824),
                                                              fontFamily: 'Montserrat',
                                                            ),
                                                            textAlign: TextAlign.center,
                                                          ),
                                                          
                                                          SizedBox(height: size.height * 0.02),
                                                          
                                                          // Project Description
                                                          Column(
                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                project['description']!,
                                                                style: TextStyle(
                                                                  fontSize: 15,
                                                                  color: Colors.black87,
                                                                  fontFamily: 'opensans'
                                                                ),
                                                                textAlign: TextAlign.start,
                                                              ),
                                                              
                                                              SizedBox(height: size.height * 0.04),
                                                              
                                                              // Buttons Row
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                  // Preview Button
                                                                  if(hasPreviewUrl)
                                                                  InkWell(
                                                                    onTap: () {
                                                                      launchUrl(Uri.parse(project['preview_url']!));
                                                                    },
                                                                    child: Container(
                                                                      height: 40,
                                                                      width: 100,
                                                                      decoration: BoxDecoration(
                                                                        color: Color(0xffFDEDCD),
                                                                        borderRadius: BorderRadius.circular(40),
                                                                        border: Border.all(
                                                                          color: Color(0xff7c2824),
                                                                          width: 1,
                                                                        ),
                                                                      ),
                                                                      child: Center(
                                                                        child: Text(
                                                                          'View',
                                                                          style: TextStyle(
                                                                            fontFamily: 'Montserrat',
                                                                            color: Color(0xff7c2824),
                                                                            fontSize: 16,
                                                                            fontWeight: FontWeight.bold
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  
                                                                  SizedBox(width: hasPreviewUrl && hasGithubUrl ? 10 : 0),
                                                                  
                                                                  // GitHub Button
                                                                  // if(hasGithubUrl)
                                                                  // InkWell(
                                                                  //   onTap: () {
                                                                  //     launchUrl(Uri.parse(project['github_url']!));
                                                                  //   },
                                                                  //   child: Container(
                                                                  //     height: 40,
                                                                  //     width: 100,
                                                                  //     decoration: BoxDecoration(
                                                                  //       color: Color(0xffFDEDCD),
                                                                  //       borderRadius: BorderRadius.circular(40),
                                                                  //       border: Border.all(
                                                                  //         color: Color(0xff7c2824),
                                                                  //         width: 1,
                                                                  //       ),
                                                                  //     ),
                                                                  //     child: Center(
                                                                  //       child: Text(
                                                                  //         'GitHub',
                                                                  //         style: TextStyle(
                                                                  //           fontFamily: 'Montserrat',
                                                                  //           color: Color(0xff7c2824),
                                                                  //           fontSize: 16,
                                                                  //           fontWeight: FontWeight.bold
                                                                  //         ),
                                                                  //       ),
                                                                  //     ),
                                                                  //   ),
                                                                  // ),
                                                               
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  
                                                  // Edit/Delete buttons (only in edit mode)
                                                  if(!isPreviewmode)
                                                  Positioned(
                                                    top: 0,
                                                    right: 5,
                                                    child: Row(
                                                      children: [
                                                        IconButton(
                                                          onPressed: () => _showEditDialog(context, index),
                                                          icon: Icon(Icons.edit, color: Color(0xffFF6500), size: 20),
                                                          tooltip: "Edit",
                                                        ),
                                                        IconButton(
                                                          onPressed: () => _deleteProject(context, index),
                                                          icon: Icon(Icons.delete, color: Colors.red, size: 20),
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
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: size.height * 0.04),
                          child: Container(
                            key: projectsKey,
                            width: 200,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: size.height * 0.01,
                                bottom: size.height * 0.01,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: size.height * 0.00),
                                    child: Icon(
                                      Icons.work_outline,
                                      size: 30,
                                      color: Color(0xff7c2824),
                                    ),
                                  ),
                                  SizedBox(width: size.width * 0.03),
                                  Text(
                                    "Projects",
                                    style: TextStyle(
                                      color: Color(0xff7c2824),
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 30,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          child: Column(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: size.height * 0.04,
                                        bottom: size.height * 0.04,
                                      ),
                                      child: Container(
                                        width: size.width * 0.9,
                                        decoration: BoxDecoration(
                                          color: Color(0xff7c2824).withOpacity(0.8),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: size.height * 0.04,
                                                bottom: size.height * 0.04,
                                                left: size.width * 0.04,
                                                right: size.width * 0.04,
                                              ),
                                              child: Wrap(
                                                alignment: WrapAlignment.center,
                                                spacing: size.width * 0.02,
                                                runSpacing: size.height * 0.02,
                                                children: List.generate(projects.length, (index) {
                                                  final project = projects[index];
                                                  String previewUrl = project['preview_url']?.toString() ?? '';
                                                  String githubUrl = project['github_url']?.toString() ?? '';
                                                  bool hasPreviewUrl = previewUrl.isNotEmpty;
                                                  bool hasGithubUrl = githubUrl.isNotEmpty;
                                                  
                                                  return Stack(
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.only(
                                                          top: size.height * 0.02,
                                                          bottom: size.height * 0.02,
                                                        ),
                                                        child: Container(
                                                          width: size.width * 0.8,
                                                          decoration: BoxDecoration(
                                                            color: Color(0xffFDEDCD),
                                                            borderRadius: BorderRadius.circular(20),
                                                          ),
                                                          child: Padding(
                                                            padding: EdgeInsets.only(
                                                              top: size.height * 0.04,
                                                              left: size.width * 0.02,
                                                              right: size.width * 0.02,
                                                              bottom: size.height * 0.04,
                                                            ),
                                                            child: Column(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                              children: [
                                                                // Project Name
                                                                Text(
                                                                  project['name']!,
                                                                  style: TextStyle(
                                                                    fontSize: 20,
                                                                    fontWeight: FontWeight.bold,
                                                                    color: Color(0xff7c2824),
                                                                    fontFamily: 'Montserrat'
                                                                  ),
                                                                  textAlign: TextAlign.center,
                                                                ),
                                                                
                                                                SizedBox(height: size.height * 0.02),
                                                                
                                                                // Project Description
                                                                Column(
                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Padding(
                                                                      padding: EdgeInsets.only(
                                                                        left: size.width*0.02,
                                                                        right: size.width*0.02
                                                                      ),
                                                                      child: Text(
                                                                        project['description']!,
                                                                        style: TextStyle(
                                                                          fontSize: 16,
                                                                          color: Colors.black87,
                                                                          fontFamily: 'opensans'
                                                                        ),
                                                                        
                                                                      ),
                                                                    ),
                                                                    
                                                                    SizedBox(height: size.height * 0.02),
                                                                    
                                                                    // Buttons Row
                                                                    Row(
                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                      children: [
                                                                        // Preview Button
                                                                        if(hasPreviewUrl)
                                                                        InkWell(
                                                                          onTap: () {
                                                                            launchUrl(Uri.parse(project['preview_url']!));
                                                                          },
                                                                          child: Container(
                                                                            height: 35,
                                                                            width: 90,
                                                                            decoration: BoxDecoration(
                                                                              color: Color(0xffFDEDCD),
                                                                              borderRadius: BorderRadius.circular(40),
                                                                              border: Border.all(
                                                                                color: Color(0xff7c2824),
                                                                                width: 1,
                                                                              ),
                                                                            ),
                                                                            child: Center(
                                                                              child: Text(
                                                                                'View',
                                                                                style: TextStyle(
                                                                                  fontFamily: 'Montserrat',
                                                                                  color: Color(0xff7c2824),
                                                                                  fontSize: 14,
                                                                                  fontWeight: FontWeight.bold
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        
                                                                        SizedBox(width: hasPreviewUrl && hasGithubUrl ? 10 : 0),
                                                                        
                                                                        // GitHub Button
                                                                        // if(hasGithubUrl)
                                                                        // InkWell(
                                                                        //   onTap: () {
                                                                        //     launchUrl(Uri.parse(project['github_url']!));
                                                                        //   },
                                                                        //   child: Container(
                                                                        //     height: 35,
                                                                        //     width: 90,
                                                                        //     decoration: BoxDecoration(
                                                                        //       color: Color(0xffFDEDCD),
                                                                        //       borderRadius: BorderRadius.circular(40),
                                                                        //       border: Border.all(
                                                                        //         color: Color(0xff7c2824),
                                                                        //         width: 1,
                                                                        //       ),
                                                                        //     ),
                                                                        //     child: Center(
                                                                        //       child: Text(
                                                                        //         'GitHub',
                                                                        //         style: TextStyle(
                                                                        //           fontFamily: 'Montserrat',
                                                                        //           color: Color(0xff7c2824),
                                                                        //           fontSize: 14,
                                                                        //           fontWeight: FontWeight.bold
                                                                        //         ),
                                                                        //       ),
                                                                        //     ),
                                                                        //   ),
                                                                        // ),
                                                                     
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      
                                                      // Edit/Delete buttons (only in edit mode)
                                                      if(!isPreviewmode)
                                              Positioned(
                            top: 20,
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
                                    size: 16,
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
                                    size: 16,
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
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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
          ],
        );
      },
    );
  }
}
