// // import 'package:cv_builder/uitls/app_colour.dart';
// // import 'package:cv_builder/views/cv_builder_feature/cv_template/template.dart';
// // import 'package:cv_builder/views/cv_builder_feature/cv_template/templates_section.dart';
// // import 'package:flutter/material.dart';

// // class BuildDesktop extends StatefulWidget {
// //   const BuildDesktop({super.key});

// //   @override
// //   State<BuildDesktop> createState() => _BuildDesktopState();
// // }

// // class _BuildDesktopState extends State<BuildDesktop> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(24.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           _buildHeaderSection(titleSize: 32, subtitleSize: 18),
// //           const SizedBox(height: 24),
// //           SizedBox(
// //             height: MediaQuery.of(context).size.height * 0.85,
// //             child: Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Expanded(flex: 3, child: _buildTemplatesGridDesktop()),
// //                 const SizedBox(width: 24),
// //                 Expanded(flex: 2, child: _buildPreviewSectionDesktop()),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildHeaderSection({
// //     required double titleSize,
// //     required double subtitleSize,
// //     bool isMobile = false,
// //   }) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text(
// //           "Choose Your Resume Template",
// //           style: TextStyle(
// //             color: AppColors.textPrimary,
// //             fontSize: titleSize,
// //             fontWeight: FontWeight.w800,
// //             fontFamily: 'Sora',
// //             height: 1.2,
// //           ),
// //         ),
// //         const SizedBox(height: 8),
// //         Text(
// //           "Select from our professionally designed templates to create a resume that stands out to employers",
// //           style: TextStyle(
// //             color: AppColors.textSecondary,
// //             fontSize: subtitleSize,
// //             fontWeight: FontWeight.w400,
// //             fontFamily: 'Sora',
// //             height: 1.5,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildDesktopLayout() {
// //     return Padding(
// //       padding: const EdgeInsets.all(24.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           _buildHeaderSection(titleSize: 32, subtitleSize: 18),
// //           const SizedBox(height: 24),
// //           SizedBox(
// //             height: MediaQuery.of(context).size.height * 0.85,
// //             child: Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Expanded(flex: 3, child: _buildTemplatesGridDesktop()),
// //                 const SizedBox(width: 24),
// //                 Expanded(flex: 2, child: _buildPreviewSectionDesktop()),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildTemplatesGridDesktop() {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Expanded(
// //           child: GridView.builder(
// //             shrinkWrap: true,
// //             physics: const AlwaysScrollableScrollPhysics(),
// //             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //               crossAxisCount: 2,
// //               mainAxisSpacing: 20,
// //               crossAxisSpacing: 20,
// //               childAspectRatio: 0.55,
// //             ),
// //             itemCount: TemplateCategory.templates.length,
// //             itemBuilder: (context, index) {
// //               final template = TemplateCategory.templates[index];
// //               return _buildTemplateCard(
// //                 template: template,
// //                 index: index,
// //                 isMobile: false,
// //               );
// //             },
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildTemplateCard({
// //     required Template template,
// //     required int index,
// //     required bool isMobile,
// //   }) {
// //     final selected = widget.selectedTemplateIndex == template.id;

// //     return GestureDetector(
// //       onTap: () {
// //         print(
// //           "🎯 Template card tapped - ID: ${template.id}, Title: ${template.title}",
// //         );
// //         widget.onTemplateSelected(template.id);
// //         setState(() {});
// //       },
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 300),
// //         decoration: BoxDecoration(
// //           color: AppColors.backgroundWhite,
// //           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
// //           border: Border.all(
// //             color: selected ? AppColors.primaryPurple : AppColors.borderColor,
// //             width: selected ? 2.5 : 1,
// //           ),
// //           boxShadow: [
// //             if (selected)
// //               BoxShadow(
// //                 color: AppColors.primaryPurple.withOpacity(0.15),
// //                 blurRadius: 12,
// //                 spreadRadius: 2,
// //                 offset: const Offset(0, 4),
// //               ),
// //             BoxShadow(
// //               color: Colors.grey.shade100,
// //               blurRadius: 4,
// //               offset: const Offset(0, 2),
// //             ),
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.stretch,
// //           children: [
// //             // Template Preview Image
// //             SizedBox(
// //               height: isMobile ? 240 : 320,
// //               child: ClipRRect(
// //                 borderRadius: const BorderRadius.only(
// //                   topLeft: Radius.circular(AppSizes.borderRadius),
// //                   topRight: Radius.circular(AppSizes.borderRadius),
// //                 ),
// //                 child: Image.asset(
// //                   template.imagePath,
// //                   fit: BoxFit.contain,
// //                   width: double.infinity,
// //                   height: double.infinity,
// //                   errorBuilder: (context, error, stackTrace) {
// //                     return Container(
// //                       color: _getTemplateColor(template.id).withOpacity(0.1),
// //                       child: Center(
// //                         child: Column(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: [
// //                             Icon(
// //                               Icons.description_outlined,
// //                               size: isMobile ? 50 : 60,
// //                               color: _getTemplateColor(
// //                                 template.id,
// //                               ).withOpacity(0.6),
// //                             ),
// //                             const SizedBox(height: 12),
// //                             Text(
// //                               template.title,
// //                               style: TextStyle(
// //                                 color: _getTemplateColor(template.id),
// //                                 fontSize: isMobile ? 16 : 18,
// //                                 fontWeight: FontWeight.w600,
// //                                 fontFamily: 'Sora',
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     );
// //                   },
// //                 ),
// //               ),
// //             ),
// //             // Template Info
// //             Padding(
// //               padding: EdgeInsets.all(isMobile ? 18 : 22),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(
// //                     template.title,
// //                     style: TextStyle(
// //                       fontSize: isMobile ? 18 : 20,
// //                       fontWeight: FontWeight.w700,
// //                       fontFamily: 'Sora',
// //                       color: AppColors.textPrimary,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 10),
// //                   Container(
// //                     padding: const EdgeInsets.symmetric(
// //                       horizontal: 16,
// //                       vertical: 8,
// //                     ),
// //                     decoration: BoxDecoration(
// //                       color: selected
// //                           ? AppColors.primaryPurple.withOpacity(0.1)
// //                           : AppColors.lightGrey,
// //                       borderRadius: BorderRadius.circular(20),
// //                       border: Border.all(
// //                         color: selected
// //                             ? AppColors.primaryPurple.withOpacity(0.3)
// //                             : AppColors.mediumGrey,
// //                       ),
// //                     ),
// //                     child: Text(
// //                       template.tag,
// //                       style: TextStyle(
// //                         color: selected
// //                             ? AppColors.primaryPurple
// //                             : AppColors.textSecondary,
// //                         fontSize: isMobile ? 12 : 14,
// //                         fontWeight: FontWeight.w600,
// //                         fontFamily: 'Sora',
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 14),
// //                   Text(
// //                     template.subtitle,
// //                     maxLines: 3,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: TextStyle(
// //                       fontSize: isMobile ? 14 : 15,
// //                       color: AppColors.textSecondary,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 18),
// //                   SizedBox(
// //                     width: double.infinity,
// //                     child: InkWell(
// //                       onTap: () {
// //                         widget.onTemplateSelected(template.id);
// //                         setState(() {});
// //                       },
// //                       child: Container(
// //                         padding: EdgeInsets.symmetric(
// //                           vertical: isMobile ? 14 : 16,
// //                         ),
// //                         decoration: BoxDecoration(
// //                           color: selected
// //                               ? AppColors.primaryPurple
// //                               : AppColors.lightGrey,
// //                           borderRadius: BorderRadius.circular(10),
// //                           border: Border.all(
// //                             color: selected
// //                                 ? AppColors.primaryPurple
// //                                 : AppColors.mediumGrey,
// //                           ),
// //                         ),
// //                         child: Text(
// //                           selected ? 'Selected' : 'Select Template',
// //                           textAlign: TextAlign.center,
// //                           style: TextStyle(
// //                             fontSize: isMobile ? 15 : 16,
// //                             fontWeight: FontWeight.w600,
// //                             color: selected
// //                                 ? Colors.white
// //                                 : AppColors.textSecondary,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Color _getTemplateColor(int templateId) {
// //     final colors = [
// //       AppColors.primaryPurple,
// //       AppColors.primaryOrange,
// //       const Color(0xFF00A86B), // Green
// //       const Color(0xFF2196F3), // Blue
// //       const Color(0xFF9C27B0), // Purple
// //       const Color(0xFFF44336), // Red
// //       const Color(0xFF607D8B), // Blue Grey
// //       const Color(0xFFFF9800), // Amber
// //       const Color(0xFF795548), // Brown
// //       const Color(0xFF009688), // Teal
// //     ];
// //     return colors[templateId % colors.length];
// //   }

// //   Widget _buildPreviewSectionDesktop() {
// //     return Container(
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(AppSizes.borderRadius),
// //         border: Border.all(color: AppColors.borderColor),
// //         color: AppColors.backgroundWhite,
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.grey.shade100,
// //             blurRadius: 12,
// //             offset: const Offset(0, 6),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           // Preview Header
// //           Container(
// //             height: 80,
// //             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
// //             decoration: BoxDecoration(
// //               color: _getPreviewHeaderColor(),
// //               borderRadius: const BorderRadius.only(
// //                 topLeft: Radius.circular(AppSizes.borderRadius),
// //                 topRight: Radius.circular(AppSizes.borderRadius),
// //               ),
// //             ),
// //             child: Row(
// //               children: [
// //                 Container(
// //                   padding: const EdgeInsets.all(8),
// //                   decoration: BoxDecoration(
// //                     color: Colors.white.withOpacity(0.2),
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                   child: const Icon(
// //                     Icons.visibility,
// //                     color: Colors.white,
// //                     size: 24,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 16),
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Text(
// //                         'LIVE PREVIEW',
// //                         style: TextStyle(
// //                           color: Colors.white.withOpacity(0.9),
// //                           fontSize: 10,
// //                           fontWeight: FontWeight.w600,
// //                           fontFamily: 'Sora',
// //                           letterSpacing: 1.2,
// //                         ),
// //                       ),
// //                       const SizedBox(height: 4),
// //                       Text(
// //                         _getPreviewTitle(),
// //                         style: const TextStyle(
// //                           color: Colors.white,
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.w700,
// //                           fontFamily: 'Sora',
// //                         ),
// //                         maxLines: 1,
// //                         overflow: TextOverflow.ellipsis,
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           // Preview Content
// //           Expanded(
// //             child: SingleChildScrollView(
// //               physics: const BouncingScrollPhysics(),
// //               child: Padding(
// //                 padding: const EdgeInsets.all(20.0),
// //                 child: _buildTemplatePreview(widget.selectedTemplateIndex),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'package:cv_builder/uitls/app_colour.dart';
// import 'package:cv_builder/views/cv_builder_feature/cv_template/template.dart';
// import 'package:cv_builder/views/cv_builder_feature/cv_template/templates_section.dart';
// import 'package:flutter/material.dart';

// class BuildDesktop extends StatefulWidget {
//   final int? selectedTemplateIndex;
//   final Function(int) onTemplateSelected;

//   const BuildDesktop({
//     super.key,
//     this.selectedTemplateIndex,
//     required this.onTemplateSelected,
//   });

//   @override
//   State<BuildDesktop> createState() => _BuildDesktopState();
// }

// class _BuildDesktopState extends State<BuildDesktop> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(24.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildHeaderSection(titleSize: 32, subtitleSize: 18),
//           const SizedBox(height: 24),
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.85,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(flex: 3, child: _buildTemplatesGridDesktop()),
//                 const SizedBox(width: 24),
//                 Expanded(flex: 2, child: _buildPreviewSectionDesktop()),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderSection({
//     required double titleSize,
//     required double subtitleSize,
//     bool isMobile = false,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Choose Your Resume Template",
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: titleSize,
//             fontWeight: FontWeight.w800,
//             fontFamily: 'Sora',
//             height: 1.2,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           "Select from our professionally designed templates to create a resume that stands out to employers",
//           style: TextStyle(
//             color: AppColors.textSecondary,
//             fontSize: subtitleSize,
//             fontWeight: FontWeight.w400,
//             fontFamily: 'Sora',
//             height: 1.5,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTemplatesGridDesktop() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: GridView.builder(
//             shrinkWrap: true,
//             physics: const AlwaysScrollableScrollPhysics(),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               mainAxisSpacing: 20,
//               crossAxisSpacing: 20,
//               childAspectRatio: 0.55,
//             ),
//             itemCount: TemplateCategory.templates.length,
//             itemBuilder: (context, index) {
//               final template = TemplateCategory.templates[index];
//               return _buildTemplateCard(
//                 template: template,
//                 index: index,
//                 isMobile: false,
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTemplateCard({
//     required Template template,
//     required int index,
//     required bool isMobile,
//   }) {
//     final selected = widget.selectedTemplateIndex == template.id;

//     return GestureDetector(
//       onTap: () {
//         widget.onTemplateSelected(template.id);
//         setState(() {});
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         decoration: BoxDecoration(
//           color: AppColors.backgroundWhite,
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           border: Border.all(
//             color: selected ? AppColors.primaryPurple : AppColors.borderColor,
//             width: selected ? 2.5 : 1,
//           ),
//           boxShadow: [
//             if (selected)
//               BoxShadow(
//                 color: AppColors.primaryPurple.withOpacity(0.15),
//                 blurRadius: 12,
//                 spreadRadius: 2,
//                 offset: const Offset(0, 4),
//               ),
//             BoxShadow(
//               color: Colors.grey.shade100,
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Template Preview Image
//             SizedBox(
//               height: isMobile ? 240 : 320,
//               child: ClipRRect(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(AppSizes.borderRadius),
//                   topRight: Radius.circular(AppSizes.borderRadius),
//                 ),
//                 child: Image.asset(
//                   template.imagePath,
//                   fit: BoxFit.contain,
//                   width: double.infinity,
//                   height: double.infinity,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: _getTemplateColor(template.id).withOpacity(0.1),
//                       child: Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(
//                               Icons.description_outlined,
//                               size: isMobile ? 50 : 60,
//                               color: _getTemplateColor(
//                                 template.id,
//                               ).withOpacity(0.6),
//                             ),
//                             const SizedBox(height: 12),
//                             Text(
//                               template.title,
//                               style: TextStyle(
//                                 color: _getTemplateColor(template.id),
//                                 fontSize: isMobile ? 16 : 18,
//                                 fontWeight: FontWeight.w600,
//                                 fontFamily: 'Sora',
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             // Template Info
//             Padding(
//               padding: EdgeInsets.all(isMobile ? 18 : 22),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     template.title,
//                     style: TextStyle(
//                       fontSize: isMobile ? 18 : 20,
//                       fontWeight: FontWeight.w700,
//                       fontFamily: 'Sora',
//                       color: AppColors.textPrimary,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       color: selected
//                           ? AppColors.primaryPurple.withOpacity(0.1)
//                           : AppColors.lightGrey,
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: selected
//                             ? AppColors.primaryPurple.withOpacity(0.3)
//                             : AppColors.mediumGrey,
//                       ),
//                     ),
//                     child: Text(
//                       template.tag,
//                       style: TextStyle(
//                         color: selected
//                             ? AppColors.primaryPurple
//                             : AppColors.textSecondary,
//                         fontSize: isMobile ? 12 : 14,
//                         fontWeight: FontWeight.w600,
//                         fontFamily: 'Sora',
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   Text(
//                     template.subtitle,
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: isMobile ? 14 : 15,
//                       color: AppColors.textSecondary,
//                     ),
//                   ),
//                   const SizedBox(height: 18),
//                   SizedBox(
//                     width: double.infinity,
//                     child: InkWell(
//                       onTap: () {
//                         widget.onTemplateSelected(template.id);
//                         setState(() {});
//                       },
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                           vertical: isMobile ? 14 : 16,
//                         ),
//                         decoration: BoxDecoration(
//                           color: selected
//                               ? AppColors.primaryPurple
//                               : AppColors.lightGrey,
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border.all(
//                             color: selected
//                                 ? AppColors.primaryPurple
//                                 : AppColors.mediumGrey,
//                           ),
//                         ),
//                         child: Text(
//                           selected ? 'Selected' : 'Select Template',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: isMobile ? 15 : 16,
//                             fontWeight: FontWeight.w600,
//                             color: selected
//                                 ? Colors.white
//                                 : AppColors.textSecondary,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Color _getTemplateColor(int templateId) {
//     final colors = [
//       AppColors.primaryPurple,
//       AppColors.primaryOrange,
//       const Color(0xFF00A86B), // Green
//       const Color(0xFF2196F3), // Blue
//       const Color(0xFF9C27B0), // Purple
//       const Color(0xFFF44336), // Red
//       const Color(0xFF607D8B), // Blue Grey
//       const Color(0xFFFF9800), // Amber
//       const Color(0xFF795548), // Brown
//       const Color(0xFF009688), // Teal
//     ];
//     return colors[templateId % colors.length];
//   }

//   Widget _buildPreviewSectionDesktop() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//         border: Border.all(color: AppColors.borderColor),
//         color: AppColors.backgroundWhite,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade100,
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Preview Header
//           Container(
//             height: 80,
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//             decoration: BoxDecoration(
//               color: AppColors.primaryPurple,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(AppSizes.borderRadius),
//                 topRight: Radius.circular(AppSizes.borderRadius),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Icon(
//                     Icons.visibility,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'LIVE PREVIEW',
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.9),
//                           fontSize: 10,
//                           fontWeight: FontWeight.w600,
//                           fontFamily: 'Sora',
//                           letterSpacing: 1.2,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         widget.selectedTemplateIndex != null
//                             ? TemplateCategory
//                                   .templates[widget.selectedTemplateIndex!]
//                                   .title
//                             : '',
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           fontFamily: 'Sora',
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Preview Content
//           Expanded(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: widget.selectedTemplateIndex != null
//                     ? Text(
//                         'Preview of ${TemplateCategory.templates[widget.selectedTemplateIndex!].title}',
//                       )
//                     : const Center(child: Text('No template selected')),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:showskill/core/uitls/app_colour.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/template.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/widget/app_sizes.dart';

class BuildDesktop extends StatefulWidget {
  final int? selectedTemplateIndex;
  final Function(int) onTemplateSelected;

  const BuildDesktop({
    super.key,
    this.selectedTemplateIndex,
    required this.onTemplateSelected,
  });

  @override
  State<BuildDesktop> createState() => _BuildDesktopState();
}

class _BuildDesktopState extends State<BuildDesktop> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedTemplateIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(titleSize: 32, subtitleSize: 18),
          const SizedBox(height: 24),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.85,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildTemplatesGridDesktop()),
                const SizedBox(width: 24),
                Expanded(flex: 2, child: _buildPreviewSectionDesktop()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection({
    required double titleSize,
    required double subtitleSize,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose your resume template.',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            fontFamily: 'Sora',
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Pick a design. Fill in your details. Download and get hired.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: subtitleSize,
            fontWeight: FontWeight.w400,
            fontFamily: 'Sora',
          ),
        ),
      ],
    );
  }

  Widget _buildTemplatesGridDesktop() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: 0.55,
      ),
      itemCount: TemplateCategory.templates.length,
      itemBuilder: (context, index) {
        final template = TemplateCategory.templates[index];
        return _buildTemplateCard(template: template, index: index);
      },
    );
  }

  Widget _buildTemplateCard({required Template template, required int index}) {
    final selected = _selectedIndex == template.id;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = template.id;
        });
        widget.onTemplateSelected(template.id);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          border: Border.all(
            color: selected ? AppColors.primaryPurple : AppColors.borderColor,
            width: selected ? 2.5 : 1,
          ),
          boxShadow: [
            if (selected)
              BoxShadow(
                color: AppColors.primaryPurple.withOpacity(0.15),
                blurRadius: 12,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Template Image
            SizedBox(
              height: 320,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSizes.borderRadius),
                  topRight: Radius.circular(AppSizes.borderRadius),
                ),
                child: Image.asset(
                  template.imagePath,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: _getTemplateColor(template.id).withOpacity(0.1),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.description_outlined,
                              size: 60,
                              color: _getTemplateColor(
                                template.id,
                              ).withOpacity(0.6),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              template.title,
                              style: TextStyle(
                                color: _getTemplateColor(template.id),
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Sora',
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Sora',
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primaryPurple.withOpacity(0.1)
                          : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected
                            ? AppColors.primaryPurple.withOpacity(0.3)
                            : AppColors.mediumGrey,
                      ),
                    ),
                    child: Text(
                      template.tag,
                      style: TextStyle(
                        color: selected
                            ? AppColors.primaryPurple
                            : AppColors.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Sora',
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    template.subtitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedIndex = template.id;
                        });
                        widget.onTemplateSelected(template.id);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.primaryPurple
                              : AppColors.lightGrey,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected
                                ? AppColors.primaryPurple
                                : AppColors.mediumGrey,
                          ),
                        ),
                        child: Text(
                          selected ? 'Selected' : 'Select Template',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? Colors.white
                                : AppColors.textSecondary,
                          ),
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
    );
  }

  Color _getTemplateColor(int templateId) {
    final colors = [
      AppColors.primaryPurple,
      AppColors.primaryOrange,
      const Color(0xFF00A86B),
      const Color(0xFF2196F3),
      const Color(0xFF9C27B0),
      const Color(0xFFF44336),
      const Color(0xFF607D8B),
      const Color(0xFFFF9800),
      const Color(0xFF795548),
      const Color(0xFF009688),
    ];
    return colors[templateId % colors.length];
  }

  Widget _buildPreviewSectionDesktop() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        border: Border.all(color: AppColors.borderColor),
        color: AppColors.backgroundWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.primaryPurple,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSizes.borderRadius),
                topRight: Radius.circular(AppSizes.borderRadius),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.visibility,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LIVE PREVIEW',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Sora',
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _selectedIndex != null
                            ? TemplateCategory.templates[_selectedIndex!].title
                            : '',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Sora',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: _selectedIndex != null
                    ? Text(
                        'Preview of ${TemplateCategory.templates[_selectedIndex!].title}',
                      )
                    : const Center(child: Text('No template selected')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
