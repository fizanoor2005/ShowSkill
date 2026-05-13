import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/fixed_alert.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/label_styles.dart';
import 'package:showskill/core/models/fizawork_provider.dart';

final RegExp _portfolioProjectNameReg = RegExp(r'^[A-Za-z0-9 .\-]{3,100}$');

class PortfolioEditableProjectScreen extends StatefulWidget {
  final List<Map<String, dynamic>> projectsList;
  final bool hasProjects;
  final bool forcePreviewMode;
  final ValueChanged<List<Map<String, String>>>? onChanged;

  const PortfolioEditableProjectScreen({
    super.key,
    required this.projectsList,
    required this.hasProjects,
    this.forcePreviewMode = false,
    this.onChanged,
  });

  @override
  State<PortfolioEditableProjectScreen> createState() =>
      _PortfolioEditableProjectScreenState();
}

class _PortfolioEditableProjectScreenState
    extends State<PortfolioEditableProjectScreen> {
  bool _didInitialize = false;
  List<Map<String, String>> _projects = [];

  void _notifyChanged() {
    final payload = _projects
        .map(
          (project) => {
            'name': project['name'] ?? '',
            'description': project['description'] ?? '',
            'preview_url': project['preview_url'] ?? '',
          },
        )
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onChanged?.call(payload);
    });
  }

  @override
  void didUpdateWidget(covariant PortfolioEditableProjectScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.projectsList != widget.projectsList) {
      _didInitialize = false;
    }
  }

  void _initializeProjects() {
    if (_didInitialize) return;
    _projects = widget.projectsList
        .map(
          (project) => {
            'name': (project['name'] ?? '').toString().trim(),
            'description': (project['description'] ?? '').toString().trim(),
            'preview_url': (project['preview_url'] ?? '').toString().trim(),
          },
        )
        .where((project) => (project['name'] ?? '').isNotEmpty)
        .toList();
    _didInitialize = true;
    // Sync initial list to provider so snapshot builder picks edits
    try {
      final provider = Provider.of<FizaProjectsProvider>(context, listen: false);
      final providerList = _projects
          .map((p) => {
                'name': p['name'] ?? '',
                'description': p['description'] ?? '',
                'preview_url': p['preview_url'] ?? '',
              })
          .toList();
      provider.initializeProjects(providerList);
    } catch (_) {}
    _notifyChanged();
  }

  void _showProjectDialog({int? index}) {
    final isEdit = index != null;
    final initial = isEdit ? _projects[index] : null;
    final nameController = TextEditingController(text: initial?['name'] ?? '');
    final descController = TextEditingController(
      text: initial?['description'] ?? '',
    );
    final urlController = TextEditingController(
      text: initial?['preview_url'] ?? '',
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            isEdit ? "Edit Project" : "Add New Project",
            style: const TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r"[A-Za-z0-9 .\-]"),
                      ),
                    ],
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Project Name ',
                              style: kFormLabelStyle,
                            ),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: const OutlineInputBorder(),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 100,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Project name required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 3) return 'Too short (min 3 chars)';
                      if (trimmed.length > 100)
                        return 'Too long (max 100 chars)';
                      if (!_portfolioProjectNameReg.hasMatch(trimmed)) {
                        return 'Invalid characters in project name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: descController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      label: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Description ',
                              style: kFormLabelStyle,
                            ),
                            TextSpan(text: '*', style: kFormRequiredStyle),
                          ],
                        ),
                      ),
                      border: const OutlineInputBorder(),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 500,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Description required';
                      }
                      final trimmed = value.trim();
                      if (trimmed.length < 20) {
                        return 'Too short (min 20 chars)';
                      }
                      if (trimmed.length > 500) {
                        return 'Too long (max 500 chars)';
                      }
                      if (trimmed.contains('<') || trimmed.contains('>')) {
                        return 'Invalid characters in description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: urlController,
                    decoration: const InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      labelText: "Preview URL (optional)",
                      labelStyle: kFormLabelStyle,
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                    ),
                    maxLength: 250,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final uri = Uri.tryParse(value.trim());
                      if (uri == null ||
                          !uri.hasScheme ||
                          uri.host.trim().isEmpty) {
                        return 'Enter a valid URL';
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
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFF6500),
              ),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final updatedProject = {
                    'name': nameController.text.trim(),
                    'description': descController.text.trim(),
                    'preview_url': urlController.text.trim(),
                  };
                  setState(() {
                    if (isEdit) {
                      _projects[index] = updatedProject;
                    } else {
                      _projects.add(updatedProject);
                    }
                  });
                  // Propagate change to provider and show confirmation/error
                  try {
                    final provider = Provider.of<FizaProjectsProvider>(context, listen: false);
                    if (isEdit) {
                      provider.editProject(index, updatedProject['name'] ?? '', updatedProject['description'] ?? '', updatedProject['preview_url'] ?? '');
                    } else {
                      provider.addProject(updatedProject['name'] ?? '', updatedProject['description'] ?? '', updatedProject['preview_url'] ?? '');
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to save project: $e')),
                      );
                    }
                  }
                  _notifyChanged();
                  Navigator.of(context).pop();
                }
              },
              child: Text(
                isEdit ? "Save" : "Add",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteProject(int index) {
    showDialog(
      context: context,
      builder: (context) => wrapWithFixedAlert(
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            "Delete Project",
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: const Text(
            "Are you sure you want to delete this project?",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                setState(() {
                  _projects.removeAt(index);
                });
                try {
                  final provider = Provider.of<FizaProjectsProvider>(context, listen: false);
                  provider.deleteProject(index);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to delete project: $e')),
                    );
                  }
                }
                _notifyChanged();
                Navigator.of(context).pop();
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _initializeProjects();
    final size = MediaQuery.of(context).size;
    final isPreviewMode = widget.forcePreviewMode;
    final isMobile = size.width < 540;
    final projectCardWidth = isMobile
        ? size.width * 0.9
        : size.width < 840
        ? 280.0
        : 320.0;

    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 14 : 20,
          vertical: isMobile ? 24 : 32,
        ),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff013A74), Color(0xff0156A5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white.withOpacity(0.15)),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      Icon(
                        Icons.computer_rounded,
                        color: Colors.white,
                        size: size.width < 222 ? 20 : 28,
                      ),
                      CustomTextAlart(
                        "Projects",
                        style: TextStyle(
                          fontSize: size.width < 540
                              ? size.width < 278
                                    ? 21
                                    : 32
                              : 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      CustomTextAlart(
                        "Made",
                        style: TextStyle(
                          color: const Color(0xff9EFFA6),
                          fontSize: size.width < 540
                              ? size.width < 278
                                    ? 21
                                    : 32
                              : 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const CustomTextAlart(
                  "Selected product and app work",
                  style: TextStyle(
                    color: Color(0xffCBE3FF),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (_projects.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withOpacity(0.18)),
                ),
                child: Text(
                  isPreviewMode
                      ? 'No projects available'
                      : 'No projects added yet',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: isMobile ? 12 : 18,
                runSpacing: isMobile ? 12 : 18,
                children: List.generate(_projects.length, (index) {
                  final project = _projects[index];
                  final projectName = project['name'] ?? 'Project';
                  final projectDescription =
                      project['description'] ?? 'No description available';
                  final previewUrl = project['preview_url'] ?? '';

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Stack(
                      children: [
                        Container(
                          width: projectCardWidth,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xffFFFFFF), Color(0xffEAF4FF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xffB7D6FB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomTextAlart(
                                    projectName,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xff003F7D),
                                      fontSize: 21,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  CustomTextAlart(
                                    projectDescription,
                                    maxLines: 7,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xff2E4566),
                                      fontSize: 16,
                                      height: 1.45,
                                    ),
                                  ),
                                  if (previewUrl.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xffFF6500,
                                        ).withOpacity(0.10),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: const Color(
                                            0xffFF6500,
                                          ).withOpacity(0.35),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.link_rounded,
                                            size: 14,
                                            color: Color(0xffFF6500),
                                          ),
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              previewUrl,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Color(0xff9B3F00),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (!isPreviewMode)
                          Positioned(
                            top: 6,
                            right: 6,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints.tightFor(
                                    width: 28,
                                    height: 28,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () =>
                                      _showProjectDialog(index: index),
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Color(0xffFF6500),
                                    size: 16,
                                  ),
                                  tooltip: "Edit",
                                ),
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints.tightFor(
                                    width: 28,
                                    height: 28,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () => _deleteProject(index),
                                  icon: const Icon(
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
                    ),
                  );
                }),
              ),
            if (!isPreviewMode) ...[
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FloatingActionButton(
                    heroTag: null,
                    onPressed: () => _showProjectDialog(),
                    tooltip: "Add Project",
                    backgroundColor: const Color(0xffFF6500),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
