// import 'package:cv_builder/uitls/app_colour.dart';
// import 'package:cv_builder/views/cv_builder_feature/cv_template/template.dart';
// import 'package:cv_builder/views/cv_builder_feature/cv_template/templates_section.dart';
// import 'package:flutter/material.dart';

// class BuildMobile extends StatefulWidget {
//   final int? selectedTemplateIndex;
//   final Function(int) onTemplateSelected;

//   const BuildMobile({
//     super.key,
//     this.selectedTemplateIndex,
//     required this.onTemplateSelected,
//   });

//   @override
//   State<BuildMobile> createState() => _BuildMobileState();
// }

// class _BuildMobileState extends State<BuildMobile> {
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildHeaderSection(
//               titleSize: 24,
//               subtitleSize: 16,
//               isMobile: true,
//             ),
//             const SizedBox(height: 20),
//             _buildTemplatesList(),
//             const SizedBox(height: 24),
//             // _buildPreviewSection(
//             //   previewHeight: 300,
//             //   titleSize: 20,
//             //   isMobile: true,
//             // ),
//           ],
//         ),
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

//   Widget _buildTemplatesList() {
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: TemplateCategory.templates.length,
//       itemBuilder: (context, index) {
//         return Container(
//           margin: const EdgeInsets.only(bottom: 16),
//           child: _buildTemplateCard(
//             template: TemplateCategory.templates[index],
//             index: index,
//             isMobile: true,
//           ),
//         );
//       },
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
//         print("🎯 Template clicked: ${template.id}");
//         widget.onTemplateSelected(template.id); // PREVIEW SHOW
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
//             // IMAGE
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
//                 ),
//               ),
//             ),

//             // INFO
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

//                   // SELECT BUTTON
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

//   // Widget _buildTemplateCard({
//   //   required Template template,
//   //   required int index,
//   //   required bool isMobile,
//   // }) {
//   //   final selected = widget.selectedTemplateIndex == template.id;
//   //   // final isHovered = _hoveredCardIndex == index;
//   //   return MouseRegion(
//   //     // onEnter: (_) => setState(() => _hoveredCardIndex = index),
//   //     // onExit: (_) => setState(() => _hoveredCardIndex = -1),
//   //     child: GestureDetector(
//   //       onTap: () {
//   //         print(
//   //           "🎯 Template card tapped - ID: ${template.id}, Title: ${template.title}",
//   //         );
//   //         widget.onTemplateSelected(template.id);
//   //         setState(() {});
//   //       },
//   //       child: AnimatedContainer(
//   //         duration: const Duration(milliseconds: 300),
//   //         decoration: BoxDecoration(
//   //           color: isHovered
//   //               ? AppColors.hoverOrange.withOpacity(0.05)
//   //               : AppColors.backgroundWhite,
//   //           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//   //           border: Border.all(
//   //             color: selected
//   //                 ? AppColors.primaryPurple
//   //                 : isHovered
//   //                 ? AppColors.hoverOrange
//   //                 : AppColors.borderColor,
//   //             width: selected ? 2.5 : (isHovered ? 1.5 : 1),
//   //           ),
//   //           boxShadow: [
//   //             if (selected || isHovered)
//   //               BoxShadow(
//   //                 color: selected
//   //                     ? AppColors.primaryPurple.withOpacity(0.15)
//   //                     : AppColors.hoverOrange.withOpacity(0.1),
//   //                 blurRadius: 12,
//   //                 spreadRadius: 2,
//   //                 offset: const Offset(0, 4),
//   //               ),
//   //             BoxShadow(
//   //               color: Colors.grey.shade100,
//   //               blurRadius: 4,
//   //               offset: const Offset(0, 2),
//   //             ),
//   //           ],
//   //         ),
//   //         child: Column(
//   //           crossAxisAlignment: CrossAxisAlignment.stretch,
//   //           children: [
//   //             // Template Preview Image
//   //             SizedBox(
//   //               height: isMobile ? 240 : 320,
//   //               child: Stack(
//   //                 children: [
//   //                   // Template Image with Loading State
//   //                   ClipRRect(
//   //                     borderRadius: const BorderRadius.only(
//   //                       topLeft: Radius.circular(AppSizes.borderRadius),
//   //                       topRight: Radius.circular(AppSizes.borderRadius),
//   //                     ),
//   //                     child: Image.asset(
//   //                       template.imagePath,
//   //                       fit: BoxFit.contain,
//   //                       width: double.infinity,
//   //                       height: double.infinity,
//   //                       errorBuilder: (context, error, stackTrace) {
//   //                         return Container(
//   //                           color: _getTemplateColor(
//   //                             template.id,
//   //                           ).withOpacity(0.1),
//   //                           child: Center(
//   //                             child: Column(
//   //                               mainAxisAlignment: MainAxisAlignment.center,
//   //                               children: [
//   //                                 Icon(
//   //                                   Icons.description_outlined,
//   //                                   size: isMobile ? 50 : 60,
//   //                                   color: _getTemplateColor(
//   //                                     template.id,
//   //                                   ).withOpacity(0.6),
//   //                                 ),
//   //                                 const SizedBox(height: 12),
//   //                                 Text(
//   //                                   template.title,
//   //                                   style: TextStyle(
//   //                                     color: _getTemplateColor(template.id),
//   //                                     fontSize: isMobile ? 16 : 18,
//   //                                     fontWeight: FontWeight.w600,
//   //                                     fontFamily: 'Sora',
//   //                                   ),
//   //                                 ),
//   //                               ],
//   //                             ),
//   //                           ),
//   //                         );
//   //                       },
//   //                     ),
//   //                   ),
//   //                   // Selection Overlay
//   //                   if (selected)
//   //                     Container(
//   //                       decoration: BoxDecoration(
//   //                         color: AppColors.primaryPurple.withOpacity(0.15),
//   //                         borderRadius: const BorderRadius.only(
//   //                           topLeft: Radius.circular(AppSizes.borderRadius),
//   //                           topRight: Radius.circular(AppSizes.borderRadius),
//   //                         ),
//   //                       ),
//   //                     ),
//   //                   // Hover Effect with Customize Button
//   //                   if (isHovered)
//   //                     Container(
//   //                       width: double.infinity,
//   //                       height: double.infinity,
//   //                       decoration: BoxDecoration(
//   //                         color: AppColors.hoverOrange.withOpacity(0.08),
//   //                         borderRadius: const BorderRadius.only(
//   //                           topLeft: Radius.circular(AppSizes.borderRadius),
//   //                           topRight: Radius.circular(AppSizes.borderRadius),
//   //                         ),
//   //                       ),
//   //                       child: Center(
//   //                         child: Material(
//   //                           color: Colors.transparent,
//   //                           child: InkWell(
//   //                             onTap: () {
//   //                               print(
//   //                                 "🎨 Customize button clicked from hover - Template ID: ${template.id}",
//   //                               );
//   //                               _handleCustomizePressed(template.id);
//   //                             },
//   //                             borderRadius: BorderRadius.circular(30),
//   //                             child: Container(
//   //                               padding: EdgeInsets.symmetric(
//   //                                 horizontal: isMobile ? 24 : 28,
//   //                                 vertical: isMobile ? 14 : 16,
//   //                               ),
//   //                               decoration: BoxDecoration(
//   //                                 color: AppColors.hoverOrange,
//   //                                 borderRadius: BorderRadius.circular(30),
//   //                                 boxShadow: [
//   //                                   BoxShadow(
//   //                                     color: AppColors.hoverOrange.withOpacity(
//   //                                       0.5,
//   //                                     ),
//   //                                     blurRadius: 8,
//   //                                     offset: const Offset(0, 3),
//   //                                   ),
//   //                                 ],
//   //                               ),
//   //                               child: Row(
//   //                                 mainAxisSize: MainAxisSize.min,
//   //                                 children: [
//   //                                   Icon(
//   //                                     Icons.edit,
//   //                                     color: Colors.white,
//   //                                     size: isMobile ? 18 : 20,
//   //                                   ),
//   //                                   const SizedBox(width: 10),
//   //                                   Text(
//   //                                     "Customize",
//   //                                     style: TextStyle(
//   //                                       fontSize: isMobile ? 14 : 16,
//   //                                       fontFamily: "Sora",
//   //                                       fontWeight: FontWeight.w600,
//   //                                       color: Colors.white,
//   //                                     ),
//   //                                   ),
//   //                                 ],
//   //                               ),
//   //                             ),
//   //                           ),
//   //                         ),
//   //                       ),
//   //                     ),
//   //                   // Selection Checkmark
//   //                   if (selected)
//   //                     Positioned(
//   //                       top: isMobile ? 12 : 16,
//   //                       right: isMobile ? 12 : 16,
//   //                       child: Container(
//   //                         padding: const EdgeInsets.all(8),
//   //                         decoration: BoxDecoration(
//   //                           color: Colors.white,
//   //                           shape: BoxShape.circle,
//   //                           boxShadow: [
//   //                             BoxShadow(
//   //                               color: Colors.black.withOpacity(0.2),
//   //                               blurRadius: 8,
//   //                               offset: const Offset(0, 3),
//   //                             ),
//   //                           ],
//   //                         ),
//   //                         child: Icon(
//   //                           Icons.check_circle_rounded,
//   //                           color: AppColors.primaryPurple,
//   //                           size: isMobile ? 22 : 26,
//   //                         ),
//   //                       ),
//   //                     ),
//   //                   // Debug ID Badge (for testing)
//   //                   if (kDebugMode) // Only show in debug mode
//   //                     Positioned(
//   //                       top: isMobile ? 8 : 12,
//   //                       left: isMobile ? 8 : 12,
//   //                       child: Container(
//   //                         padding: const EdgeInsets.symmetric(
//   //                           horizontal: 8,
//   //                           vertical: 4,
//   //                         ),
//   //                         decoration: BoxDecoration(
//   //                           color: Colors.black.withOpacity(0.7),
//   //                           borderRadius: BorderRadius.circular(8),
//   //                         ),
//   //                         child: Text(
//   //                           "ID: ${template.id}",
//   //                           style: const TextStyle(
//   //                             color: Colors.white,
//   //                             fontSize: 10,
//   //                             fontWeight: FontWeight.bold,
//   //                             fontFamily: 'Sora',
//   //                           ),
//   //                         ),
//   //                       ),
//   //                     ),
//   //                 ],
//   //               ),
//   //             ),
//   //             // Template Info
//   //             Padding(
//   //               padding: EdgeInsets.all(isMobile ? 18 : 22),
//   //               child: Column(
//   //                 crossAxisAlignment: CrossAxisAlignment.start,
//   //                 children: [
//   //                   Column(
//   //                     crossAxisAlignment: CrossAxisAlignment.start,
//   //                     children: [
//   //                       // Title
//   //                       SizedBox(
//   //                         height: isMobile ? 26 : 30,
//   //                         child: AutoSizeText(
//   //                           template.title,
//   //                           style: TextStyle(
//   //                             fontWeight: FontWeight.w700,
//   //                             fontSize: isMobile ? 18 : 20,
//   //                             fontFamily: 'Sora',
//   //                             color: AppColors.textPrimary,
//   //                           ),
//   //                           maxLines: 1,
//   //                           minFontSize: 16,
//   //                           overflow: TextOverflow.ellipsis,
//   //                         ),
//   //                       ),
//   //                       const SizedBox(height: 10),
//   //                       // Tag
//   //                       Container(
//   //                         padding: const EdgeInsets.symmetric(
//   //                           horizontal: 16,
//   //                           vertical: 8,
//   //                         ),
//   //                         decoration: BoxDecoration(
//   //                           color: selected
//   //                               ? AppColors.primaryPurple.withOpacity(0.1)
//   //                               : isHovered
//   //                               ? AppColors.hoverOrange.withOpacity(0.1)
//   //                               : AppColors.lightGrey,
//   //                           borderRadius: BorderRadius.circular(20),
//   //                           border: Border.all(
//   //                             color: selected
//   //                                 ? AppColors.primaryPurple.withOpacity(0.3)
//   //                                 : isHovered
//   //                                 ? AppColors.hoverOrange.withOpacity(0.3)
//   //                                 : AppColors.mediumGrey,
//   //                             width: 1,
//   //                           ),
//   //                         ),
//   //                         child: Text(
//   //                           template.tag,
//   //                           style: TextStyle(
//   //                             color: selected
//   //                                 ? AppColors.primaryPurple
//   //                                 : isHovered
//   //                                 ? AppColors.hoverOrange
//   //                                 : AppColors.textSecondary,
//   //                             fontSize: isMobile ? 12 : 14,
//   //                             fontWeight: FontWeight.w600,
//   //                             fontFamily: 'Sora',
//   //                           ),
//   //                         ),
//   //                       ),
//   //                       const SizedBox(height: 14),
//   //                       // Subtitle
//   //                       SizedBox(
//   //                         height: isMobile ? 50 : 60,
//   //                         child: AutoSizeText(
//   //                           template.subtitle,
//   //                           style: TextStyle(
//   //                             color: isHovered
//   //                                 ? Colors.grey.shade800
//   //                                 : AppColors.textSecondary,
//   //                             fontSize: isMobile ? 14 : 15,
//   //                             fontFamily: 'Sora',
//   //                             height: 1.4,
//   //                           ),
//   //                           minFontSize: 10,
//   //                           maxLines: 3,
//   //                           overflow: TextOverflow.ellipsis,
//   //                         ),
//   //                       ),
//   //                     ],
//   //                   ),
//   //                   const SizedBox(height: 18),
//   //                   // Select Button
//   //                   SizedBox(
//   //                     width: double.infinity,
//   //                     child: Material(
//   //                       color: Colors.transparent,
//   //                       child: InkWell(
//   //                         onTap: () {
//   //                           print(
//   //                             "🔄 Select button clicked - Template ID: ${template.id}",
//   //                           );
//   //                           widget.onTemplateSelected(template.id);
//   //                           setState(() {});
//   //                         },
//   //                         borderRadius: BorderRadius.circular(10),
//   //                         child: Container(
//   //                           width: double.infinity,
//   //                           padding: EdgeInsets.symmetric(
//   //                             vertical: isMobile ? 14 : 16,
//   //                           ),
//   //                           decoration: BoxDecoration(
//   //                             color: selected
//   //                                 ? AppColors.primaryPurple
//   //                                 : isHovered
//   //                                 ? AppColors.hoverOrange
//   //                                 : AppColors.lightGrey,
//   //                             borderRadius: BorderRadius.circular(10),
//   //                             border: Border.all(
//   //                               color: selected
//   //                                   ? AppColors.primaryPurple
//   //                                   : isHovered
//   //                                   ? AppColors.hoverOrange
//   //                                   : AppColors.mediumGrey,
//   //                               width: selected || isHovered ? 0 : 1,
//   //                             ),
//   //                             boxShadow: (selected || isHovered)
//   //                                 ? [
//   //                                     BoxShadow(
//   //                                       color:
//   //                                           (selected
//   //                                                   ? AppColors.primaryPurple
//   //                                                   : AppColors.hoverOrange)
//   //                                               .withOpacity(0.3),
//   //                                       blurRadius: 8,
//   //                                       offset: const Offset(0, 3),
//   //                                     ),
//   //                                   ]
//   //                                 : null,
//   //                           ),
//   //                           child: Text(
//   //                             selected ? 'Selected' : 'Select Template',
//   //                             textAlign: TextAlign.center,
//   //                             style: TextStyle(
//   //                               fontFamily: 'Sora',
//   //                               fontSize: isMobile ? 15 : 16,
//   //                               fontWeight: FontWeight.w600,
//   //                               color: selected || isHovered
//   //                                   ? Colors.white
//   //                                   : AppColors.textSecondary,
//   //                             ),
//   //                           ),
//   //                         ),
//   //                       ),
//   //                     ),
//   //                   ),
//   //                 ],
//   //               ),
//   //             ),
//   //           ],
//   //         ),
//   //       ),
//   //     ),
//   //   );
//   // }
// }

import 'package:flutter/material.dart';
import 'package:showskill/core/uitls/app_colour.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/template.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/widget/app_sizes.dart';

class BuildMobile extends StatefulWidget {
  const BuildMobile({super.key});

  @override
  State<BuildMobile> createState() => _BuildMobileState();
}

class _BuildMobileState extends State<BuildMobile> {
  int? selectedTemplateIndex;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(
              titleSize: 24,
              subtitleSize: 16,
              isMobile: true,
            ),
            const SizedBox(height: 20),
            _buildTemplatesList(),
            const SizedBox(height: 24),
            // _buildPreviewSection(
            //   previewHeight: 300,
            //   titleSize: 20,
            //   isMobile: true,
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection({
    required double titleSize,
    required double subtitleSize,
    bool isMobile = false,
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
            height: 1.2,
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
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildTemplatesList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: TemplateCategory.templates.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: _buildTemplateCard(
            template: TemplateCategory.templates[index],
            index: index,
            isMobile: true,
          ),
        );
      },
    );
  }

  Widget _buildTemplateCard({
    required Template template,
    required int index,
    required bool isMobile,
  }) {
    final selected = selectedTemplateIndex == template.id;

    return GestureDetector(
      onTap: () {
        selectedTemplateIndex = template.id;
        setState(() {}); // updates UI
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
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
            // IMAGE
            SizedBox(
              height: isMobile ? 240 : 320,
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
                ),
              ),
            ),

            // INFO
            Padding(
              padding: EdgeInsets.all(isMobile ? 18 : 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.title,
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 20,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Sora',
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
                        fontSize: isMobile ? 12 : 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    template.subtitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 15,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // SELECT BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: InkWell(
                      onTap: () {
                        selectedTemplateIndex = template.id;
                        setState(() {});
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: isMobile ? 14 : 16,
                        ),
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
                            fontSize: isMobile ? 15 : 16,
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
}
