// // // import 'package:flutter/material.dart';

// // // class EducationScreen extends StatelessWidget {
// // //   final List<Map<String, dynamic>>? educationData;

// // //   const EducationScreen({
// // //     super.key,
// // //     this.educationData,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //      Size size = MediaQuery.of(context).size;
// // //     // Check if educationData is null or empty
// // //     if (educationData == null || educationData!.isEmpty) {
// // //       return Container(); // Return empty container if no education data
// // //     }

// // //     return LayoutBuilder(
// // //       builder: (context, constraints) {
// // //         double width = constraints.maxWidth;

// // //         int crossAxisCount;
// // //         double titleSize;

// // //         if (width < 600) {
// // //           crossAxisCount = 1;
// // //           titleSize = 22;
// // //         } else if (width < 1000) {
// // //           crossAxisCount = 2;
// // //           titleSize = 30;
// // //         } else {
// // //           crossAxisCount = 3;
// // //           titleSize = 36;
// // //         }

// // //         // Adjust crossAxisCount based on number of items
// // //         if (educationData!.length < crossAxisCount) {
// // //           crossAxisCount = educationData!.length;
// // //         }

// // //         return Container(
// // //           width: width,
// // //           padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
// // //           color: Colors.grey[200],
// // //           child: Column(
// // //             children: [
// // //               /// ---------- HEADER ----------
// // //               Row(
// // //                 mainAxisAlignment: MainAxisAlignment.center,
// // //                 children: [
// // //                   CircleAvatar(
// // //                     backgroundColor: Colors.grey[200],
// // //                     radius: 28,
// // //                     child: Image.asset("assets/images/cap.png"),
// // //                   ),
// // //                   const SizedBox(width: 10),
// // //                   Text(
// // //                     "My ",
// // //                     style: TextStyle(
// // //                       fontSize: titleSize,
// // //                       fontWeight: FontWeight.bold,
// // //                     ),
// // //                   ),
// // //                   Text(
// // //                     "Education",
// // //                     style: TextStyle(
// // //                       fontSize: titleSize,
// // //                       fontWeight: FontWeight.bold,
// // //                       color: const Color(0xff0066CC),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),

// // //               const SizedBox(height: 20),

// // //               /// ---------- QUOTE ----------
// // //               Text(
// // //                 "Education is not the learning of facts, but the training of the mind to think",
// // //                 textAlign: TextAlign.center,
// // //                 style: TextStyle(
// // //                   fontSize: width < 600 ? 16 : 20,
// // //                   color: Colors.black87,
// // //                 ),
// // //               ),

// // //               const SizedBox(height: 40),

// // //               /// ---------- GRID ----------
// // //               if (educationData!.length == 1)
// // //                 // Single item - centered
// // //                 Center(
// // //                   child: SizedBox(
// // //                     width: width < 600 ? width * 0.9 : 500,
// // //                     child: _EducationCard(education: educationData![0]),
// // //                   ),
// // //                 )
// // //               else
// // //                 // Multiple items - grid
// // //                 GridView.builder(
// // //                   shrinkWrap: true,
// // //                   physics: const NeverScrollableScrollPhysics(),
// // //                   itemCount: educationData!.length,
// // //                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// // //                     crossAxisCount: crossAxisCount,
// // //                     crossAxisSpacing: 20,
// // //                     mainAxisSpacing: 20,
// // //                     childAspectRatio: 1.4,
// // //                   ),
// // //                   itemBuilder: (context, index) {
// // //                     final edu = educationData![index];
// // //                     return _EducationCard(education: edu);
// // //                   },
// // //                 ),
// // //             ],
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }
// // // }

// // // /// ---------- EDUCATION CARD ----------
// // // class _EducationCard extends StatelessWidget {
  
// // //   final Map<String, dynamic> education;

// // //   const _EducationCard({required this.education});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //      Size size = MediaQuery.of(context).size;
// // //     return Container(
// // //       // height: size.width<=290?size.height*0.3:size.height,
      
// // //       padding: const EdgeInsets.all(20),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(8),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: Colors.black.withOpacity(0.05),
// // //             blurRadius: 6,
// // //             offset: const Offset(0, 3),
// // //           ),
// // //         ],
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Text(
// // //             education['level'] ?? 'Education Level',
// // //             style:  TextStyle(
// // //               color: Color(0xff01478C),
// // //               fontSize: size.width<290?size.width<335?14: 17: 20,
// // //               fontWeight: FontWeight.bold,
// // //             ),
// // //           ),

// // //           const SizedBox(height: 10),

// // //           Text(
// // //             education['institution'] ?? 'Institution Name',
// // //             style:  TextStyle(
// // //               fontSize: size.width<290?size.width<335?10:12: 16,
// // //               fontWeight: FontWeight.bold,
// // //             ),
// // //           ),

// // //           const SizedBox(height: 5),
// // //           if(size.width>260)

// // //           Text(
// // //             "${education['years'] ?? 'Years'} | Completed",
// // //             style:  TextStyle(
// // //               color: Color(0xff1E78D2),
// // //               fontSize: size.width<290?11: 14,
// // //               fontWeight: FontWeight.w600,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }







// // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // import 'package:flutter/material.dart';

// // class EducationScreen extends StatelessWidget {
// //   final List<Map<String, dynamic>>? educationData;

// //   const EducationScreen({
// //     super.key,
// //     this.educationData,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     if (educationData == null || educationData!.isEmpty) {
// //       return const SizedBox();
// //     }

// //     return LayoutBuilder(
// //       builder: (context, constraints) {
// //         final double width = constraints.maxWidth;

// //         /// -------- RESPONSIVE VALUES --------
// //         int crossAxisCount = width < 600
// //             ? 1
// //             : width < 1000
// //                 ? 2
// //                 : 3;

// //         double titleSize = width < 600
// //             ? 22
// //             : width < 1000
// //                 ? 30
// //                 : 36;

// //         return Container(
// //           width: width,
// //           padding: EdgeInsets.symmetric(
// //             vertical: width < 400 ? 24 : 40,
// //             horizontal: width < 400 ? 12 : 20,
// //           ),
// //           color: Colors.grey[200],
// //           child: Column(
// //             children: [
// //               /// ---------- HEADER ----------
// //               Wrap(
// //                 // mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   CircleAvatar(
// //                     backgroundColor: Colors.grey[200],
// //                     radius: width < 400 ? 20 : 28,
// //                     child: Image.asset("assets/images/cap.png"),
// //                   ),
// //                   const SizedBox(width: 8),
// //                 CustomTextAlart(
// //                     "My ",
// //                     style: TextStyle(
// //                       fontSize: titleSize,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                 CustomTextAlart(
// //                     "Education",
// //                     style: TextStyle(
// //                       fontSize: titleSize,
// //                       fontWeight: FontWeight.bold,
// //                       color: const Color(0xff0066CC),
// //                     ),
// //                   ),
// //                 ],
// //               ),


// //               const SizedBox(height: 16),

// //               /// ---------- QUOTE ----------
// //               Padding(
// //                 padding: EdgeInsets.symmetric(horizontal: width < 400 ? 8 : 40),
// //                 child: CustomTextAlart(
// //                   "Education is not the learning of facts, but the training of the mind to think",
// //                   textAlign: TextAlign.center,
// //                   style: TextStyle(
// //                     fontSize: width < 600 ? 14 : 18,
// //                     color: Colors.black87,
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 32),

// //               /// ---------- GRID / CARD ----------
// //               // GridView.builder(
// //               //   shrinkWrap: true,
// //               //   physics: const NeverScrollableScrollPhysics(),
// //               //   itemCount: educationData!.length,
// //               //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //               //     crossAxisCount: crossAxisCount,
// //               //     crossAxisSpacing: width < 400 ? 12 : 20,
// //               //     mainAxisSpacing: width < 400 ? 12 : 20,
// //               //     childAspectRatio: width < 350 ? 1.1 : 1.4,
// //               //   ),
// //               //   itemBuilder: (context, index) {
// //               //     return _EducationCard(education: educationData![index]);
// //               //   },
// //               // ),
         


// // //          GridView.builder(
// // //   shrinkWrap: true,
// // //   physics: const NeverScrollableScrollPhysics(),
// // //   itemCount: educationData!.length,
// // //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// // //     crossAxisCount: crossAxisCount,
// // //     crossAxisSpacing: width < 400 ? 12 : 20,
// // //     mainAxisSpacing: width < 400 ? 12 : 20,
// // //   ),
// // //   itemBuilder: (context, index) {
// // //     return AspectRatio(
// // //       aspectRatio: width < 300 ? 1 : 1.4,
// // //       child: _EducationCard(education: educationData![index]),
// // //     );
// // //   },
// // // ),











// // Padding(
// //   padding: const EdgeInsets.symmetric(horizontal: 16),
// //   child: Center( // ✅ GRID CENTER
// //     child: ConstrainedBox(
// //       constraints: BoxConstraints(
// //         maxWidth: crossAxisCount == 1
// //             ? 420
// //             : crossAxisCount == 2
// //                 ? 820
// //                 : 1200, // 👈 cards never touch sides
// //       ),
// //       child: GridView.builder(
// //         shrinkWrap: true,
// //         physics: const NeverScrollableScrollPhysics(),
// //         itemCount: educationData!.length,
// //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //           crossAxisCount: crossAxisCount,
// //           crossAxisSpacing: 20,
// //           mainAxisSpacing: 20,
// //         ),
// //         itemBuilder: (context, index) {
// //           return AspectRatio(
// //             aspectRatio: 1.4,
// //             child: _EducationCard(education: educationData![index]),
// //           );
// //         },
// //       ),
// //     ),
// //   ),
// // ),

// //             ],
// //           ),
// //         );
// //       },
// //     );
 
// //   }
// // }






// // // class _EducationCard extends StatelessWidget {
// // //   final Map<String, dynamic> education;

// // //   const _EducationCard({required this.education});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return LayoutBuilder(
// // //       builder: (context, constraints) {
// // //         final w = constraints.maxWidth;

// // //         return Container(
// // //           padding: EdgeInsets.symmetric(
// // //             horizontal: w < 220 ? 10 : 16,
// // //             vertical: w < 220 ? 8 : 14,
// // //           ),
// // //           decoration: BoxDecoration(
// // //             color: Colors.white,
// // //             borderRadius: BorderRadius.circular(10),
// // //             boxShadow: [
// // //               BoxShadow(
// // //                 color: Colors.black.withOpacity(0.05),
// // //                 blurRadius: 6,
// // //                 offset: const Offset(0, 3),
// // //               ),
// // //             ],
// // //           ),
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [

// // //               /// LEVEL
// // //               FittedBox(
// // //                 fit: BoxFit.scaleDown,
// // //                 alignment: Alignment.centerLeft,
// // //                 child: CustomTextAlart(
// // //                   education['level'] ?? 'Education Level',
// // //                   style: TextStyle(
// // //                     color: const Color(0xff01478C),
// // //                     fontSize: 18,
// // //                     fontWeight: FontWeight.bold,
// // //                   ),
// // //                 ),
// // //               ),

// // //               const SizedBox(height: 6),

// // //               /// INSTITUTE
// // //               FittedBox(
// // //                 fit: BoxFit.scaleDown,
// // //                 alignment: Alignment.centerLeft,
// // //                 child: CustomTextAlart(
// // //                   education['institution'] ?? 'Institution Name',
// // //                   style: const TextStyle(
// // //                     fontSize: 15,
// // //                     fontWeight: FontWeight.w600,
// // //                   ),
// // //                 ),
// // //               ),

// // //               const SizedBox(height: 6),

// // //               /// YEARS
// // //               if (w > 180)
// // //                 FittedBox(
// // //                   fit: BoxFit.scaleDown,
// // //                   alignment: Alignment.centerLeft,
// // //                   child: CustomTextAlart(
// // //                     "${education['years'] ?? 'Years'} | Completed",
// // //                     style: const TextStyle(
// // //                       color: Color(0xff1E78D2),
// // //                       fontSize: 13,
// // //                       fontWeight: FontWeight.w500,
// // //                     ),
// // //                   ),
// // //                 ),
// // //             ],
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }
// // // }











// // class _EducationCard extends StatelessWidget {
// //   final Map<String, dynamic> education;

// //   const _EducationCard({required this.education});

// //   @override
// //   Widget build(BuildContext context) {
// //     return LayoutBuilder(
// //       builder: (context, constraints) {
// //         final w = constraints.maxWidth;

// //         // Responsive values
// //         final double levelSize = w < 250 ? 14 : w < 400 ? 16 : 18;
// //         final double instituteSize = w < 250 ? 12 : 14;
// //         final double yearSize = w < 250 ? 11 : 13;

// //         return Container(
// //           width: double.infinity,
// //           padding: EdgeInsets.symmetric(
// //             horizontal: w < 250 ? 10 : 16,
// //             vertical: w < 250 ? 8 : 14,
// //           ),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(12),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: Colors.black.withOpacity(0.06),
// //                 blurRadius: 8,
// //                 offset: const Offset(0, 4),
// //               ),
// //             ],
// //           ),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [

// //               /// LEVEL
// //               CustomTextAlart(
// //                 education['level'] ?? 'Education Level',
// //                 maxLines: 3,
// //                 overflow: TextOverflow.ellipsis,
// //                 style: TextStyle(
// //                   color: const Color(0xff01478C),
// //                   fontSize: levelSize,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),

// //               const SizedBox(height: 6),

// //               /// INSTITUTE
// //               CustomTextAlart(
// //                 education['institution'] ?? 'Institution Name',
// //                 maxLines: 2,
// //                 overflow: TextOverflow.ellipsis,
// //                 style: TextStyle(
// //                   fontSize: instituteSize,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ),

// //               const SizedBox(height: 6),

// //               /// YEARS (hide on very small width)
// //               if (w > 200)
// //                 CustomTextAlart(
// //                   "${education['years'] ?? 'Years'} | Completed",
// //                   maxLines: 1,
// //                   overflow: TextOverflow.ellipsis,
// //                   style: TextStyle(
// //                     color: const Color(0xff1E78D2),
// //                     fontSize: yearSize,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }
























// import 'package:cv_builder/views/cv_builder_feature/widget/templates_section.dart' show AppColors;
// import 'package:cv_builder/views/portfolio_builder_feature/widget/app_text_styles.dart' show AppTextStyles;
// import 'package:flutter/material.dart';
// import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';

// class EducationScreen extends StatelessWidget {
//   final List<Map<String, dynamic>>? educationData;

//   const EducationScreen({super.key, this.educationData});

//   @override
//   Widget build(BuildContext context) {
//     if (educationData == null || educationData!.isEmpty) {
//       return const SizedBox();
//     }

//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final width = constraints.maxWidth;

//         return Container(
//           width: width,
//           padding: EdgeInsets.symmetric(
//             vertical: width < 400 ? 24 : 40,
//             horizontal: width < 400 ? 12 : 20,
//           ),
//           color: Colors.grey[200],
//           child: Column(
//             children: [

//               /// -------- HEADER --------
//               Wrap(
//                 alignment: WrapAlignment.center,
//                 crossAxisAlignment: WrapCrossAlignment.center,
//                 children: [
//                   CircleAvatar(
//                     backgroundColor: Colors.grey[200],
//                     radius: width < 400 ? 20 : 28,
//                     child: Image.asset("assets/images/cap.png"),
//                   ),
//                   const SizedBox(width: 8),
//                   CustomTextAlart(
//                     "My ",
//                     style: TextStyle(
//                       fontSize: width < 600 ? 22 : 32,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   CustomTextAlart(
//                     "Education",
//                     style: TextStyle(
//                       fontSize: width < 600 ? 22 : 32,
//                       fontWeight: FontWeight.bold,
//                       color: const Color(0xff0066CC),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 16),

//               /// -------- QUOTE --------
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 30),
//                 child: CustomTextAlart(
//                   "Education is not the learning of facts, but the training of the mind to think",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: width < 600 ? 14 : 18,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 32),

//               /// -------- CARDS (NO SHRINK ISSUE) --------
//               /// 
//               /// 
//               /// 


//               Wrap(
//   spacing: 20,
//   runSpacing: 20,
//   alignment: WrapAlignment.center,
//   children: educationData!.map((edu) {
//     return SizedBox(
//       width: width < 600
//           ? width * 0.9
//           : width < 1000
//               ? 380
//               : 420,
//       child: _EducationCard(education: edu),
//     );
//   }).toList(),
// ),

//               // Center(
//               //   child: Wrap(
//               //     spacing: 20,
//               //     runSpacing: 20,
//               //     alignment: WrapAlignment.center,
//               //     children: educationData!.map((edu) {
//               //       return SizedBox(
//               //         width: width < 600
//               //             ? width * 0.9   // Mobile
//               //             : width < 1000
//               //                 ? 380       // Tablet
//               //                 : 420,      // Desktop
//               //         child: _EducationCard(education: edu),
//               //       );
//               //     }).toList(),
//               //   ),
//               // ),
          
//             ],
//           ),
//         );
//       },
//     );
//   }
// }





// class _EducationCard extends StatelessWidget {
//   final Map<String, dynamic> education;

//   const _EducationCard({required this.education});

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final w = constraints.maxWidth;

//         // ✅ Responsive values based on CARD width
//         final double titleSize = w < 320 ? 15 : 18;
//         final double schoolSize = w < 320 ? 12 : 14;
//         final double yearSize = w < 320 ? 12 : 14;
//         final double padding = w < 320 ? 12 : 16;

//         return Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//             side: BorderSide(color: Colors.black, width: 1),
//           ),
//           child: Padding(
//             padding: EdgeInsets.all(padding),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [

//                 /// TITLE
//                 CustomTextAlart(
//                   education['level'] ?? '',
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: AppTextStyles.headerTextStyle(
//                     color: AppColors.hoverOrange,
//                     fontWeight: FontWeight.bold,
//                     fontsize: titleSize,
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 /// SCHOOL
//                 CustomTextAlart(
//                   education['institution'] ?? '',
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: AppTextStyles.simpletextStyle(
//                     color: Colors.black,
//                     fontsize: schoolSize,
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 /// YEAR
//                 CustomTextAlart(
//                   education['years'] ?? '',
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: AppTextStyles.monteseratStyle(
//                     color: Colors.black,
//                     fontsize: yearSize,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }










// // class _EducationCard extends StatelessWidget {
// //   final Map<String, dynamic> education;

// //   const _EducationCard({required this.education});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(12),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.06),
// //             blurRadius: 8,
// //             offset: const Offset(0, 4),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [

// //           CustomTextAlart(
// //             education['level'] ?? 'Education Level',
// //             maxLines: 3,
// //             overflow: TextOverflow.ellipsis,
// //             style: const TextStyle(
// //               color: Color(0xff01478C),
// //               fontSize: 18,
// //               fontWeight: FontWeight.bold,
// //             ),
// //           ),

// //           const SizedBox(height: 6),

// //           CustomTextAlart(
// //             education['institution'] ?? 'Institution Name',
// //             maxLines: 2,
// //             overflow: TextOverflow.ellipsis,
// //             style: const TextStyle(
// //               fontSize: 14,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),

// //           const SizedBox(height: 6),

// //           CustomTextAlart(
// //             "${education['years'] ?? 'Years'} | Completed",
// //             style: const TextStyle(
// //               color: Color(0xff1E78D2),
// //               fontSize: 13,
// //               fontWeight: FontWeight.w500,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
















import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/app_text_styles.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';


class EducationScreen extends StatelessWidget {
  final List<Map<String, dynamic>>? educationData;

  const EducationScreen({super.key, this.educationData});

  @override
  Widget build(BuildContext context) {
    if (educationData == null || educationData!.isEmpty) {
      return const SizedBox();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        double cardWidth() {
          if (width < 600) return width * 0.9;
          if (width < 1000) return 380;
          return 420;
        }

        double cardHeight() {
          if (width < 600) return 260;
          if (width < 1000) return 300;
          return 350;
        }

        return Container(
          width: width,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          color: Colors.grey[200],
          child: Column(
            children: [

              /// HEADER
              Wrap(
                alignment: WrapAlignment.center,
                children: const [
                  Icon(Icons.school, size: 40),
                  SizedBox(width: 8),
                  CustomTextAlart(
                    "My",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 15,),
                                    CustomTextAlart(
                    "Education",
                    style: TextStyle( color:
                    Color(0xff0066CC),
                      fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// CARDS
              Center(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: educationData!.map((edu) {
                    return SizedBox(
                      width: cardWidth(),
                      height: cardHeight(),
                      child: _EducationCard(
                        education: edu,
                        height: cardHeight(),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}







class _EducationCard extends StatelessWidget {
  final Map<String, dynamic> education;
  final double height;

  const _EducationCard({
    required this.education,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;

        final double titleSize = w < 320 ? 15 : 18;
        final double schoolSize = w < 320 ? 12 : 14;
        final double yearSize = w < 320 ? 12 : 14;
        final double padding = w < 320 ? 12 : 16;

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: Colors.black, width: 1),
          ),
          child: SizedBox(
            height: height,
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  CustomTextAlart(
                    education['level'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.headerTextStyle(
                      color: Colors.black,
                      fontsize: titleSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  CustomTextAlart(
                    education['institution'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.simpletextStyle(
                      color: Colors.black,
                      fontsize: schoolSize,
                    ),
                  ),

                  const SizedBox(height: 8),

                  CustomTextAlart(
                    education['years'] ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.monteseratStyle(
                      color: Colors.black,
                      fontsize: yearSize,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
