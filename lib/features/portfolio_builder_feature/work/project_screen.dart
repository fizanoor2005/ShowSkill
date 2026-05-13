// // // // // // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // // // // // import 'package:flutter/material.dart';

// // // // // // // // // class ProjectScreen extends StatefulWidget {
// // // // // // // // //   final List<Map<String, dynamic>> projectsList;
// // // // // // // // //   final bool hasProjects;
  
// // // // // // // // //   const ProjectScreen({
// // // // // // // // //     super.key,
// // // // // // // // //     required this.projectsList,
// // // // // // // // //     required this.hasProjects,
// // // // // // // // //   });

// // // // // // // // //   @override
// // // // // // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // // // // // }

// // // // // // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // // // // // //   List<bool> _isHovering = [];

// // // // // // // // //   @override
// // // // // // // // //   void initState() {
// // // // // // // // //     super.initState();
// // // // // // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // // // // // //   }

// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //     Size size = MediaQuery.of(context).size;

// // // // // // // // //     // If no projects, show empty container with same height
// // // // // // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // // // // // //       return Container(
// // // // // // // // //         padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
// // // // // // // // //         height: size.width < 390 ? size.height * 4.7 : size.height * 1.7,
// // // // // // // // //         width: size.width < 1100 * 1.3 ? size.width * 1.3 : size.height,
// // // // // // // // //         decoration: BoxDecoration(color: Color(0xff01478C)),
// // // // // // // // //       );
// // // // // // // // //     }

// // // // // // // // //     return SingleChildScrollView(
// // // // // // // // //       child: Container(
// // // // // // // // //         padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
// // // // // // // // //         width: size.width < 1100 * 1.3 ? size.width * 1.3 : size.height,
// // // // // // // // //         decoration: BoxDecoration(color: Color(0xff01478C)),
// // // // // // // // //         child: LayoutBuilder(
// // // // // // // // //           builder: (context, Constraints) {
// // // // // // // // //             if (Constraints.maxWidth < 840) {
// // // // // // // // //               return _buildMobileLayout(size);
// // // // // // // // //             } else {
// // // // // // // // //               return _buildDesktopLayout(size);
// // // // // // // // //             }
// // // // // // // // //           },
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   Widget _buildMobileLayout(Size size) {
// // // // // // // // //     // Group projects into pairs of 3
// // // // // // // // //     List<List<Map<String, dynamic>>> projectGroups = [];
// // // // // // // // //     for (int i = 0; i < widget.projectsList.length; i += 3) {
// // // // // // // // //       int end = i + 3 < widget.projectsList.length ? i + 3 : widget.projectsList.length;
// // // // // // // // //       projectGroups.add(widget.projectsList.sublist(i, end));
// // // // // // // // //     }

// // // // // // // // //     return Column(
// // // // // // // // //       children: [
// // // // // // // // //         if (size.width > 140)
// // // // // // // // //           Row(
// // // // // // // // //             mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //             children: [
// // // // // // // // //               Icon(
// // // // // // // // //                 Icons.computer,
// // // // // // // // //                 size: size.width < 540
// // // // // // // // //                     ? size.width < 390 ? 20 : 30
// // // // // // // // //                     : 35,
// // // // // // // // //                 color: Colors.white,
// // // // // // // // //               ),
// // // // // // // // //               SizedBox(width: 10),
// // // // // // // // //             CustomTextAlart(
// // // // // // // // //                 "Projects",
// // // // // // // // //                 style: TextStyle(
// // // // // // // // //                   fontSize: size.width < 540
// // // // // // // // //                       ? size.width < 390
// // // // // // // // //                           ? size.width < 203 ? 10 : 20
// // // // // // // // //                           : 30
// // // // // // // // //                       : 40,
// // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // //                   color: Colors.white,
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //               SizedBox(width: 10),
// // // // // // // // //             CustomTextAlart(
// // // // // // // // //                 "Made",
// // // // // // // // //                 style: TextStyle(
// // // // // // // // //                   color: Color(0xff1FF52D),
// // // // // // // // //                   fontSize: size.width < 540
// // // // // // // // //                       ? size.width < 390
// // // // // // // // //                           ? size.width < 203 ? 10 : 20
// // // // // // // // //                           : 30
// // // // // // // // //                       : 40,
// // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //         SizedBox(height: size.width < 390 ? 10 : 20),
// // // // // // // // //       CustomTextAlart(
// // // // // // // // //           "Mobile Development",
// // // // // // // // //           style: TextStyle(
// // // // // // // // //             fontSize: size.width < 540
// // // // // // // // //                 ? size.width < 390 ? 20 : 30
// // // // // // // // //                 : 35,
// // // // // // // // //             fontWeight: FontWeight.bold,
// // // // // // // // //             color: Colors.white,
// // // // // // // // //           ),
// // // // // // // // //         ),
// // // // // // // // //         SizedBox(height: 30),
        
// // // // // // // // //         // Show project groups
// // // // // // // // //         for (int groupIndex = 0; groupIndex < projectGroups.length; groupIndex++)
// // // // // // // // //           Column(
// // // // // // // // //             children: [
// // // // // // // // //               if (size.width > 390)
// // // // // // // // //                 Row(
// // // // // // // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //                   children: _buildProjectCards(size, projectGroups[groupIndex], groupIndex * 3),
// // // // // // // // //                 ),
// // // // // // // // //               if (size.width < 390)
// // // // // // // // //                 Column(
// // // // // // // // //                   mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //                   children: _buildProjectCards(size, projectGroups[groupIndex], groupIndex * 3),
// // // // // // // // //                 ),
// // // // // // // // //               SizedBox(height: size.width < 390 ? 10 : 20),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //       ],
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   Widget _buildDesktopLayout(Size size) {
// // // // // // // // //     // Group projects into pairs of 3
// // // // // // // // //     List<List<Map<String, dynamic>>> projectGroups = [];
// // // // // // // // //     for (int i = 0; i < widget.projectsList.length; i += 3) {
// // // // // // // // //       int end = i + 3 < widget.projectsList.length ? i + 3 : widget.projectsList.length;
// // // // // // // // //       projectGroups.add(widget.projectsList.sublist(i, end));
// // // // // // // // //     }

// // // // // // // // //     return Column(
// // // // // // // // //       children: [
// // // // // // // // //         Row(
// // // // // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //           children: [
// // // // // // // // //             Icon(Icons.computer, size: 35, color: Colors.white),
// // // // // // // // //             SizedBox(width: 10),
// // // // // // // // //           CustomTextAlart(
// // // // // // // // //               "Projects",
// // // // // // // // //               style: TextStyle(
// // // // // // // // //                 fontSize: 40,
// // // // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // // // //                 color: Colors.white,
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //             SizedBox(width: 10),
// // // // // // // // //           CustomTextAlart(
// // // // // // // // //               "Made",
// // // // // // // // //               style: TextStyle(
// // // // // // // // //                 color: Color(0xff1FF52D),
// // // // // // // // //                 fontSize: 40,
// // // // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           ],
// // // // // // // // //         ),
// // // // // // // // //         SizedBox(height: 20),
// // // // // // // // //       CustomTextAlart(
// // // // // // // // //           "Mobile Development",
// // // // // // // // //           style: TextStyle(
// // // // // // // // //             fontSize: 35,
// // // // // // // // //             fontWeight: FontWeight.bold,
// // // // // // // // //             color: Colors.white,
// // // // // // // // //           ),
// // // // // // // // //         ),
// // // // // // // // //         SizedBox(height: 30),
        
// // // // // // // // //         // Show project groups
// // // // // // // // //         for (int groupIndex = 0; groupIndex < projectGroups.length; groupIndex++)
// // // // // // // // //           Column(
// // // // // // // // //             children: [
// // // // // // // // //               Row(
// // // // // // // // //                 mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //                 children: _buildProjectCards(size, projectGroups[groupIndex], groupIndex * 3),
// // // // // // // // //               ),
// // // // // // // // //               SizedBox(height: 20),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //       ],
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   List<Widget> _buildProjectCards(Size size, List<Map<String, dynamic>> projects, int startIndex) {
// // // // // // // // //     return List.generate(projects.length, (index) {
// // // // // // // // //       int actualIndex = startIndex + index;
// // // // // // // // //       var project = projects[index];
      
// // // // // // // // //       return MouseRegion(
// // // // // // // // //         onEnter: (_) {
// // // // // // // // //           if (actualIndex < _isHovering.length) {
// // // // // // // // //             setState(() {
// // // // // // // // //               _isHovering[actualIndex] = true;
// // // // // // // // //             });
// // // // // // // // //           }
// // // // // // // // //         },
// // // // // // // // //         onExit: (_) {
// // // // // // // // //           if (actualIndex < _isHovering.length) {
// // // // // // // // //             setState(() {
// // // // // // // // //               _isHovering[actualIndex] = false;
// // // // // // // // //             });
// // // // // // // // //           }
// // // // // // // // //         },
// // // // // // // // //         child: Container(
// // // // // // // // //           margin: EdgeInsets.all(8),
// // // // // // // // //           height: size.width < 690
// // // // // // // // //               ? size.width < 540
// // // // // // // // //                   ? size.width < 540 ? 150 : 200
// // // // // // // // //                   : 260
// // // // // // // // //               : 300,
// // // // // // // // //           width: size.width < 1100
// // // // // // // // //               ? size.width < 990
// // // // // // // // //                   ? size.width < 840
// // // // // // // // //                       ? size.width < 690
// // // // // // // // //                           ? size.width < 540 ? 100 : 150
// // // // // // // // //                           : 200
// // // // // // // // //                       : 250
// // // // // // // // //                   : 300
// // // // // // // // //               : 330,
// // // // // // // // //           decoration: BoxDecoration(
// // // // // // // // //             color: Color(0xff0066CC),
// // // // // // // // //             borderRadius: BorderRadius.circular(5),
// // // // // // // // //           ),
// // // // // // // // //           child: Stack(
// // // // // // // // //             children: [
// // // // // // // // //               Positioned(
// // // // // // // // //                 bottom: 20,
// // // // // // // // //                 left: 20,
// // // // // // // // //                 child:CustomTextAlart(
// // // // // // // // //                   project['name'] ?? 'Project',
// // // // // // // // //                   style: TextStyle(
// // // // // // // // //                     color: Colors.white,
// // // // // // // // //                     fontSize: size.width < 990
// // // // // // // // //                         ? size.width < 690 ? 10 : 20
// // // // // // // // //                         : 30,
// // // // // // // // //                     fontWeight: FontWeight.bold,
// // // // // // // // //                   ),
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //               if (actualIndex < _isHovering.length && _isHovering[actualIndex])
// // // // // // // // //                 Positioned.fill(
// // // // // // // // //                   child: Container(
// // // // // // // // //                     decoration: BoxDecoration(
// // // // // // // // //                       color: Colors.white.withOpacity(0.7),
// // // // // // // // //                       borderRadius: BorderRadius.circular(5),
// // // // // // // // //                     ),
// // // // // // // // //                     child: Center(
// // // // // // // // //                       child: Padding(
// // // // // // // // //                         padding: const EdgeInsets.all(16.0),
// // // // // // // // //                         child: Column(
// // // // // // // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //                           children: [
// // // // // // // // //                             if (size.width > 102)
// // // // // // // // //                            CustomTextAlart(
// // // // // // // // //                                 project['name'] ?? 'Project',
// // // // // // // // //                                 style: TextStyle(
// // // // // // // // //                                   color: Colors.black,
// // // // // // // // //                                   fontSize: size.width < 990
// // // // // // // // //                                       ? size.width < 690 ? 10 : 20
// // // // // // // // //                                       : 28,
// // // // // // // // //                                   fontWeight: FontWeight.bold,
// // // // // // // // //                                 ),
// // // // // // // // //                               ),
// // // // // // // // //                             SizedBox(
// // // // // // // // //                               height: size.width < 390 ? 5 : 10,
// // // // // // // // //                             ),
// // // // // // // // //                             if (size.width > 123)
// // // // // // // // //                            CustomTextAlart(
// // // // // // // // //                                 project['description'] ?? 'No description available',
// // // // // // // // //                                 style: TextStyle(
// // // // // // // // //                                   color: Colors.black,
// // // // // // // // //                                   fontSize: size.width < 990
// // // // // // // // //                                       ? size.width < 690
// // // // // // // // //                                           ? size.width < 540 ? 6 : 12
// // // // // // // // //                                           : 15
// // // // // // // // //                                       : 20,
// // // // // // // // //                                 ),
// // // // // // // // //                              textAlign: TextAlign.center,
// // // // // // // // //                               ),
// // // // // // // // //                           ],
// // // // // // // // //                         ),
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                   ),
// // // // // // // // //                 ),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //         ),
// // // // // // // // //       );
// // // // // // // // //     });
// // // // // // // // //   }
// // // // // // // // // }












// // // // // // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // // // // // import 'package:flutter/material.dart';

// // // // // // // // // class ProjectScreen extends StatefulWidget {
// // // // // // // // //   final List<Map<String, dynamic>> projectsList;
// // // // // // // // //   final bool hasProjects;

// // // // // // // // //   const ProjectScreen({
// // // // // // // // //     super.key,
// // // // // // // // //     required this.projectsList,
// // // // // // // // //     required this.hasProjects,
// // // // // // // // //   });

// // // // // // // // //   @override
// // // // // // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // // // // // }

// // // // // // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // // // // // //   List<bool> _isHovering = [];

// // // // // // // // //   @override
// // // // // // // // //   void initState() {
// // // // // // // // //     super.initState();
// // // // // // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // // // // // //   }

// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //     Size size = MediaQuery.of(context).size;

// // // // // // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // // // // // //       return Container(
// // // // // // // // //         height: size.height * 1.7,
// // // // // // // // //         color: const Color(0xff01478C),
// // // // // // // // //       );
// // // // // // // // //     }

// // // // // // // // //     return SingleChildScrollView(
// // // // // // // // //       child: Container(
// // // // // // // // //         padding: const EdgeInsets.all(20),
// // // // // // // // //         color: const Color(0xff01478C),
// // // // // // // // //         child: LayoutBuilder(
// // // // // // // // //           builder: (context, constraints) {
// // // // // // // // //             if (constraints.maxWidth < 840) {
// // // // // // // // //               return _buildMobileLayout(size);
// // // // // // // // //             } else {
// // // // // // // // //               return _buildDesktopLayout(size);
// // // // // // // // //             }
// // // // // // // // //           },
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   // ---------------- MOBILE ----------------
// // // // // // // // //   Widget _buildMobileLayout(Size size) {
// // // // // // // // //     return Column(
// // // // // // // // //       children: [
// // // // // // // // //         _title(size),
// // // // // // // // //         const SizedBox(height: 30),
// // // // // // // // //         Wrap(
// // // // // // // // //           alignment: WrapAlignment.center,
// // // // // // // // //           children: _buildProjectCards(size),
// // // // // // // // //         ),
// // // // // // // // //       ],
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   // ---------------- DESKTOP ----------------
// // // // // // // // //   Widget _buildDesktopLayout(Size size) {
// // // // // // // // //     return Column(
// // // // // // // // //       children: [
// // // // // // // // //         _title(size),
// // // // // // // // //         const SizedBox(height: 30),
// // // // // // // // //         Wrap(
// // // // // // // // //           alignment: WrapAlignment.center,
// // // // // // // // //           children: _buildProjectCards(size),
// // // // // // // // //         ),
// // // // // // // // //       ],
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   // ---------------- TITLE ----------------
// // // // // // // // //   Widget _title(Size size) {
// // // // // // // // //     return Column(
// // // // // // // // //       children: [
// // // // // // // // // Row(
// // // // // // // // //         mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //             children: [
// // // // // // // // //               Icon(
// // // // // // // // //                 Icons.computer,
// // // // // // // // //                 size: size.width < 540
// // // // // // // // //                     ? size.width < 390 ? 20 : 30
// // // // // // // // //                     : 35,
// // // // // // // // //                 color: Colors.white,
// // // // // // // // //               ),
// // // // // // // // //               SizedBox(width: 10),
// // // // // // // // //             CustomTextAlart(
// // // // // // // // //                 "Projects",
// // // // // // // // //                 style: TextStyle(
// // // // // // // // //                   fontSize: size.width < 540
// // // // // // // // //                       ? size.width < 390
// // // // // // // // //                           ? size.width < 203 ? 10 : 20
// // // // // // // // //                           : 30
// // // // // // // // //                       : 40,
// // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // //                   color: Colors.white,
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //               SizedBox(width: 10),
// // // // // // // // //             CustomTextAlart(
// // // // // // // // //                 "Made",
// // // // // // // // //                 style: TextStyle(
// // // // // // // // //                   color: Color(0xff1FF52D),
// // // // // // // // //                   fontSize: size.width < 540
// // // // // // // // //                       ? size.width < 390
// // // // // // // // //                           ? size.width < 203 ? 10 : 20
// // // // // // // // //                           : 30
// // // // // // // // //                       : 40,
// // // // // // // // //                   fontWeight: FontWeight.bold,
// // // // // // // // //                 ),
// // // // // // // // //               ),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //         SizedBox(height: size.width < 390 ? 10 : 20),
// // // // // // // // //       CustomTextAlart(
// // // // // // // // //           "Mobile Development",
// // // // // // // // //           style: TextStyle(
// // // // // // // // //             fontSize: size.width < 540
// // // // // // // // //                 ? size.width < 390 ? 20 : 30
// // // // // // // // //                 : 35,
// // // // // // // // //             fontWeight: FontWeight.bold,
// // // // // // // // //             color: Colors.white,
// // // // // // // // //           ),
// // // // // // // // //         ),
// // // // // // // // //         SizedBox(height: 30),





// // // // // // // // //         // Row(
// // // // // // // // //         //   mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //         //   children: [
// // // // // // // // //         //     const Icon(Icons.computer, color: Colors.white, size: 35),
// // // // // // // // //         //     const SizedBox(width: 10),
// // // // // // // // //         //     CustomTextAlart(
// // // // // // // // //         //       "Projects",
// // // // // // // // //         //       style: const TextStyle(
// // // // // // // // //         //         fontSize: 40,
// // // // // // // // //         //         fontWeight: FontWeight.bold,
// // // // // // // // //         //         color: Colors.white,
// // // // // // // // //         //       ),
// // // // // // // // //         //     ),
// // // // // // // // //         //     const SizedBox(width: 10),
// // // // // // // // //         //     CustomTextAlart(
// // // // // // // // //         //       "Made",
// // // // // // // // //         //       style: const TextStyle(
// // // // // // // // //         //         fontSize: 40,
// // // // // // // // //         //         fontWeight: FontWeight.bold,
// // // // // // // // //         //         color: Color(0xff1FF52D),
// // // // // // // // //         //       ),
// // // // // // // // //         //     ),
// // // // // // // // //         //   ],
// // // // // // // // //         // ),
// // // // // // // // //         // const SizedBox(height: 10),
// // // // // // // // //         // CustomTextAlart(
// // // // // // // // //         //   "Mobile Development",
// // // // // // // // //         //   style: const TextStyle(
// // // // // // // // //         //     fontSize: 30,
// // // // // // // // //         //     fontWeight: FontWeight.bold,
// // // // // // // // //         //     color: Colors.white,
// // // // // // // // //         //   ),
// // // // // // // // //         // ),
// // // // // // // // //       ],
// // // // // // // // //     );
// // // // // // // // //   }

// // // // // // // // //   // ---------------- PROJECT CARDS ----------------
// // // // // // // // //   List<Widget> _buildProjectCards(Size size) {
// // // // // // // // //     return List.generate(widget.projectsList.length, (index) {
// // // // // // // // //       final project = widget.projectsList[index];

// // // // // // // // //       return MouseRegion(
// // // // // // // // //         onEnter: (_) => setState(() => _isHovering[index] = true),
// // // // // // // // //         onExit: (_) => setState(() => _isHovering[index] = false),
// // // // // // // // //         child: Container(
// // // // // // // // //           margin: const EdgeInsets.all(10),
// // // // // // // // //           height: 260,
// // // // // // // // //           width: size.width < 700 ? 200 : 300,
// // // // // // // // //           decoration: BoxDecoration(
// // // // // // // // //             color: const Color(0xff0066CC),
// // // // // // // // //             borderRadius: BorderRadius.circular(6),
// // // // // // // // //           ),
// // // // // // // // //           child: Stack(
// // // // // // // // //             children: [
// // // // // // // // //               Positioned(
// // // // // // // // //                 bottom: 15,
// // // // // // // // //                 left: 15,
// // // // // // // // //                 child: CustomTextAlart(
// // // // // // // // //                   project['name'] ?? 'Project',
// // // // // // // // //                   style: const TextStyle(
// // // // // // // // //                     color: Colors.white,
// // // // // // // // //                     fontSize: 18,
// // // // // // // // //                     fontWeight: FontWeight.bold,
// // // // // // // // //                   ),
// // // // // // // // //                 ),
// // // // // // // // //               ),

// // // // // // // // //               // ---------- HOVER OVERLAY (FIXED) ----------
// // // // // // // // //               if (_isHovering[index])
// // // // // // // // //                 Positioned.fill(
// // // // // // // // //                   child: Container(
// // // // // // // // //                     decoration: BoxDecoration(
// // // // // // // // //                       color: Colors.white.withOpacity(0.75),
// // // // // // // // //                       borderRadius: BorderRadius.circular(6),
// // // // // // // // //                     ),
// // // // // // // // //                     child: Center(
// // // // // // // // //                       child: Container(
// // // // // // // // //                         constraints: const BoxConstraints(
// // // // // // // // //                           maxHeight: 160,
// // // // // // // // //                         ),
// // // // // // // // //                         padding: const EdgeInsets.all(12),
// // // // // // // // //                         child: SingleChildScrollView(
// // // // // // // // //                           physics: const BouncingScrollPhysics(),
// // // // // // // // //                           child: Column(
// // // // // // // // //                             mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //                             children: [
// // // // // // // // //                               CustomTextAlart(
// // // // // // // // //                                 project['name'] ?? 'Project',
// // // // // // // // //                                 textAlign: TextAlign.center,
// // // // // // // // //                                 style: const TextStyle(
// // // // // // // // //                                   color: Colors.black,
// // // // // // // // //                                   fontSize: 18,
// // // // // // // // //                                   fontWeight: FontWeight.bold,
// // // // // // // // //                                 ),
// // // // // // // // //                               ),
// // // // // // // // //                               const SizedBox(height: 8),
// // // // // // // // //                               CustomTextAlart(
// // // // // // // // //                                 project['description'] ??
// // // // // // // // //                                     'No description available',
// // // // // // // // //                                 textAlign: TextAlign.center,
// // // // // // // // //                                 style: const TextStyle(
// // // // // // // // //                                   color: Colors.black,
// // // // // // // // //                                   fontSize: 14,
// // // // // // // // //                                 ),
// // // // // // // // //                               ),
// // // // // // // // //                             ],
// // // // // // // // //                           ),
// // // // // // // // //                         ),
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                   ),
// // // // // // // // //                 ),
// // // // // // // // //             ],
// // // // // // // // //           ),
// // // // // // // // //         ),
// // // // // // // // //       );
// // // // // // // // //     });
// // // // // // // // //   }
// // // // // // // // // }















// // // // // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // // // // import 'package:flutter/material.dart';

// // // // // // // // class ProjectScreen extends StatefulWidget {
// // // // // // // //   final List<Map<String, dynamic>> projectsList;
// // // // // // // //   final bool hasProjects;

// // // // // // // //   const ProjectScreen({
// // // // // // // //     super.key,
// // // // // // // //     required this.projectsList,
// // // // // // // //     required this.hasProjects,
// // // // // // // //   });

// // // // // // // //   @override
// // // // // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // // // // }

// // // // // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // // // // //   List<bool> _isHovering = [];

// // // // // // // //   @override
// // // // // // // //   void initState() {
// // // // // // // //     super.initState();
// // // // // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // // // // //   }

// // // // // // // //   bool isMobile(BuildContext context) {
// // // // // // // //     return MediaQuery.of(context).size.width < 840;
// // // // // // // //   }

// // // // // // // //   @override
// // // // // // // //   Widget build(BuildContext context) {
// // // // // // // //     Size size = MediaQuery.of(context).size;

// // // // // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // // // // //       return Container(
// // // // // // // //         height: size.height * 1.7,
// // // // // // // //         color: const Color(0xff01478C),
// // // // // // // //       );
// // // // // // // //     }

// // // // // // // //     return SingleChildScrollView(
// // // // // // // //       child: Container(
// // // // // // // //         padding: const EdgeInsets.all(20),
// // // // // // // //         color: const Color(0xff01478C),
// // // // // // // //         child: LayoutBuilder(
// // // // // // // //           builder: (context, constraints) {
// // // // // // // //             if (constraints.maxWidth < 840) {
// // // // // // // //               return _buildMobileLayout(size);
// // // // // // // //             } else {
// // // // // // // //               return _buildDesktopLayout(size);
// // // // // // // //             }
// // // // // // // //           },
// // // // // // // //         ),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   // ---------------- MOBILE ----------------
// // // // // // // //   Widget _buildMobileLayout(Size size) {
// // // // // // // //     return Column(
// // // // // // // //       children: [
// // // // // // // //         _title(size),
// // // // // // // //         const SizedBox(height: 30),
// // // // // // // //         Wrap(
// // // // // // // //           alignment: WrapAlignment.center,
// // // // // // // //           children: _buildProjectCards(size),
// // // // // // // //         ),
// // // // // // // //       ],
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   // ---------------- DESKTOP ----------------
// // // // // // // //   Widget _buildDesktopLayout(Size size) {
// // // // // // // //     return Column(
// // // // // // // //       children: [
// // // // // // // //         _title(size),
// // // // // // // //         const SizedBox(height: 30),
// // // // // // // //         Wrap(
// // // // // // // //           alignment: WrapAlignment.center,
// // // // // // // //           children: _buildProjectCards(size),
// // // // // // // //         ),
// // // // // // // //       ],
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   // ---------------- TITLE ----------------
// // // // // // // //   Widget _title(Size size) {
// // // // // // // //     return Column(
// // // // // // // //       children: [
// // // // // // // //         Row(
// // // // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // //           children: [
// // // // // // // //             Icon(
// // // // // // // //               Icons.computer,
// // // // // // // //               size: size.width < 540
// // // // // // // //                   ? size.width < 390 ? 20 : 30
// // // // // // // //                   : 35,
// // // // // // // //               color: Colors.white,
// // // // // // // //             ),
// // // // // // // //             const SizedBox(width: 10),
// // // // // // // //             CustomTextAlart(
// // // // // // // //               "Projects",
// // // // // // // //               style: TextStyle(
// // // // // // // //                 fontSize: size.width < 540
// // // // // // // //                     ? size.width < 390
// // // // // // // //                         ? size.width < 203 ? 10 : 20
// // // // // // // //                         : 30
// // // // // // // //                     : 40,
// // // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // // //                 color: Colors.white,
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //             const SizedBox(width: 10),
// // // // // // // //             CustomTextAlart(
// // // // // // // //               "Made",
// // // // // // // //               style: TextStyle(
// // // // // // // //                 color: const Color(0xff1FF52D),
// // // // // // // //                 fontSize: size.width < 540
// // // // // // // //                     ? size.width < 390
// // // // // // // //                         ? size.width < 203 ? 10 : 20
// // // // // // // //                         : 30
// // // // // // // //                     : 40,
// // // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //           ],
// // // // // // // //         ),
// // // // // // // //         SizedBox(height: size.width < 390 ? 10 : 20),
// // // // // // // //         CustomTextAlart(
// // // // // // // //           "Mobile Development",
// // // // // // // //           style: TextStyle(
// // // // // // // //             fontSize: size.width < 540
// // // // // // // //                 ? size.width < 390 ? 20 : 30
// // // // // // // //                 : 35,
// // // // // // // //             fontWeight: FontWeight.bold,
// // // // // // // //             color: Colors.white,
// // // // // // // //           ),
// // // // // // // //         ),
// // // // // // // //         const SizedBox(height: 30),
// // // // // // // //       ],
// // // // // // // //     );
// // // // // // // //   }

// // // // // // // //   // ---------------- PROJECT CARDS ----------------
// // // // // // // //   List<Widget> _buildProjectCards(Size size) {
// // // // // // // //     final bool mobile = isMobile(context);

// // // // // // // //     return List.generate(widget.projectsList.length, (index) {
// // // // // // // //       final project = widget.projectsList[index];

// // // // // // // //       return MouseRegion(
// // // // // // // //         onEnter: mobile
// // // // // // // //             ? null
// // // // // // // //             : (_) => setState(() => _isHovering[index] = true),
// // // // // // // //         onExit: mobile
// // // // // // // //             ? null
// // // // // // // //             : (_) => setState(() => _isHovering[index] = false),
// // // // // // // //         child: Container(
// // // // // // // //           margin: const EdgeInsets.all(10),
// // // // // // // //           height: 260,
// // // // // // // //           width: size.width < 540
// // // // // // // //               ? size.width * 0.85 // Mobile - wider cards
// // // // // // // //               : size.width < 840
// // // // // // // //                   ? 260 // Tablet
// // // // // // // //                   : 300, // Desktop
// // // // // // // //           decoration: BoxDecoration(
// // // // // // // //             color: const Color(0xff0066CC),
// // // // // // // //             borderRadius: BorderRadius.circular(6),
// // // // // // // //           ),
// // // // // // // //           child: Stack(
// // // // // // // //             children: [
// // // // // // // //               Positioned(
// // // // // // // //                 bottom: 15,
// // // // // // // //                 left: 15,
// // // // // // // //                 right: 15,
// // // // // // // //                 child: CustomTextAlart(
// // // // // // // //                   project['name'] ?? 'Project',
// // // // // // // //                   style: const TextStyle(
// // // // // // // //                     color: Colors.white,
// // // // // // // //                     fontSize: 18,
// // // // // // // //                     fontWeight: FontWeight.bold,
// // // // // // // //                   ),
// // // // // // // //                 ),
// // // // // // // //               ),

// // // // // // // //               // -------- HOVER OVERLAY (DESKTOP ONLY) --------
// // // // // // // //               if (_isHovering[index] && !mobile)
// // // // // // // //                 Positioned.fill(
// // // // // // // //                   child: Container(
// // // // // // // //                     decoration: BoxDecoration(
// // // // // // // //                       color: Colors.white.withOpacity(0.75),
// // // // // // // //                       borderRadius: BorderRadius.circular(6),
// // // // // // // //                     ),
// // // // // // // //                     child: Center(
// // // // // // // //                       child: Container(
// // // // // // // //                         constraints: const BoxConstraints(maxHeight: 160),
// // // // // // // //                         padding: const EdgeInsets.all(12),
// // // // // // // //                         child: SingleChildScrollView(
// // // // // // // //                           physics: const BouncingScrollPhysics(),
// // // // // // // //                           child: Column(
// // // // // // // //                             mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // //                             children: [
// // // // // // // //                               CustomTextAlart(
// // // // // // // //                                 project['name'] ?? 'Project',
// // // // // // // //                                 textAlign: TextAlign.center,
// // // // // // // //                                 style: const TextStyle(
// // // // // // // //                                   color: Colors.black,
// // // // // // // //                                   fontSize: 18,
// // // // // // // //                                   fontWeight: FontWeight.bold,
// // // // // // // //                                 ),
// // // // // // // //                               ),
// // // // // // // //                               const SizedBox(height: 8),
// // // // // // // //                               CustomTextAlart(
// // // // // // // //                                 project['description'] ??
// // // // // // // //                                     'No description available',
// // // // // // // //                                 textAlign: TextAlign.center,
// // // // // // // //                                 style: const TextStyle(
// // // // // // // //                                   color: Colors.black,
// // // // // // // //                                   fontSize: 14,
// // // // // // // //                                 ),
// // // // // // // //                               ),
// // // // // // // //                             ],
// // // // // // // //                           ),
// // // // // // // //                         ),
// // // // // // // //                       ),
// // // // // // // //                     ),
// // // // // // // //                   ),
// // // // // // // //                 ),
// // // // // // // //             ],
// // // // // // // //           ),
// // // // // // // //         ),
// // // // // // // //       );
// // // // // // // //     });
// // // // // // // //   }
// // // // // // // // }














// // // // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // // // import 'package:flutter/material.dart';

// // // // // // // class ProjectScreen extends StatefulWidget {
// // // // // // //   final List<Map<String, dynamic>> projectsList;
// // // // // // //   final bool hasProjects;

// // // // // // //   const ProjectScreen({
// // // // // // //     super.key,
// // // // // // //     required this.projectsList,
// // // // // // //     required this.hasProjects,
// // // // // // //   });

// // // // // // //   @override
// // // // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // // // }

// // // // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // // // //   List<bool> _isHovering = [];

// // // // // // //   @override
// // // // // // //   void initState() {
// // // // // // //     super.initState();
// // // // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // // // //   }

// // // // // // //   bool isMobile(BuildContext context) {
// // // // // // //     return MediaQuery.of(context).size.width < 840;
// // // // // // //   }

// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     Size size = MediaQuery.of(context).size;

// // // // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // // // //       return Container(
// // // // // // //         height: size.height * 1.7,
// // // // // // //         color: const Color(0xff01478C),
// // // // // // //       );
// // // // // // //     }

// // // // // // //     return SingleChildScrollView(
// // // // // // //       child: Container(
// // // // // // //         padding: const EdgeInsets.all(20),
// // // // // // //         color: const Color(0xff01478C),
// // // // // // //         child: Column(
// // // // // // //           children: [
// // // // // // //             _title(size),
// // // // // // //             const SizedBox(height: 30),
// // // // // // //             Wrap(
// // // // // // //               alignment: WrapAlignment.center,
// // // // // // //               children: _buildProjectCards(size),
// // // // // // //             ),
// // // // // // //           ],
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ---------------- TITLE ----------------
// // // // // // //   Widget _title(Size size) {
// // // // // // //     return Column(
// // // // // // //       children: [
// // // // // // //         Row(
// // // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // //           children: [
// // // // // // //             const Icon(Icons.computer, color: Colors.white, size: 30),
// // // // // // //             const SizedBox(width: 10),
// // // // // // //             CustomTextAlart(
// // // // // // //               "Projects",
// // // // // // //               style: const TextStyle(
// // // // // // //                 fontSize: 40,
// // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // //                 color: Colors.white,
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //             const SizedBox(width: 10),
// // // // // // //             CustomTextAlart(
// // // // // // //               "Made",
// // // // // // //               style: const TextStyle(
// // // // // // //                 fontSize: 40,
// // // // // // //                 fontWeight: FontWeight.bold,
// // // // // // //                 color: Color(0xff1FF52D),
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           ],
// // // // // // //         ),
// // // // // // //         const SizedBox(height: 10),
// // // // // // //         const CustomTextAlart(
// // // // // // //           "Mobile Development",
// // // // // // //           style: TextStyle(
// // // // // // //             fontSize: 30,
// // // // // // //             fontWeight: FontWeight.bold,
// // // // // // //             color: Colors.white,
// // // // // // //           ),
// // // // // // //         ),
// // // // // // //       ],
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ---------------- PROJECT CARDS ----------------
// // // // // // //   List<Widget> _buildProjectCards(Size size) {
// // // // // // //     final bool mobile = isMobile(context);

// // // // // // //     return List.generate(widget.projectsList.length, (index) {
// // // // // // //       final project = widget.projectsList[index];

// // // // // // //       return MouseRegion(
// // // // // // //         onEnter: mobile
// // // // // // //             ? null
// // // // // // //             : (_) => setState(() => _isHovering[index] = true),
// // // // // // //         onExit: mobile
// // // // // // //             ? null
// // // // // // //             : (_) => setState(() => _isHovering[index] = false),
// // // // // // //         child: Container(
// // // // // // //           margin: const EdgeInsets.all(10),
// // // // // // //           height: mobile ? 320 : 260,
// // // // // // //           width: mobile
// // // // // // //               ? size.width * 0.85
// // // // // // //               : 300,
// // // // // // //           decoration: BoxDecoration(
// // // // // // //             color: const Color(0xff0066CC),
// // // // // // //             borderRadius: BorderRadius.circular(8),
// // // // // // //           ),
// // // // // // //           child: Stack(
// // // // // // //             children: [

// // // // // // //               // ---------- MOBILE CONTENT (ALWAYS VISIBLE) ----------
// // // // // // //               if (mobile)
// // // // // // //                 Padding(
// // // // // // //                   padding: const EdgeInsets.all(14),
// // // // // // //                   child: Column(
// // // // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //                     children: [
// // // // // // //                       CustomTextAlart(
// // // // // // //                         project['name'] ?? 'Project',
// // // // // // //                         style: const TextStyle(
// // // // // // //                           color: Colors.white,
// // // // // // //                           fontSize: 20,
// // // // // // //                           fontWeight: FontWeight.bold,
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                       const SizedBox(height: 10),
// // // // // // //                       Expanded(
// // // // // // //                         child: SingleChildScrollView(
// // // // // // //                           child: CustomTextAlart(
// // // // // // //                             project['description'] ??
// // // // // // //                                 'No description available',
// // // // // // //                             style: const TextStyle(
// // // // // // //                               color: Colors.white70,
// // // // // // //                               fontSize: 14,
// // // // // // //                             ),
// // // // // // //                           ),
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                     ],
// // // // // // //                   ),
// // // // // // //                 ),

// // // // // // //               // ---------- DESKTOP TITLE ----------
// // // // // // //               if (!mobile)
// // // // // // //                 Positioned(
// // // // // // //                   bottom: 15,
// // // // // // //                   left: 15,
// // // // // // //                   child: CustomTextAlart(
// // // // // // //                     project['name'] ?? 'Project',
// // // // // // //                     style: const TextStyle(
// // // // // // //                       color: Colors.white,
// // // // // // //                       fontSize: 18,
// // // // // // //                       fontWeight: FontWeight.bold,
// // // // // // //                     ),
// // // // // // //                   ),
// // // // // // //                 ),

// // // // // // //               // ---------- DESKTOP HOVER OVERLAY ----------
// // // // // // //               if (_isHovering[index] && !mobile)
// // // // // // //                 Positioned.fill(
// // // // // // //                   child: Container(
// // // // // // //                     decoration: BoxDecoration(
// // // // // // //                       color: Colors.white.withOpacity(0.75),
// // // // // // //                       borderRadius: BorderRadius.circular(8),
// // // // // // //                     ),
// // // // // // //                     child: Center(
// // // // // // //                       child: Padding(
// // // // // // //                         padding: const EdgeInsets.all(12),
// // // // // // //                         child: Column(
// // // // // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // //                           children: [
// // // // // // //                             CustomTextAlart(
// // // // // // //                               project['name'] ?? 'Project',
// // // // // // //                               textAlign: TextAlign.center,
// // // // // // //                               style: const TextStyle(
// // // // // // //                                 color: Colors.black,
// // // // // // //                                 fontSize: 18,
// // // // // // //                                 fontWeight: FontWeight.bold,
// // // // // // //                               ),
// // // // // // //                             ),
// // // // // // //                             const SizedBox(height: 8),
// // // // // // //                             CustomTextAlart(
// // // // // // //                               project['description'] ??
// // // // // // //                                   'No description available',
// // // // // // //                               textAlign: TextAlign.center,
// // // // // // //                               style: const TextStyle(
// // // // // // //                                 color: Colors.black,
// // // // // // //                                 fontSize: 14,
// // // // // // //                               ),
// // // // // // //                             ),
// // // // // // //                           ],
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                     ),
// // // // // // //                   ),
// // // // // // //                 ),
// // // // // // //             ],
// // // // // // //           ),
// // // // // // //         ),
// // // // // // //       );
// // // // // // //     });
// // // // // // //   }
// // // // // // // }






// // // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // // import 'package:flutter/material.dart';

// // // // // // class ProjectScreen extends StatefulWidget {
// // // // // //   final List<Map<String, dynamic>> projectsList;
// // // // // //   final bool hasProjects;

// // // // // //   const ProjectScreen({
// // // // // //     super.key,
// // // // // //     required this.projectsList,
// // // // // //     required this.hasProjects,
// // // // // //   });

// // // // // //   @override
// // // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // // }

// // // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // // //   List<bool> _isHovering = [];

// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // // //   }

// // // // // //   bool isMobile(BuildContext context) {
// // // // // //     return MediaQuery.of(context).size.width < 840;
// // // // // //   }

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     Size size = MediaQuery.of(context).size;

// // // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // // //       return Container(
// // // // // //         height: size.height * 1.7,
// // // // // //         color: const Color(0xff01478C),
// // // // // //       );
// // // // // //     }

// // // // // //     return SingleChildScrollView(
// // // // // //       child: Container(
// // // // // //         padding: const EdgeInsets.all(20),
// // // // // //         color: const Color(0xff01478C),
// // // // // //         child: Column(
// // // // // //           children: [
// // // // // //             _title(size),
// // // // // //             const SizedBox(height: 30),
// // // // // //             Wrap(
// // // // // //               alignment: WrapAlignment.center,
// // // // // //               children: _buildProjectCards(size),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }

// // // // // //   // ---------------- TITLE ----------------
// // // // // //   Widget _title(Size size) {
// // // // // //     return Column(
// // // // // //       children: [
// // // // // //         Row(
// // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // //           children: const [
// // // // // //             Icon(Icons.computer, color: Colors.white, size: 35),
// // // // // //             SizedBox(width: 10),
// // // // // //             CustomTextAlart(
// // // // // //               "Projects",
// // // // // //               style: TextStyle(
// // // // // //                 fontSize: 40,
// // // // // //                 fontWeight: FontWeight.bold,
// // // // // //                 color: Colors.white,
// // // // // //               ),
// // // // // //             ),
// // // // // //             SizedBox(width: 10),
// // // // // //             CustomTextAlart(
// // // // // //               "Made",
// // // // // //               style: TextStyle(
// // // // // //                 fontSize: 40,
// // // // // //                 fontWeight: FontWeight.bold,
// // // // // //                 color: Color(0xff1FF52D),
// // // // // //               ),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //         const SizedBox(height: 10),
// // // // // //         const CustomTextAlart(
// // // // // //           "Mobile Development",
// // // // // //           style: TextStyle(
// // // // // //             fontSize: 30,
// // // // // //             fontWeight: FontWeight.bold,
// // // // // //             color: Colors.white,
// // // // // //           ),
// // // // // //         ),
// // // // // //       ],
// // // // // //     );
// // // // // //   }

// // // // // //   // ---------------- PROJECT CARDS ----------------
// // // // // //   List<Widget> _buildProjectCards(Size size) {
// // // // // //     final bool mobile = isMobile(context);

// // // // // //     return List.generate(widget.projectsList.length, (index) {
// // // // // //       final project = widget.projectsList[index];

// // // // // //       return MouseRegion(
// // // // // //         onEnter: mobile
// // // // // //             ? null
// // // // // //             : (_) => setState(() => _isHovering[index] = true),
// // // // // //         onExit: mobile
// // // // // //             ? null
// // // // // //             : (_) => setState(() => _isHovering[index] = false),
// // // // // //         child: Container(
// // // // // //           margin: const EdgeInsets.all(10),
// // // // // //           height: mobile ? 320 : 260,
// // // // // //           width: mobile ? size.width * 0.85 : 300,
// // // // // //           decoration: BoxDecoration(
// // // // // //             color: const Color(0xff0066CC),
// // // // // //             borderRadius: BorderRadius.circular(8),
// // // // // //           ),
// // // // // //           child: Stack(
// // // // // //             children: [
// // // // // //               // ---------- MOBILE CONTENT ----------
// // // // // //               if (mobile)
// // // // // //                 Padding(
// // // // // //                   padding: const EdgeInsets.all(14),
// // // // // //                   child: Column(
// // // // // //                     children: [
// // // // // //                       // DESCRIPTION (TOP)
// // // // // //                       Expanded(
// // // // // //                         child: SingleChildScrollView(
// // // // // //                           child: CustomTextAlart(
// // // // // //                             project['description'] ??
// // // // // //                                 'No description available',
// // // // // //                             style: const TextStyle(
// // // // // //                               color: Colors.white70,
// // // // // //                               fontSize: 14,
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                       const SizedBox(height: 12),

// // // // // //                       // PROJECT NAME (BOTTOM)
// // // // // //                       Align(
// // // // // //                         alignment: Alignment.bottomLeft,
// // // // // //                         child: CustomTextAlart(
// // // // // //                           project['name'] ?? 'Project',
// // // // // //                           style: const TextStyle(
// // // // // //                             color: Colors.white,
// // // // // //                             fontSize: 20,
// // // // // //                             fontWeight: FontWeight.bold,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                 ),

// // // // // //               // ---------- DESKTOP TITLE ----------
// // // // // //               if (!mobile)
// // // // // //                 Positioned(
// // // // // //                   bottom: 15,
// // // // // //                   left: 15,
// // // // // //                   child: CustomTextAlart(
// // // // // //                     project['name'] ?? 'Project',
// // // // // //                     style: const TextStyle(
// // // // // //                       color: Colors.white,
// // // // // //                       fontSize: 18,
// // // // // //                       fontWeight: FontWeight.bold,
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ),

// // // // // //               // ---------- DESKTOP HOVER OVERLAY ----------
// // // // // //               if (_isHovering[index] && !mobile)
// // // // // //                 Positioned.fill(
// // // // // //                   child: Container(
// // // // // //                     decoration: BoxDecoration(
// // // // // //                       color: Colors.white.withOpacity(0.75),
// // // // // //                       borderRadius: BorderRadius.circular(8),
// // // // // //                     ),
// // // // // //                     child: Center(
// // // // // //                       child: Padding(
// // // // // //                         padding: const EdgeInsets.all(12),
// // // // // //                         child: Column(
// // // // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // // // //                           children: [
// // // // // //                             CustomTextAlart(
// // // // // //                               project['name'] ?? 'Project',
// // // // // //                               textAlign: TextAlign.center,
// // // // // //                               style: const TextStyle(
// // // // // //                                 color: Colors.black,
// // // // // //                                 fontSize: 18,
// // // // // //                                 fontWeight: FontWeight.bold,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                             const SizedBox(height: 8),
// // // // // //                             CustomTextAlart(
// // // // // //                               project['description'] ??
// // // // // //                                   'No description available',
// // // // // //                               textAlign: TextAlign.center,
// // // // // //                               style: const TextStyle(
// // // // // //                                 color: Colors.black,
// // // // // //                                 fontSize: 14,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //       );
// // // // // //     });
// // // // // //   }
// // // // // // }










// // // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // // import 'package:flutter/material.dart';

// // // // // // class ProjectScreen extends StatefulWidget {
// // // // // //   final List<Map<String, dynamic>> projectsList;
// // // // // //   final bool hasProjects;

// // // // // //   const ProjectScreen({
// // // // // //     super.key,
// // // // // //     required this.projectsList,
// // // // // //     required this.hasProjects,
// // // // // //   });

// // // // // //   @override
// // // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // // }

// // // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // // //   List<bool> _isHovering = [];

// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // // //   }

// // // // // //   bool isMobile(BuildContext context) {
// // // // // //     return MediaQuery.of(context).size.width < 840;
// // // // // //   }

// // // // // //   double cardWidth(BuildContext context) {
// // // // // //     double width = MediaQuery.of(context).size.width;

// // // // // //     if (width <= 450) {
// // // // // //       return width * 0.92; // 1 card per row
// // // // // //     } else if (width < 840) {
// // // // // //       return width * 0.45; // 2 cards per row
// // // // // //     } else {
// // // // // //       return 300; // Desktop
// // // // // //     }
// // // // // //   }

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     Size size = MediaQuery.of(context).size;

// // // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // // //       return Container(
// // // // // //         height: size.height * 1.7,
// // // // // //         color: const Color(0xff01478C),
// // // // // //       );
// // // // // //     }

// // // // // //     return SingleChildScrollView(
// // // // // //       child: Container(
// // // // // //         padding: const EdgeInsets.all(20),
// // // // // //         color: const Color(0xff01478C),
// // // // // //         child: Column(
// // // // // //           children: [
// // // // // //             _title(size),
// // // // // //             const SizedBox(height: 30),
// // // // // //             Wrap(
// // // // // //               alignment: WrapAlignment.center,
// // // // // //               runSpacing: 16,
// // // // // //               spacing: 16,
// // // // // //               children: _buildProjectCards(),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }

// // // // // //   // ---------------- TITLE ----------------
// // // // // //   Widget _title(Size size) {
// // // // // //     return Column(
// // // // // //       children:  [

// // // // // //   Row(
// // // // // //             mainAxisAlignment: MainAxisAlignment.center,
// // // // // //             children: [
// // // // // //               Icon(
// // // // // //                 Icons.computer,
// // // // // //                 size: size.width < 540
// // // // // //                     ? size.width < 390 ? 20 : 30
// // // // // //                     : 35,
// // // // // //                 color: Colors.white,
// // // // // //               ),
// // // // // //               SizedBox(width: 10),
// // // // // //             CustomTextAlart(
// // // // // //                 "Projects",
// // // // // //                 style: TextStyle(
// // // // // //                   fontSize: size.width < 540
// // // // // //                       ? size.width < 390
// // // // // //                           ? size.width < 203 ? 10 : 20
// // // // // //                           : 30
// // // // // //                       : 40,
// // // // // //                   fontWeight: FontWeight.bold,
// // // // // //                   color: Colors.white,
// // // // // //                 ),
// // // // // //               ),
// // // // // //               SizedBox(width: 10),
// // // // // //             CustomTextAlart(
// // // // // //                 "Made",
// // // // // //                 style: TextStyle(
// // // // // //                   color: Color(0xff1FF52D),
// // // // // //                   fontSize: size.width < 540
// // // // // //                       ? size.width < 390
// // // // // //                           ? size.width < 203 ? 10 : 20
// // // // // //                           : 30
// // // // // //                       : 40,
// // // // // //                   fontWeight: FontWeight.bold,
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ],
// // // // // //           ),





// // // // // //         // Row(
// // // // // //         //   mainAxisAlignment: MainAxisAlignment.center,
// // // // // //         //   children: [
// // // // // //         //     Icon(Icons.computer, color: Colors.white, size: 35),
// // // // // //         //     SizedBox(width: 10),
// // // // // //         //     CustomTextAlart(
// // // // // //         //       "Projects",
// // // // // //         //       style: TextStyle(
// // // // // //         //         fontSize: 40,
// // // // // //         //         fontWeight: FontWeight.bold,
// // // // // //         //         color: Colors.white,
// // // // // //         //       ),
// // // // // //         //     ),
// // // // // //         //     SizedBox(width: 10),
// // // // // //         //     CustomTextAlart(
// // // // // //         //       "Made",
// // // // // //         //       style: TextStyle(
// // // // // //         //         fontSize: 40,
// // // // // //         //         fontWeight: FontWeight.bold,
// // // // // //         //         color: Color(0xff1FF52D),
// // // // // //         //       ),
// // // // // //         //     ),
         
         
// // // // // //         //   ],
// // // // // //         // ),
    
    
    
// // // // // //         SizedBox(height: 10),
// // // // // //         CustomTextAlart(
// // // // // //           "Mobile Development",
// // // // // //           style: TextStyle(
// // // // // //             fontSize: 30,
// // // // // //             fontWeight: FontWeight.bold,
// // // // // //             color: Colors.white,
// // // // // //           ),
// // // // // //         ),
// // // // // //       ],
// // // // // //     );
// // // // // //   }

// // // // // //   // ---------------- PROJECT CARDS ----------------
// // // // // //   List<Widget> _buildProjectCards() {
// // // // // //     final bool mobile = isMobile(context);

// // // // // //     return List.generate(widget.projectsList.length, (index) {
// // // // // //       final project = widget.projectsList[index];

// // // // // //       return MouseRegion(
// // // // // //         onEnter: mobile
// // // // // //             ? null
// // // // // //             : (_) => setState(() => _isHovering[index] = true),
// // // // // //         onExit: mobile
// // // // // //             ? null
// // // // // //             : (_) => setState(() => _isHovering[index] = false),
// // // // // //         child: Container(
// // // // // //           height: mobile ? 320 : 260,
// // // // // //           width: cardWidth(context),
// // // // // //           decoration: BoxDecoration(
// // // // // //             color: const Color(0xff0066CC),
// // // // // //             borderRadius: BorderRadius.circular(8),
// // // // // //           ),
// // // // // //           child: Stack(
// // // // // //             children: [
// // // // // //               // ---------- MOBILE CONTENT ----------
// // // // // //               if (mobile)
// // // // // //                 Padding(
// // // // // //                   padding: const EdgeInsets.all(14),
// // // // // //                   child: Column(
// // // // // //                     children: [
// // // // // //                       // DESCRIPTION (TOP)
// // // // // //                       Expanded(
// // // // // //                         child: SingleChildScrollView(
// // // // // //                           child: CustomTextAlart(
// // // // // //                             project['description'] ??
// // // // // //                                 'No description available',
// // // // // //                             style: const TextStyle(
// // // // // //                               color: Colors.white,
// // // // // //                               fontSize: 20,
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                       const SizedBox(height: 12),

// // // // // //                       // PROJECT NAME (BOTTOM)
// // // // // //                       Align(
// // // // // //                         alignment: Alignment.bottomLeft,
// // // // // //                         child: CustomTextAlart(
// // // // // //                           project['name'] ?? 'Project',
// // // // // //                           style: const TextStyle(
// // // // // //                             color: Colors.white,
// // // // // //                             fontSize: 30,
// // // // // //                             fontWeight: FontWeight.bold,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                 ),

// // // // // //               // ---------- DESKTOP TITLE ----------
// // // // // //               if (!mobile)
// // // // // //                 Positioned(
// // // // // //                   bottom: 15,
// // // // // //                   left: 15,
// // // // // //                   child: CustomTextAlart(
// // // // // //                     project['name'] ?? 'Project',
// // // // // //                     style: const TextStyle(
// // // // // //                       color: Colors.white,
// // // // // //                       fontSize: 18,
// // // // // //                       fontWeight: FontWeight.bold,
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ),

// // // // // //               // ---------- DESKTOP HOVER ----------
// // // // // //               if (_isHovering[index] && !mobile)
// // // // // //                 Positioned.fill(
// // // // // //                   child: Container(
// // // // // //                     decoration: BoxDecoration(
// // // // // //                       color: Colors.white.withOpacity(0.75),
// // // // // //                       borderRadius: BorderRadius.circular(8),
// // // // // //                     ),
// // // // // //                     child: Center(
// // // // // //                       child: Padding(
// // // // // //                         padding: const EdgeInsets.all(12),
// // // // // //                         child: Column(
// // // // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // // // //                           children: [
// // // // // //                             CustomTextAlart(
// // // // // //                               project['name'] ?? 'Project',
// // // // // //                               style: const TextStyle(
// // // // // //                                 color: Colors.black,
// // // // // //                                 fontSize: 18,
// // // // // //                                 fontWeight: FontWeight.bold,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                             const SizedBox(height: 8),
// // // // // //                             CustomTextAlart(
// // // // // //                               project['description'] ??
// // // // // //                                   'No description available',
// // // // // //                               style: const TextStyle(
// // // // // //                                 color: Colors.black,
// // // // // //                                 fontSize: 14,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //       );
// // // // // //     });
// // // // // //   }
// // // // // // }







// // // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // // import 'package:flutter/material.dart';

// // // // // class ProjectScreen extends StatefulWidget {
// // // // //   final List<Map<String, dynamic>> projectsList;
// // // // //   final bool hasProjects;

// // // // //   const ProjectScreen({
// // // // //     super.key,
// // // // //     required this.projectsList,
// // // // //     required this.hasProjects,
// // // // //   });

// // // // //   @override
// // // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // // }

// // // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // // //   List<bool> _isHovering = [];

// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // // //   }

// // // // //   bool isMobile(BuildContext context) {
// // // // //     return MediaQuery.of(context).size.width < 840;
// // // // //   }

// // // // //   double cardWidth(BuildContext context) {
// // // // //     double width = MediaQuery.of(context).size.width;
// // // // //     if (width <= 450) return width * 0.92; // 1 card per row
// // // // //     if (width < 840) return width * 0.45;   // 2 cards per row
// // // // //     return 300;                              // Desktop default
// // // // //   }

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     Size size = MediaQuery.of(context).size;

// // // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // // //       return Container(
// // // // //         height: size.height * 1.7,
// // // // //         color: const Color(0xff01478C),
// // // // //       );
// // // // //     }

// // // // //     return SingleChildScrollView(
// // // // //       child: Container(
// // // // //         padding: const EdgeInsets.all(20),
// // // // //         color: const Color(0xff01478C),
// // // // //         child: Column(
// // // // //           children: [
// // // // //             _title(size),
// // // // //             const SizedBox(height: 30),
// // // // //             Wrap(
// // // // //               alignment: WrapAlignment.center,
// // // // //               runSpacing: 16,
// // // // //               spacing: 16,
// // // // //               children: _buildProjectCards(),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   // ---------------- TITLE ----------------
// // // // //   Widget _title(Size size) {
// // // // //     return Column(
// // // // //       children: [
// // // // //         Row(
// // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // //           children: [
// // // // //             Icon(
// // // // //               Icons.computer,
// // // // //               size: size.width < 540
// // // // //                   ? size.width < 390 ? 20 : 30
// // // // //                   : 35,
// // // // //               color: Colors.white,
// // // // //             ),
// // // // //             const SizedBox(width: 10),
// // // // //             CustomTextAlart(
// // // // //               "Projects",
// // // // //               style: TextStyle(
// // // // //                 fontSize: size.width < 540
// // // // //                     ? size.width < 390
// // // // //                         ? size.width < 203 ? 10 : 20
// // // // //                         : 30
// // // // //                     : 40,
// // // // //                 fontWeight: FontWeight.bold,
// // // // //                 color: Colors.white,
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(width: 10),
// // // // //             CustomTextAlart(
// // // // //               "Made",
// // // // //               style: TextStyle(
// // // // //                 color: const Color(0xff1FF52D),
// // // // //                 fontSize: size.width < 540
// // // // //                     ? size.width < 390
// // // // //                         ? size.width < 203 ? 10 : 20
// // // // //                         : 30
// // // // //                     : 40,
// // // // //                 fontWeight: FontWeight.bold,
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //         const SizedBox(height: 10),
// // // // //         CustomTextAlart(
// // // // //           "Mobile Development",
// // // // //           style: TextStyle(
// // // // //             fontSize: 30,
// // // // //             fontWeight: FontWeight.bold,
// // // // //             color: Colors.white,
// // // // //           ),
// // // // //         ),
// // // // //       ],
// // // // //     );
// // // // //   }

// // // // //   // ---------------- PROJECT CARDS ----------------
// // // // //   List<Widget> _buildProjectCards() {
// // // // //     final bool mobile = isMobile(context);

// // // // //     return List.generate(widget.projectsList.length, (index) {
// // // // //       final project = widget.projectsList[index];

// // // // //       return MouseRegion(
// // // // //         onEnter: mobile
// // // // //             ? null
// // // // //             : (_) => setState(() => _isHovering[index] = true),
// // // // //         onExit: mobile
// // // // //             ? null
// // // // //             : (_) => setState(() => _isHovering[index] = false),
// // // // //         child: Container(
// // // // //           width: cardWidth(context),
// // // // //           decoration: BoxDecoration(
// // // // //             color: const Color(0xff0066CC),
// // // // //             borderRadius: BorderRadius.circular(8),
// // // // //           ),
// // // // //           child: Stack(
// // // // //             children: [
// // // // //               // ---------------- MOBILE: TEXT ALWAYS VISIBLE ----------------
// // // // //               if (mobile)
// // // // //                 Padding(
// // // // //                   padding: const EdgeInsets.all(14),
// // // // //                   child: Column(
// // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                     children: [
// // // // //                       CustomTextAlart(
// // // // //                         project['description'] ?? 'No description available',
// // // // //                         style: const TextStyle(
// // // // //                           color: Colors.white70,
// // // // //                           fontSize: 14,
// // // // //                         ),
// // // // //                       ),
// // // // //                       const SizedBox(height: 12),
// // // // //                       CustomTextAlart(
// // // // //                         project['name'] ?? 'Project',
// // // // //                         style: const TextStyle(
// // // // //                           color: Colors.white,
// // // // //                           fontSize: 20,
// // // // //                           fontWeight: FontWeight.bold,
// // // // //                         ),
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),

// // // // //               // ---------------- DESKTOP: HOVER OVERLAY ----------------
// // // // //               if (!mobile && _isHovering[index])
// // // // //                 Positioned.fill(
// // // // //                   child: Container(
// // // // //                     decoration: BoxDecoration(
// // // // //                       color: Colors.white.withOpacity(0.75),
// // // // //                       borderRadius: BorderRadius.circular(8),
// // // // //                     ),
// // // // //                     child: Center(
// // // // //                       child: Padding(
// // // // //                         padding: const EdgeInsets.all(12),
// // // // //                         child: Column(
// // // // //                           mainAxisSize: MainAxisSize.min,
// // // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // // //                           children: [
// // // // //                             CustomTextAlart(
// // // // //                               project['name'] ?? 'Project',
// // // // //                               style: const TextStyle(
// // // // //                                 color: Colors.black,
// // // // //                                 fontSize: 18,
// // // // //                                 fontWeight: FontWeight.bold,
// // // // //                               ),
// // // // //                             ),
// // // // //                             const SizedBox(height: 8),
// // // // //                             CustomTextAlart(
// // // // //                               project['description'] ?? 'No description available',
// // // // //                               style: const TextStyle(
// // // // //                                 color: Colors.black,
// // // // //                                 fontSize: 14,
// // // // //                               ),
// // // // //                             ),
// // // // //                           ],
// // // // //                         ),
// // // // //                       ),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       );
// // // // //     });
// // // // //   }
// // // // // }










// // // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // // import 'package:flutter/material.dart';

// // // // class ProjectScreen extends StatefulWidget {
// // // //   final List<Map<String, dynamic>> projectsList;
// // // //   final bool hasProjects;

// // // //   const ProjectScreen({
// // // //     super.key,
// // // //     required this.projectsList,
// // // //     required this.hasProjects,
// // // //   });

// // // //   @override
// // // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // // }

// // // // class _ProjectScreenState extends State<ProjectScreen> {
// // // //   List<bool> _isHovering = [];

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // //   }

// // // //   bool isMobile(BuildContext context) {
// // // //     return MediaQuery.of(context).size.width < 840;
// // // //   }

// // // //   double cardWidth(BuildContext context) {
// // // //     double width = MediaQuery.of(context).size.width;
// // // //     if (width <= 450) return width * 0.92; // 1 card per row
// // // //     if (width < 840) return width * 0.45;   // 2 cards per row
// // // //     return 300;                              // Desktop default
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     Size size = MediaQuery.of(context).size;

// // // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // //       return Container(
// // // //         height: size.height * 1.7,
// // // //         color: const Color(0xff01478C),
// // // //       );
// // // //     }

// // // //     return SingleChildScrollView(
// // // //       child: Container(
// // // //         padding: const EdgeInsets.all(20),
// // // //         color: const Color(0xff01478C),
// // // //         child: Column(
// // // //           children: [
// // // //             _title(size),
// // // //             const SizedBox(height: 30),
// // // //             Wrap(
// // // //               alignment: WrapAlignment.center,
// // // //               runSpacing: 16,
// // // //               spacing: 16,
// // // //               children: _buildProjectCards(),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _title(Size size) {
// // // //     return Column(
// // // //       children: [
// // // //         Row(
// // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // //           children: [
// // // //             Icon(
// // // //               Icons.computer,
// // // //               size: size.width < 540
// // // //                   ? size.width < 390 ? 20 : 30
// // // //                   : 35,
// // // //               color: Colors.white,
// // // //             ),
// // // //             const SizedBox(width: 10),
// // // //             CustomTextAlart(
// // // //               "Projects",
// // // //               style: TextStyle(
// // // //                 fontSize: size.width < 540
// // // //                     ? size.width < 390
// // // //                         ? size.width < 203 ? 10 : 20
// // // //                         : 30
// // // //                     : 40,
// // // //                 fontWeight: FontWeight.bold,
// // // //                 color: Colors.white,
// // // //               ),
// // // //             ),
// // // //             const SizedBox(width: 10),
// // // //             CustomTextAlart(
// // // //               "Made",
// // // //               style: TextStyle(
// // // //                 color: const Color(0xff1FF52D),
// // // //                 fontSize: size.width < 540
// // // //                     ? size.width < 390
// // // //                         ? size.width < 203 ? 10 : 20
// // // //                         : 30
// // // //                     : 40,
// // // //                 fontWeight: FontWeight.bold,
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //         const SizedBox(height: 10),
// // // //         CustomTextAlart(
// // // //           "Mobile Development",
// // // //           style: TextStyle(
// // // //             fontSize: 30,
// // // //             fontWeight: FontWeight.bold,
// // // //             color: Colors.white,
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   List<Widget> _buildProjectCards() {
// // // //     final bool mobile = isMobile(context);

// // // //     return List.generate(widget.projectsList.length, (index) {
// // // //       final project = widget.projectsList[index];

// // // //       return MouseRegion(
// // // //         onEnter: mobile
// // // //             ? null
// // // //             : (_) => setState(() => _isHovering[index] = true),
// // // //         onExit: mobile
// // // //             ? null
// // // //             : (_) => setState(() => _isHovering[index] = false),
// // // //         child: Container(
// // // //           width: cardWidth(context),
// // // //           decoration: BoxDecoration(
// // // //             color: const Color(0xff0066CC),
// // // //             borderRadius: BorderRadius.circular(8),
// // // //           ),
// // // //           child: Stack(
// // // //             children: [
// // // //               // ---------------- ALWAYS VISIBLE CARD CONTENT ----------------
// // // //               Padding(
// // // //                 padding: const EdgeInsets.all(14),
// // // //                 child: Column(
// // // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     if (mobile)
// // // //                       Column(
// // // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // // //                         children: [
// // // //                           CustomTextAlart(
// // // //                             project['description'] ?? 'No description available',
// // // //                             style: const TextStyle(
// // // //                               color: Colors.white70,
// // // //                               fontSize: 14,
// // // //                             ),
// // // //                           ),
// // // //                           const SizedBox(height: 12),
// // // //                           CustomTextAlart(
// // // //                             project['name'] ?? 'Project',
// // // //                             style: const TextStyle(
// // // //                               color: Colors.white,
// // // //                               fontSize: 20,
// // // //                               fontWeight: FontWeight.bold,
// // // //                             ),
// // // //                           ),
// // // //                         ],
// // // //                       )
// // // //                     else
// // // //                       // Desktop: Card visible, text hidden until hover
// // // //                       Container(
// // // //                         height: 80, // Placeholder height to keep card visible
// // // //                       ),
// // // //                   ],
// // // //                 ),
// // // //               ),

// // // //               // ---------------- DESKTOP HOVER OVERLAY ----------------
// // // //               if (!mobile && _isHovering[index])
// // // //                 Positioned.fill(
// // // //                   child: Container(
// // // //                     decoration: BoxDecoration(
// // // //                       color: Colors.white.withOpacity(0.75),
// // // //                       borderRadius: BorderRadius.circular(8),
// // // //                     ),
// // // //                     child: Center(
// // // //                       child: Padding(
// // // //                         padding: const EdgeInsets.all(12),
// // // //                         child: Column(
// // // //                           mainAxisSize: MainAxisSize.min,
// // // //                           mainAxisAlignment: MainAxisAlignment.center,
// // // //                           children: [
// // // //                             CustomTextAlart(
// // // //                               project['name'] ?? 'Project',
// // // //                               style: const TextStyle(
// // // //                                 color: Colors.black,
// // // //                                 fontSize: 18,
// // // //                                 fontWeight: FontWeight.bold,
// // // //                               ),
// // // //                             ),
// // // //                             const SizedBox(height: 8),
// // // //                             CustomTextAlart(
// // // //                               project['description'] ?? 'No description available',
// // // //                               style: const TextStyle(
// // // //                                 color: Colors.black,
// // // //                                 fontSize: 14,
// // // //                               ),
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       );
// // // //     });
// // // //   }
// // // // }

























// // // //  import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // //  import 'package:flutter/material.dart';

// // // //  class ProjectScreen extends StatefulWidget {
// // // //    final List<Map<String, dynamic>> projectsList;
// // // //    final bool hasProjects;

// // // //    const ProjectScreen({
// // // //      super.key,
// // // //      required this.projectsList,
// // // //      required this.hasProjects,
// // // //    });

// // // //    @override
// // // //    State<ProjectScreen> createState() => _ProjectScreenState();
// // // //  }

// // // //  class _ProjectScreenState extends State<ProjectScreen> {
// // // //    List<bool> _isHovering = [];

// // // //    @override
// // // //    void initState() {
// // // //      super.initState();
// // // //      _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // // //    }

// // // //    bool isMobile(BuildContext context) {
// // // //      return MediaQuery.of(context).size.width < 840;
// // // //    }

// // // //    @override
// // // //    Widget build(BuildContext context) {
// // // //      Size size = MediaQuery.of(context).size;

// // // //      if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // // //        return Container(
// // // //          height: size.height * 1.7,
// // // //          color: const Color(0xff01478C),
// // // //        );
// // // //      }

// // // //      return SingleChildScrollView(
// // // //        child: Container(
// // // //          padding: const EdgeInsets.all(20),
// // // //          color: const Color(0xff01478C),
// // // //          child: LayoutBuilder(
// // // //            builder: (context, constraints) {
// // // //              if (constraints.maxWidth < 840) {
// // // //                return _buildMobileLayout(size);
// // // //              } else {
// // // //                return _buildDesktopLayout(size);
// // // //              }
// // // //            },
// // // //          ),
// // // //        ),
// // // //      );
// // // //    }

// // // //    // ---------------- MOBILE ----------------
// // // //    Widget _buildMobileLayout(Size size) {
// // // //      return Column(
// // // //        children: [
// // // //          _title(size),
// // // //          const SizedBox(height: 30),
// // // //          Wrap(
// // // //            alignment: WrapAlignment.center,
// // // //            children: _buildProjectCards(size),
// // // //          ),
// // // //        ],
// // // //      );
// // // //    }

// // // //    // ---------------- DESKTOP ----------------
// // // //    Widget _buildDesktopLayout(Size size) {
// // // //      return Column(
// // // //        children: [
// // // //          _title(size),
// // // //          const SizedBox(height: 30),
// // // //          Wrap(
// // // //            alignment: WrapAlignment.center,
// // // //            children: _buildProjectCards(size),
// // // //          ),
// // // //        ],
// // // //      );
// // // //    }

// // // //    // ---------------- TITLE ----------------
// // // //    Widget _title(Size size) {
// // // //      return Column(
// // // //        children: [
// // // //          Row(
// // // //            mainAxisAlignment: MainAxisAlignment.center,
// // // //            children: [
// // // //              Icon(
// // // //                Icons.computer,
// // // //                size: size.width < 540
// // // //                    ? size.width < 390 ? 20 : 30
// // // //                    : 35,
// // // //                color: Colors.white,
// // // //              ),
// // // //              const SizedBox(width: 10),
// // // //              CustomTextAlart(
// // // //                "Projects",
// // // //                style: TextStyle(
// // // //                  fontSize: size.width < 540
// // // //                      ? size.width < 390
// // // //                          ? size.width < 203 ? 10 : 20
// // // //                          : 30
// // // //                      : 40,
// // // //                  fontWeight: FontWeight.bold,
// // // //                  color: Colors.white,
// // // //                ),
// // // //              ),
// // // //              const SizedBox(width: 10),
// // // //              CustomTextAlart(
// // // //                "Made",
// // // //                style: TextStyle(
// // // //                  color: const Color(0xff1FF52D),
// // // //                  fontSize: size.width < 540
// // // //                      ? size.width < 390
// // // //                          ? size.width < 203 ? 10 : 20
// // // //                          : 30
// // // //                      : 40,
// // // //                  fontWeight: FontWeight.bold,
// // // //                ),
// // // //              ),
// // // //            ],
// // // //          ),
// // // //          SizedBox(height: size.width < 390 ? 10 : 20),
// // // //          CustomTextAlart(
// // // //            "Mobile Development",
// // // //            style: TextStyle(
// // // //              fontSize: size.width < 540
// // // //                  ? size.width < 390 ? 20 : 30
// // // //                  : 35,
// // // //              fontWeight: FontWeight.bold,
// // // //              color: Colors.white,
// // // //            ),
// // // //          ),
// // // //          const SizedBox(height: 30),
// // // //        ],
// // // //      );
// // // //    }

// // // //    // ---------------- PROJECT CARDS ----------------
// // // //    List<Widget> _buildProjectCards(Size size) {
// // // //      final bool mobile = isMobile(context);

// // // //      return List.generate(widget.projectsList.length, (index) {
// // // //        final project = widget.projectsList[index];

// // // //        return MouseRegion(
// // // //          onEnter: mobile
// // // //              ? null
// // // //              : (_) => setState(() => _isHovering[index] = true),
// // // //          onExit: mobile
// // // //              ? null
// // // //              : (_) => setState(() => _isHovering[index] = false),
// // // //          child: Container(
// // // //            margin: const EdgeInsets.all(10),
// // // //            height: 260,
// // // //            width: size.width < 540
// // // //                ? size.width * 0.85 // Mobile - wider cards
// // // //                : size.width < 840
// // // //                    ? 260 // Tablet
// // // //                    : 300, // Desktop
// // // //            decoration: BoxDecoration(
// // // //              color: const Color(0xff0066CC),
// // // //              borderRadius: BorderRadius.circular(6),
// // // //            ),
// // // //            child: Stack(
// // // //              children: [
// // // //                Positioned(
// // // //                  bottom: 15,
// // // //                  left: 15,
// // // //                  right: 15,
// // // //                  child: CustomTextAlart(
// // // //                    project['name'] ?? 'Project',
// // // //                    style: const TextStyle(
// // // //                      color: Colors.white,
// // // //                      fontSize: 18,
// // // //                      fontWeight: FontWeight.bold,
// // // //                    ),
// // // //                  ),
// // // //                ),

// // // //                // -------- HOVER OVERLAY (DESKTOP ONLY) --------
// // // //                if (_isHovering[index] && !mobile)
// // // //                  Positioned.fill(
// // // //                    child: Container(
// // // //                      decoration: BoxDecoration(
// // // //                        color: Colors.white.withOpacity(0.75),
// // // //                        borderRadius: BorderRadius.circular(6),
// // // //                      ),
// // // //                      child: Center(
// // // //                        child: Container(
// // // //                          constraints: const BoxConstraints(maxHeight: 160),
// // // //                          padding: const EdgeInsets.all(12),
// // // //                          child: SingleChildScrollView(
// // // //                            physics: const BouncingScrollPhysics(),
// // // //                            child: Column(
// // // //                              mainAxisAlignment: MainAxisAlignment.center,
// // // //                              children: [
// // // //                                CustomTextAlart(
// // // //                                  project['name'] ?? 'Project',
// // // //                                  textAlign: TextAlign.center,
// // // //                                  style: const TextStyle(
// // // //                                    color: Colors.black,
// // // //                                    fontSize: 18,
// // // //                                    fontWeight: FontWeight.bold,
// // // //                                  ),
// // // //                                ),
// // // //                                const SizedBox(height: 8),
// // // //                                CustomTextAlart(
// // // //                                  project['description'] ??
// // // //                                      'No description available',
// // // //                                  textAlign: TextAlign.center,
// // // //                                  style: const TextStyle(
// // // //                                    color: Colors.black,
// // // //                                    fontSize: 14,
// // // //                                  ),
// // // //                                ),
// // // //                              ],
// // // //                            ),
// // // //                          ),
// // // //                        ),
// // // //                      ),
// // // //                    ),
// // // //                  ),
// // // //              ],
// // // //            ),
// // // //          ),
// // // //        );
// // // //      });
// // // //    }
// // // //  }











// // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // import 'package:flutter/material.dart';

// // // class ProjectScreen extends StatefulWidget {
// // //   final List<Map<String, dynamic>> projectsList;
// // //   final bool hasProjects;

// // //   const ProjectScreen({
// // //     super.key,
// // //     required this.projectsList,
// // //     required this.hasProjects,
// // //   });

// // //   @override
// // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // }

// // // class _ProjectScreenState extends State<ProjectScreen> {
// // //   List<bool> _isHovering = [];

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // //   }

// // //   bool isMobile(BuildContext context) {
// // //     return MediaQuery.of(context).size.width < 840;
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     Size size = MediaQuery.of(context).size;

// // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // //       return Container(
// // //         height: size.height * 1.7,
// // //         color: const Color(0xff01478C),
// // //       );
// // //     }

// // //     return SingleChildScrollView(
// // //       child: Container(
// // //         padding: const EdgeInsets.all(20),
// // //         color: const Color(0xff01478C),
// // //         child: LayoutBuilder(
// // //           builder: (context, constraints) {
// // //             if (constraints.maxWidth < 840) {
// // //               return _buildMobileLayout(size);
// // //             } else {
// // //               return _buildDesktopLayout(size);
// // //             }
// // //           },
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // ---------------- MOBILE ----------------
// // //   Widget _buildMobileLayout(Size size) {
// // //     return Column(
// // //       children: [
// // //         _title(size),
// // //         const SizedBox(height: 30),
// // //         Wrap(
// // //           alignment: WrapAlignment.center,
// // //           children: _buildProjectCards(size),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // ---------------- DESKTOP ----------------
// // //   Widget _buildDesktopLayout(Size size) {
// // //     return Column(
// // //       children: [
// // //         _title(size),
// // //         const SizedBox(height: 30),
// // //         Wrap(
// // //           alignment: WrapAlignment.center,
// // //           children: _buildProjectCards(size),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // ---------------- TITLE ----------------
// // //   Widget _title(Size size) {
// // //     return Column(
// // //       children: [
// // //         Row(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             Icon(
// // //               Icons.computer,
// // //               size: size.width < 540
// // //                   ? size.width < 390
// // //                       ? 20
// // //                       : 30
// // //                   : 35,
// // //               color: Colors.white,
// // //             ),
// // //             const SizedBox(width: 10),
// // //             CustomTextAlart(
// // //               "Projects",
// // //               style: TextStyle(
// // //                 fontSize: size.width < 540
// // //                     ? size.width < 390
// // //                         ? size.width < 203
// // //                             ? 10
// // //                             : 20
// // //                         : 30
// // //                     : 40,
// // //                 fontWeight: FontWeight.bold,
// // //                 color: Colors.white,
// // //               ),
// // //             ),
// // //             const SizedBox(width: 10),
// // //             CustomTextAlart(
// // //               "Made",
// // //               style: TextStyle(
// // //                 color: const Color(0xff1FF52D),
// // //                 fontSize: size.width < 540
// // //                     ? size.width < 390
// // //                         ? size.width < 203
// // //                             ? 10
// // //                             : 20
// // //                         : 30
// // //                     : 40,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         SizedBox(height: size.width < 390 ? 10 : 20),
// // //         CustomTextAlart(
// // //           "Mobile Development",
// // //           style: TextStyle(
// // //             fontSize: size.width < 540
// // //                 ? size.width < 390
// // //                     ? 20
// // //                     : 30
// // //                 : 35,
// // //             fontWeight: FontWeight.bold,
// // //             color: Colors.white,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 30),
// // //       ],
// // //     );
// // //   }

// // //   // ---------------- PROJECT CARDS ----------------
// // //   List<Widget> _buildProjectCards(Size size) {
// // //     final bool mobile = isMobile(context);

// // //     return List.generate(widget.projectsList.length, (index) {
// // //       final project = widget.projectsList[index];

// // //       return MouseRegion(
// // //         onEnter: mobile
// // //             ? null
// // //             : (_) => setState(() => _isHovering[index] = true),
// // //         onExit: mobile
// // //             ? null
// // //             : (_) => setState(() => _isHovering[index] = false),
// // //         child: Container(
// // //           margin: const EdgeInsets.all(10),
// // //           width: size.width < 540
// // //               ? size.width * 0.85 // Mobile - wider cards
// // //               : size.width < 840
// // //                   ? 260 // Tablet
// // //                   : 300, // Desktop
// // //           height: mobile ? null : 260, // dynamic height for mobile
// // //           decoration: BoxDecoration(
// // //             color: const Color(0xff0066CC),
// // //             borderRadius: BorderRadius.circular(6),
// // //           ),
// // //           child: Stack(
// // //             children: [
// // //               // Always show project name and description on mobile
// // //               Positioned(
// // //                 bottom: 15,
// // //                 left: 15,
// // //                 right: 15,
// // //                 child: Column(
// // //                   crossAxisAlignment: CrossAxisAlignment.start,
// // //                   children: [
// // //                     CustomTextAlart(
// // //                       project['name'] ?? 'Project',
// // //                       style: const TextStyle(
// // //                         color: Colors.white,
// // //                         fontSize: 18,
// // //                         fontWeight: FontWeight.bold,
// // //                       ),
// // //                     ),
// // //                     if (mobile) ...[
// // //                       const SizedBox(height: 8),
// // //                       CustomTextAlart(
// // //                         project['description'] ?? 'No description available',
// // //                         style: const TextStyle(
// // //                           color: Colors.white,
// // //                           fontSize: 14,
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ],
// // //                 ),
// // //               ),

// // //               // Hover overlay for desktop only
// // //               if (_isHovering[index] && !mobile)
// // //                 Positioned.fill(
// // //                   child: Container(
// // //                     decoration: BoxDecoration(
// // //                       color: Colors.white.withOpacity(0.75),
// // //                       borderRadius: BorderRadius.circular(6),
// // //                     ),
// // //                     child: Center(
// // //                       child: Container(
// // //                         constraints: const BoxConstraints(maxHeight: 160),
// // //                         padding: const EdgeInsets.all(12),
// // //                         child: SingleChildScrollView(
// // //                           physics: const BouncingScrollPhysics(),
// // //                           child: Column(
// // //                             mainAxisAlignment: MainAxisAlignment.center,
// // //                             children: [
// // //                               CustomTextAlart(
// // //                                 project['name'] ?? 'Project',
// // //                                 textAlign: TextAlign.center,
// // //                                 style: const TextStyle(
// // //                                   color: Colors.black,
// // //                                   fontSize: 18,
// // //                                   fontWeight: FontWeight.bold,
// // //                                 ),
// // //                               ),
// // //                               const SizedBox(height: 8),
// // //                               CustomTextAlart(
// // //                                 project['description'] ??
// // //                                     'No description available',
// // //                                 textAlign: TextAlign.center,
// // //                                 style: const TextStyle(
// // //                                   color: Colors.black,
// // //                                   fontSize: 14,
// // //                                 ),
// // //                               ),
// // //                             ],
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ),
// // //             ],
// // //           ),
// // //         ),
// // //       );
// // //     });
// // //   }
// // // }





















// // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // import 'package:flutter/material.dart';

// // // class ProjectScreen extends StatefulWidget {
// // //   final List<Map<String, dynamic>> projectsList;
// // //   final bool hasProjects;

// // //   const ProjectScreen({
// // //     super.key,
// // //     required this.projectsList,
// // //     required this.hasProjects,
// // //   });

// // //   @override
// // //   State<ProjectScreen> createState() => _ProjectScreenState();
// // // }

// // // class _ProjectScreenState extends State<ProjectScreen> {
// // //   List<bool> _isHovering = [];

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _isHovering = List.generate(widget.projectsList.length, (_) => false);
// // //   }

// // //   bool isMobile(BuildContext context) {
// // //     return MediaQuery.of(context).size.width < 840;
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     Size size = MediaQuery.of(context).size;

// // //     if (!widget.hasProjects || widget.projectsList.isEmpty) {
// // //       return Container(
// // //         height: size.height * 1.7,
// // //         color: const Color(0xff01478C),
// // //       );
// // //     }

// // //     return SingleChildScrollView(
// // //       child: Container(
// // //         padding: const EdgeInsets.all(20),
// // //         color: const Color(0xff01478C),
// // //         child: LayoutBuilder(
// // //           builder: (context, constraints) {
// // //             if (constraints.maxWidth < 840) {
// // //               return _buildMobileLayout(size);
// // //             } else {
// // //               return _buildDesktopLayout(size);
// // //             }
// // //           },
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // ---------------- MOBILE ----------------
// // //   Widget _buildMobileLayout(Size size) {
// // //     return Column(
// // //       children: [
// // //         _title(size),
// // //         const SizedBox(height: 30),
// // //         Wrap(
// // //           alignment: WrapAlignment.center,
// // //           children: _buildProjectCards(size),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // ---------------- DESKTOP ----------------
// // //   Widget _buildDesktopLayout(Size size) {
// // //     return Column(
// // //       children: [
// // //         _title(size),
// // //         const SizedBox(height: 30),
// // //         Wrap(
// // //           alignment: WrapAlignment.center,
// // //           children: _buildProjectCards(size),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // ---------------- TITLE ----------------
// // //   Widget _title(Size size) {
// // //     return Column(
// // //       children: [
// // //         Row(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             Icon(
// // //               Icons.computer,
// // //               size: size.width < 540
// // //                   ? size.width < 390
// // //                       ? 20
// // //                       : 30
// // //                   : 35,
// // //               color: Colors.white,
// // //             ),
// // //             const SizedBox(width: 10),
// // //             CustomTextAlart(
// // //               "Projects",
// // //               style: TextStyle(
// // //                 fontSize: size.width < 540
// // //                     ? size.width < 390
// // //                         ? size.width < 203
// // //                             ? 10
// // //                             : 20
// // //                         : 30
// // //                     : 40,
// // //                 fontWeight: FontWeight.bold,
// // //                 color: Colors.white,
// // //               ),
// // //             ),
// // //             const SizedBox(width: 10),
// // //             CustomTextAlart(
// // //               "Made",
// // //               style: TextStyle(
// // //                 color: const Color(0xff1FF52D),
// // //                 fontSize: size.width < 540
// // //                     ? size.width < 390
// // //                         ? size.width < 203
// // //                             ? 10
// // //                             : 20
// // //                         : 30
// // //                     : 40,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //         SizedBox(height: size.width < 390 ? 10 : 20),
// // //         CustomTextAlart(
// // //           "Mobile Development",
// // //           style: TextStyle(
// // //             fontSize: size.width < 540
// // //                 ? size.width < 390
// // //                     ? 20
// // //                     : 30
// // //                 : 35,
// // //             fontWeight: FontWeight.bold,
// // //             color: Colors.white,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 30),
// // //       ],
// // //     );
// // //   }

// // //   // ---------------- PROJECT CARDS ----------------
// // //   List<Widget> _buildProjectCards(Size size) {
// // //     final bool mobile = isMobile(context);

// // //     return List.generate(widget.projectsList.length, (index) {
// // //       final project = widget.projectsList[index];

// // //       return MouseRegion(
// // //         onEnter: mobile
// // //             ? null
// // //             : (_) => setState(() => _isHovering[index] = true),
// // //         onExit: mobile
// // //             ? null
// // //             : (_) => setState(() => _isHovering[index] = false),
// // //         child: Container(
// // //           margin: const EdgeInsets.all(10),
// // //           width: size.width < 540
// // //               ? size.width * 0.85 // Mobile - wider cards
// // //               : size.width < 840
// // //                   ? 260 // Tablet
// // //                   : 300, // Desktop
// // //           height: mobile ? null : 260, // dynamic height for mobile
// // //           decoration: BoxDecoration(
// // //             color: const Color(0xff0066CC),
// // //             borderRadius: BorderRadius.circular(6),
// // //           ),
// // //           child: mobile
// // //               // Mobile layout: simple column with padding
// // //               ? Padding(
// // //                   padding: const EdgeInsets.all(15),
// // //                   child: Column(
// // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // //                     children: [
// // //                       CustomTextAlart(
// // //                         project['name'] ?? 'Project',
// // //                         style: const TextStyle(
// // //                           color: Colors.white,
// // //                           fontSize: 18,
// // //                           fontWeight: FontWeight.bold,
// // //                         ),
// // //                       ),
// // //                       const SizedBox(height: 8),
// // //                       CustomTextAlart(
// // //                         project['description'] ?? 'No description available',
// // //                         style: const TextStyle(
// // //                           color: Colors.white,
// // //                           fontSize: 14,
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 )
// // //               // Desktop layout: Stack with hover overlay
// // //               : Stack(
// // //                   children: [
// // //                     Positioned(
// // //                       bottom: 15,
// // //                       left: 15,
// // //                       right: 15,
// // //                       child: CustomTextAlart(
// // //                         project['name'] ?? 'Project',
// // //                         style: const TextStyle(
// // //                           color: Colors.white,
// // //                           fontSize: 18,
// // //                           fontWeight: FontWeight.bold,
// // //                         ),
// // //                       ),
// // //                     ),
// // //                     if (_isHovering[index])
// // //                       Positioned.fill(
// // //                         child: Container(
// // //                           decoration: BoxDecoration(
// // //                             color: Colors.white.withOpacity(0.75),
// // //                             borderRadius: BorderRadius.circular(6),
// // //                           ),
// // //                           child: Center(
// // //                             child: Container(
// // //                               constraints: const BoxConstraints(maxHeight: 160),
// // //                               padding: const EdgeInsets.all(12),
// // //                               child: SingleChildScrollView(
// // //                                 physics: const BouncingScrollPhysics(),
// // //                                 child: Column(
// // //                                   mainAxisAlignment: MainAxisAlignment.center,
// // //                                   children: [
// // //                                     CustomTextAlart(
// // //                                       project['name'] ?? 'Project',
// // //                                       textAlign: TextAlign.center,
// // //                                       style: const TextStyle(
// // //                                         color: Colors.black,
// // //                                         fontSize: 18,
// // //                                         fontWeight: FontWeight.bold,
// // //                                       ),
// // //                                     ),
// // //                                     const SizedBox(height: 8),
// // //                                     CustomTextAlart(
// // //                                       project['description'] ??
// // //                                           'No description available',
// // //                                       textAlign: TextAlign.center,
// // //                                       style: const TextStyle(
// // //                                         color: Colors.black,
// // //                                         fontSize: 14,
// // //                                       ),
// // //                                     ),
// // //                                   ],
// // //                                 ),
// // //                               ),
// // //                             ),
// // //                           ),
// // //                         ),
// // //                       ),
// // //                   ],
// // //                 ),
// // //         ),
// // //       );
// // //     });
// // //   }
// // // }








// // // import 'package:animate_do/animate_do.dart' show FadeInUpBig;
// // // import 'package:cv_builder/views/portfolio_builder_feature/widget/app_colors.dart'
// // //     show AppColors;
// // // import 'package:cv_builder/views/portfolio_builder_feature/widget/app_text_styles.dart';
// // // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// // // import 'package:flutter/material.dart';
// // // import 'package:url_launcher/url_launcher.dart';

// // // class WorkScreen extends StatefulWidget {
// // //   final List<Map<String, dynamic>>? cvData;
// // //   const WorkScreen({super.key, this.cvData});

// // //   @override
// // //   State<WorkScreen> createState() => _WorkScreenState();
// // // }

// // // class _WorkScreenState extends State<WorkScreen> {
// // //   int? hoveredIndex;

// // //   List<Map<String, dynamic>> projects = [];
// // //   bool hasProjects = false;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _initializeProjects();
// // //   }

// // //   void _initializeProjects() {
// // //     // Reset
// // //     projects = [];
// // //     hasProjects = false;

// // //     // Check if in preview mode (cvData is null)
// // //     final isPreviewMode = widget.cvData == null;

// // //     if (widget.cvData?.isNotEmpty == true) {
// // //       // Try multiple possible JSON structures
// // //       final sectionNames = [
// // //         'projects',
// // //         'projects_section',
// // //         'work',
// // //         'work_section',
// // //       ];

// // //       for (var sectionName in sectionNames) {
// // //         final sectionData = widget.cvData![0][sectionName];

// // //         if (sectionData is Map) {
// // //           // Try different possible keys for projects array
// // //           final projectKeys = ['projects', 'items', 'work'];

// // //           for (var projectKey in projectKeys) {
// // //             final rawProjects = sectionData[projectKey] as List?;
// // //             if (rawProjects != null && rawProjects.isNotEmpty) {
// // //               projects = rawProjects
// // //                   .where((project) {
// // //                     if (project is Map) {
// // //                       final name = (project['name'] ?? project['title'] ?? '')
// // //                           .toString()
// // //                           .trim();
// // //                       return name.isNotEmpty;
// // //                     }
// // //                     return false;
// // //                   })
// // //                   .map((project) {
// // //                     return {
// // //                       'name': (project['name'] ?? project['title'] ?? '')
// // //                           .toString()
// // //                           .trim(),
// // //                       'description':
// // //                           (project['description'] ?? project['desc'] ?? '')
// // //                               .toString()
// // //                               .trim(),
// // //                       'preview_url':
// // //                           (project['preview_url'] ??
// // //                                   project['url'] ??
// // //                                   project['link'] ??
// // //                                   '')
// // //                               .toString()
// // //                               .trim(),
// // //                     };
// // //                   })
// // //                   .toList();

// // //               hasProjects = projects.isNotEmpty;
// // //               if (hasProjects) return; // Exit if found valid projects
// // //             }
// // //           }
// // //         } else if (sectionData is List) {
// // //           // If the section itself is an array
// // //           projects = sectionData
// // //               .where((project) {
// // //                 if (project is Map) {
// // //                   final name = (project['name'] ?? project['title'] ?? '')
// // //                       .toString()
// // //                       .trim();
// // //                   return name.isNotEmpty;
// // //                 }
// // //                 return false;
// // //               })
// // //               .map((project) {
// // //                 return {
// // //                   'name': (project['name'] ?? project['title'] ?? '')
// // //                       .toString()
// // //                       .trim(),
// // //                   'description':
// // //                       (project['description'] ?? project['desc'] ?? '')
// // //                           .toString()
// // //                           .trim(),
// // //                   'preview_url':
// // //                       (project['preview_url'] ??
// // //                               project['url'] ??
// // //                               project['link'] ??
// // //                               '')
// // //                           .toString()
// // //                           .trim(),
// // //                 };
// // //               })
// // //               .toList();

// // //           hasProjects = projects.isNotEmpty;
// // //           if (hasProjects) return; // Exit if found valid projects
// // //         }
// // //       }

// // //       // If no valid projects found in JSON, don't show anything
// // //       hasProjects = false;
// // //       projects = [];
// // //     } else {
// // //       // No JSON data
// // //       if (isPreviewMode) {
// // //         // Show default projects only in preview mode
// // //         projects = [
// // //           {
// // //             "name": "Chatbot App",
// // //             "description":
// // //                 "Built a responsive AI Chatbot using Flutter and Gemini API for real-time conversations.",
// // //             "preview_url": "https://muqadastajamal.github.io/M.AI-preview/",
// // //           },
// // //           {
// // //             "name": "Weather App",
// // //             "description":
// // //                 "Developed a responsive Weather App using Flutter, REST API, and Provider for live weather updates.",
// // //             "preview_url": "https://muqadastajamal.github.io/weather-app-live/",
// // //           },
// // //           {
// // //             "name": "Todo App",
// // //             "description":
// // //                 "Built a responsive To-Do App using Flutter, Provider, SharedPreferences, and Lottie for task management.",
// // //             "preview_url": "https://muqadastajamal.github.io/Todo-preview/",
// // //           },
// // //         ];
// // //         hasProjects = true;
// // //       } else {
// // //         // Not preview mode and no JSON data - don't show
// // //         hasProjects = false;
// // //         projects = [];
// // //       }
// // //     }
// // //   }

// // //   Future<void> _launchUrl(String url) async {
// // //     final Uri uri = Uri.parse(url);
// // //     if (await canLaunchUrl(uri)) {
// // //       await launchUrl(uri, mode: LaunchMode.externalApplication);
// // //     } else {
// // //       throw 'Could not launch $url';
// // //     }
// // //   }

// // //   bool _isValidUrl(String url) {
// // //     if (url.isEmpty || url == 'null') return false;
// // //     return url.startsWith('http://') || url.startsWith('https://');
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     // Check if we should show this section
// // //     if (!hasProjects || projects.isEmpty) {
// // //       return Container();
// // //     }

// // //     final s = MediaQuery.of(context).size;

// // //     return Center(
// // //       child: Container(
// // //         constraints: const BoxConstraints(maxWidth: 1200),
// // //         padding: s.width < 172 ? EdgeInsets.all(10) : EdgeInsets.all(16),
// // //         // constraints: const BoxConstraints(maxWidth: 1200),
// // //         // padding: s.width < 172 ? EdgeInsets.all(10) : EdgeInsets.all(16),
// // //         child: Column(
// // //           children: [
// // //             if (s.width > 267)
// // //               Row(
// // //                 mainAxisAlignment: MainAxisAlignment.center,
// // //                 children: [
// // //                   CustomTextAlart(
// // //                     "Latest",
// // //                     style: AppTextStyles.HeadingStyle(
// // //                       color: AppColors.white,
// // //                       fontWeight: FontWeight.bold,
// // //                       fontsize: s.width < 600 ? 28 : 45,
// // //                     ),
// // //                   ),
// // //                   CustomTextAlart(
// // //                     " Projects",
// // //                     style: AppTextStyles.monteseratStyle(
// // //                       color: AppColors.Theme,
// // //                       fontWeight: FontWeight.bold,
// // //                       fontsize: s.width < 600 ? 28 : 45,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             if (s.width < 266)
// // //               Column(
// // //                 children: [
// // //                   CustomTextAlart(
// // //                     "Latest",
// // //                     style: AppTextStyles.HeadingStyle(
// // //                       color: AppColors.white,
// // //                       fontWeight: FontWeight.bold,
// // //                       fontsize: s.width < 600 ? 28 : 45,
// // //                     ),
// // //                   ),
// // //                   CustomTextAlart(
// // //                     " Projects",
// // //                     style: AppTextStyles.monteseratStyle(
// // //                       color: AppColors.Theme,
// // //                       fontWeight: FontWeight.bold,
// // //                       fontsize: s.width < 600 ? 28 : 45,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             SizedBox(height: s.width < 172 ? 10 : 20),
// // //             GridView.builder(
// // //               shrinkWrap: true,
// // //               physics: const NeverScrollableScrollPhysics(),
// // //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// // //                 crossAxisCount: s.width > 1000
// // //                     ? 3
// // //                     : s.width > 600
// // //                     ? 2
// // //                     : 1,
// // //                 crossAxisSpacing: 16,
// // //                 mainAxisSpacing: 16,
// // //                 childAspectRatio: 1,
// // //               ),
// // //               itemCount: projects.length,
// // //               itemBuilder: (context, index) {
// // //                 final project = projects[index];
// // //                 final previewUrl = project["preview_url"]?.toString() ?? '';
// // //                 final hasUrl = _isValidUrl(previewUrl);
// // //                 final name = project["name"]?.toString() ?? 'Project';
// // //                 final description = project["description"]?.toString() ?? '';

// // //                 return InkWell(
// // //                   onTap: hasUrl ? () => _launchUrl(previewUrl) : null,
// // //                   onHover: hasUrl
// // //                       ? (hovering) {
// // //                           setState(() {
// // //                             hoveredIndex = hovering ? index : null;
// // //                           });
// // //                         }
// // //                       : null,
// // //                   child: FadeInUpBig(
// // //                     duration: const Duration(milliseconds: 1200),
// // //                     child: Container(
// // //                       decoration: BoxDecoration(
// // //                         color: AppColors.grey[200],
// // //                         borderRadius: BorderRadius.circular(16),
// // //                         boxShadow: [
// // //                           BoxShadow(
// // //                             color: AppColors.black.withOpacity(0.1),
// // //                             blurRadius: 10,
// // //                             offset: const Offset(0, 4),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                       child: Stack(
// // //                         children: [
// // //                           // Project Title with BG (always visible at bottom)
// // //                           Positioned(
// // //                             left: 0,
// // //                             right: 0,
// // //                             bottom: 0,
// // //                             child: Container(
// // //                               padding: const EdgeInsets.symmetric(
// // //                                 vertical: 12,
// // //                                 horizontal: 16,
// // //                               ),
// // //                               decoration: BoxDecoration(
// // //                                 color: AppColors.white.withOpacity(0.9),
// // //                                 borderRadius: const BorderRadius.vertical(
// // //                                   bottom: Radius.circular(16),
// // //                                 ),
// // //                               ),
// // //                               child: CustomTextAlart(
// // //                                 name,
// // //                                 style: AppTextStyles.HeadingStyle(
// // //                                   color: AppColors.black,
// // //                                   fontsize: s.width < 240 ? 20 : 24,
// // //                                   fontWeight: FontWeight.bold,
// // //                                 ),
// // //                               ),
// // //                             ),
// // //                           ),

// // //                           // Hover Overlay
// // //                           Positioned.fill(
// // //                             child: AnimatedOpacity(
// // //                               opacity: hoveredIndex == index && hasUrl ? 1 : 0,
// // //                               duration: const Duration(milliseconds: 300),
// // //                               child: Container(
// // //                                 decoration: BoxDecoration(
// // //                                   borderRadius: BorderRadius.circular(16),
// // //                                   gradient: LinearGradient(
// // //                                     colors: [
// // //                                       AppColors.white.withOpacity(0.9),
// // //                                       AppColors.bg.withOpacity(0.8),
// // //                                     ],
// // //                                     begin: Alignment.topCenter,
// // //                                     end: Alignment.bottomCenter,
// // //                                   ),
// // //                                 ),
// // //                                 child: Center(
// // //                                   child: Padding(
// // //                                     padding: s.width > 224
// // //                                         ? EdgeInsets.all(10)
// // //                                         : EdgeInsets.all(16.0),
// // //                                     child: Column(
// // //                                       mainAxisAlignment:
// // //                                           MainAxisAlignment.center,
// // //                                       crossAxisAlignment:
// // //                                           CrossAxisAlignment.center,
// // //                                       children: [
// // //                                         CustomTextAlart(
// // //                                           overflow: s.width > 220
// // //                                               ? TextOverflow.clip
// // //                                               : TextOverflow.ellipsis,
// // //                                           description,
// // //                                           style: AppTextStyles.HeadingStyle(
// // //                                             color: AppColors.white,
// // //                                             fontsize: s.width < 257
// // //                                                 ? s.width < 224
// // //                                                       ? 12
// // //                                                       : 14
// // //                                                 : 16,
// // //                                             fontWeight: FontWeight.w500,
// // //                                           ),
// // //                                           textAlign: s.width > 224
// // //                                               ? TextAlign.start
// // //                                               : TextAlign.center,
// // //                                         ),
// // //                                         SizedBox(
// // //                                           height: s.width > 224
// // //                                               ? s.width > 220
// // //                                                     ? 5
// // //                                                     : 10
// // //                                               : 20,
// // //                                         ),
// // //                                         // View Button - Only show if URL exists
// // //                                         if (hasUrl)
// // //                                           Container(
// // //                                             height: s.width > 224 ? 30 : 35,
// // //                                             width: s.width > 224 ? 60 : 80,
// // //                                             decoration: BoxDecoration(
// // //                                               borderRadius:
// // //                                                   BorderRadius.circular(10),
// // //                                               color: AppColors.bg,
// // //                                             ),
// // //                                             child: Center(
// // //                                               child: CustomTextAlart(
// // //                                                 "View",
// // //                                                 style:
// // //                                                     AppTextStyles.HeadingStyle(
// // //                                                       color: AppColors.white,
// // //                                                       fontsize: s.width < 224
// // //                                                           ? 15
// // //                                                           : 18,
// // //                                                       fontWeight:
// // //                                                           FontWeight.bold,
// // //                                                     ),
// // //                                               ),
// // //                                             ),
// // //                                           ),
// // //                                       ],
// // //                                     ),
// // //                                   ),
// // //                                 ),
// // //                               ),
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 );
// // //               },
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // import 'package:animate_do/animate_do.dart';
// // import 'package:flutter/material.dart';
// // import 'package:url_launcher/url_launcher.dart';

// // import 'package:cv_builder/views/portfolio_builder_feature/widget/app_colors.dart';
// // import 'package:cv_builder/views/portfolio_builder_feature/widget/app_text_styles.dart';
// // import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';

// // class WorkScreen extends StatefulWidget {
// //   final List<Map<String, dynamic>>? cvData;
// //   const WorkScreen({super.key, this.cvData});

// //   @override
// //   State<WorkScreen> createState() => _WorkScreenState();
// // }

// // class _WorkScreenState extends State<WorkScreen> {
// //   int? hoveredIndex;

// //   List<Map<String, dynamic>> projects = [];
// //   bool hasProjects = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeProjects();
// //   }

// //   void _initializeProjects() {
// //     projects = [];
// //     hasProjects = false;

// //     if (widget.cvData == null) {
// //       projects = [
// //         {
// //           "name": "Chatbot App",
// //           "description":
// //               "Built a responsive AI Chatbot using Flutter and Gemini API.",
// //           "preview_url": "https://example.com",
// //         },
// //         {
// //           "name": "Weather App",
// //           "description":
// //               "Live weather app using Flutter and REST APIs.",
// //           "preview_url": "https://example.com",
// //         },
// //       ];
// //       hasProjects = true;
// //     }
// //   }

// //   Future<void> _launchUrl(String url) async {
// //     final uri = Uri.parse(url);
// //     if (await canLaunchUrl(uri)) {
// //       await launchUrl(uri, mode: LaunchMode.externalApplication);
// //     }
// //   }

// //   bool _isValidUrl(String url) {
// //     return url.startsWith('http');
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     if (!hasProjects) return const SizedBox();

// //     final s = MediaQuery.of(context).size;
// //     final bool isDesktop = s.width > 600;

// //     return Center(
// //       child: Container(
// //         constraints: const BoxConstraints(maxWidth: 1200),
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             const SizedBox(height: 20),

// //             /// 🔹 GRID
// //             GridView.builder(
// //               shrinkWrap: true,
// //               physics: const NeverScrollableScrollPhysics(),
// //               itemCount: projects.length,
// //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //                 crossAxisCount: s.width > 1000
// //                     ? 3
// //                     : s.width > 600
// //                         ? 2
// //                         : 1,
// //                 crossAxisSpacing: 16,
// //                 mainAxisSpacing: 16,
// //                 childAspectRatio: 1,
// //               ),
// //               itemBuilder: (context, index) {
// //                 final project = projects[index];
// //                 final name = project['name'] ?? '';
// //                 final description = project['description'] ?? '';
// //                 final previewUrl = project['preview_url'] ?? '';
// //                 final hasUrl = _isValidUrl(previewUrl);

// //                 return MouseRegion(
// //                   onEnter: isDesktop
// //                       ? (_) => setState(() => hoveredIndex = index)
// //                       : null,
// //                   onExit: isDesktop
// //                       ? (_) => setState(() => hoveredIndex = null)
// //                       : null,
// //                   child: InkWell(
// //                     onTap: hasUrl ? () => _launchUrl(previewUrl) : null,
// //                     child: FadeInUpBig(
// //                       duration: const Duration(milliseconds: 900),
// //                       child: Container(
// //                         constraints: const BoxConstraints(minHeight: 200),
// //                         decoration: BoxDecoration(
// //                           color: AppColors.grey[200],
// //                           borderRadius: BorderRadius.circular(16),
// //                           boxShadow: [
// //                             BoxShadow(
// //                               color: Colors.black.withOpacity(0.1),
// //                               blurRadius: 10,
// //                             ),
// //                           ],
// //                         ),
// //                         child: Stack(
// //                           children: [
// //                             /// 🔹 PROJECT TITLE (always visible)
// //                             Positioned(
// //                               left: 0,
// //                               right: 0,
// //                               bottom: 0,
// //                               child: Container(
// //                                 padding: const EdgeInsets.all(12),
// //                                 decoration: BoxDecoration(
// //                                   color: Colors.white.withOpacity(0.95),
// //                                   borderRadius: const BorderRadius.vertical(
// //                                     bottom: Radius.circular(16),
// //                                   ),
// //                                 ),
// //                                 child: CustomTextAlart(
// //                                   name,
// //                                   style: AppTextStyles.HeadingStyle(
// //                                     color: Colors.black,
// //                                     fontsize:
// //                                         s.width < 240 ? 18 : 22, // ✅ max 22px
// //                                     fontWeight: FontWeight.bold,
// //                                   ),
// //                                 ),
// //                               ),
// //                             ),

// //                             /// 🔹 HOVER CONTENT (desktop only)
// //                             Positioned.fill(
// //                               child: IgnorePointer(
// //                                 ignoring:
// //                                     hoveredIndex != index || !isDesktop,
// //                                 child: AnimatedOpacity(
// //                                   opacity: hoveredIndex == index && isDesktop
// //                                       ? 1
// //                                       : 0,
// //                                   duration:
// //                                       const Duration(milliseconds: 250),
// //                                   child: Container(
// //                                     decoration: BoxDecoration(
// //                                       borderRadius: BorderRadius.circular(16),
// //                                       color:
// //                                           AppColors.bg.withOpacity(0.9),
// //                                     ),
// //                                     padding: const EdgeInsets.all(14),
// //                                     child: Column(
// //                                       mainAxisAlignment:
// //                                           MainAxisAlignment.center,
// //                                       children: [
// //                                         CustomTextAlart(
// //                                           description,
// //                                           maxLines: 4,
// //                                           overflow:
// //                                               TextOverflow.ellipsis,
// //                                           textAlign: TextAlign.center,
// //                                           style: AppTextStyles
// //                                               .monteseratStyle(
// //                                             color: Colors.white,
// //                                             fontsize:
// //                                                 s.width < 240 ? 12 : 14,
// //                                           ),
// //                                         ),
// //                                         const SizedBox(height: 12),
// //                                         if (hasUrl)
// //                                           Container(
// //                                             height: 34,
// //                                             width: 80,
// //                                             alignment: Alignment.center,
// //                                             decoration: BoxDecoration(
// //                                               color: AppColors.Theme,
// //                                               borderRadius:
// //                                                   BorderRadius.circular(10),
// //                                             ),
// //                                             child: CustomTextAlart(
// //                                               "View",
// //                                               style:
// //                                                   AppTextStyles.HeadingStyle(
// //                                                 color: Colors.white,
// //                                                 fontsize: 16,
// //                                                 fontWeight:
// //                                                     FontWeight.bold,
// //                                               ),
// //                                             ),
// //                                           ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 );
// //               },
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:animate_do/animate_do.dart';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// import 'package:cv_builder/views/portfolio_builder_feature/widget/app_colors.dart';
// import 'package:cv_builder/views/portfolio_builder_feature/widget/app_text_styles.dart';
// import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';

// class WorkScreen extends StatefulWidget {
//   final List<Map<String, dynamic>>? cvData;
//   const WorkScreen({super.key, this.cvData});

//   @override
//   State<WorkScreen> createState() => _WorkScreenState();
// }

// class _WorkScreenState extends State<WorkScreen> {
//   int? hoveredIndex;

//   List<Map<String, dynamic>> projects = [];
//   bool hasProjects = false;

//   @override
//   void initState() {
//     super.initState();
//     _initializeProjects();
//   }

//   void _initializeProjects() {
//     projects = [];
//     hasProjects = false;

//     if (widget.cvData == null) {
//       projects = [
//         {
//           "name": "Chatbot App",
//           "description":
//               "Built a responsive AI Chatbot using Flutter and Gemini API.",
//           "preview_url": "https://example.com",
//         },
//         {
//           "name": "Weather App",
//           "description": "Live weather app using Flutter and REST APIs.",
//           "preview_url": "https://example.com",
//         },
//       ];
//       hasProjects = true;
//     }
//   }

//   Future<void> _launchUrl(String url) async {
//     final uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     }
//   }

//   bool _isValidUrl(String url) {
//     return url.startsWith('http');
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!hasProjects) return const SizedBox();

//     final s = MediaQuery.of(context).size;
//     final bool isDesktop = s.width > 600;

//     return Center(
//       child: Container(
//         constraints: const BoxConstraints(maxWidth: 1200),
//         padding: const EdgeInsets.all(16),
//         child: GridView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: projects.length,
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: s.width > 1000
//                 ? 3
//                 : s.width > 600
//                 ? 2
//                 : 1,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//             childAspectRatio: 1,
//           ),
//           itemBuilder: (context, index) {
//             final project = projects[index];
//             final name = project['name'] ?? '';
//             final description = project['description'] ?? '';
//             final previewUrl = project['preview_url'] ?? '';
//             final hasUrl = _isValidUrl(previewUrl);

//             return MouseRegion(
//               onEnter: isDesktop
//                   ? (_) => setState(() => hoveredIndex = index)
//                   : null,
//               onExit: isDesktop
//                   ? (_) => setState(() => hoveredIndex = null)
//                   : null,
//               child: InkWell(
//                 onTap: hasUrl ? () => _launchUrl(previewUrl) : null,
//                 child: FadeInUpBig(
//                   duration: const Duration(milliseconds: 900),
//                   child: Container(
//                     constraints: const BoxConstraints(minHeight: 200),
//                     decoration: BoxDecoration(
//                       color: AppColors.grey[200],
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 10,
//                         ),
//                       ],
//                     ),
//                     child: Stack(
//                       children: [
//                         /// 🔹 MOBILE CONTENT (always visible)
//                         if (!isDesktop)
//                           Padding(
//                             padding: const EdgeInsets.all(14),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 CustomTextAlart(
//                                   description,
//                                   maxLines: 4,
//                                   overflow: TextOverflow.ellipsis,
//                                   textAlign: TextAlign.center,
//                                   style: AppTextStyles.monteseratStyle(
//                                     color: Colors.black87,
//                                     fontsize: s.width < 240 ? 12 : 14,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 12),
//                                 if (hasUrl)
//                                   Container(
//                                     height: 34,
//                                     width: 80,
//                                     alignment: Alignment.center,
//                                     decoration: BoxDecoration(
//                                       color: AppColors.Theme,
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: CustomTextAlart(
//                                       "View",
//                                       style: AppTextStyles.HeadingStyle(
//                                         color: Colors.white,
//                                         fontsize: 16,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ),
//                               ],
//                             ),
//                           ),

//                         /// 🔹 PROJECT TITLE (always visible)
//                         Positioned(
//                           left: 0,
//                           right: 0,
//                           bottom: 0,
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.95),
//                               borderRadius: const BorderRadius.vertical(
//                                 bottom: Radius.circular(16),
//                               ),
//                             ),
//                             child: CustomTextAlart(
//                               name,
//                               textAlign: TextAlign.center,
//                               style: AppTextStyles.HeadingStyle(
//                                 color: Colors.black,
//                                 fontsize: s.width < 240 ? 18 : 22, // ✅ max 22px
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),

//                         /// 🔹 DESKTOP HOVER OVERLAY
//                         if (isDesktop)
//                           Positioned.fill(
//                             child: IgnorePointer(
//                               ignoring: hoveredIndex != index,
//                               child: AnimatedOpacity(
//                                 opacity: hoveredIndex == index ? 1 : 0,
//                                 duration: const Duration(milliseconds: 250),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(16),
//                                     color: AppColors.bg.withOpacity(0.9),
//                                   ),
//                                   padding: const EdgeInsets.all(14),
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       CustomTextAlart(
//                                         description,
//                                         maxLines: 4,
//                                         overflow: TextOverflow.ellipsis,
//                                         textAlign: TextAlign.center,
//                                         style: AppTextStyles.monteseratStyle(
//                                           color: Colors.white,
//                                           fontsize: 14,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 12),
//                                       if (hasUrl)
//                                         Container(
//                                           height: 34,
//                                           width: 80,
//                                           alignment: Alignment.center,
//                                           decoration: BoxDecoration(
//                                             color: AppColors.Theme,
//                                             borderRadius: BorderRadius.circular(
//                                               10,
//                                             ),
//                                           ),
//                                           child: CustomTextAlart(
//                                             "View",
//                                             style: AppTextStyles.HeadingStyle(
//                                               color: Colors.white,
//                                               fontsize: 16,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }













//  import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
//  import 'package:flutter/material.dart';

//  class ProjectScreen extends StatefulWidget {
//    final List<Map<String, dynamic>> projectsList;
//    final bool hasProjects;

//    const ProjectScreen({
//      super.key,
//      required this.projectsList,
//      required this.hasProjects,
//    });

//    @override
//    State<ProjectScreen> createState() => _ProjectScreenState();
//  }

//  class _ProjectScreenState extends State<ProjectScreen> {
//    late List<bool> _isHovering;

//    @override
//    void initState() {
//      super.initState();
//      _isHovering = List.generate(widget.projectsList.length, (_) => false);
//    }

//    bool isMobile(BuildContext context) {
//      return MediaQuery.of(context).size.width < 840;
//    }

//    @override
//    Widget build(BuildContext context) {
//      Size size = MediaQuery.of(context).size;

//      if (!widget.hasProjects || widget.projectsList.isEmpty) {
//        return Container(
//          height: size.height * 1.2,
//          color: const Color(0xff01478C),
//        );
//      }

//      return SingleChildScrollView(
//        child: Container(
//          padding: const EdgeInsets.all(20),
//          color: const Color(0xff01478C),
//          child: LayoutBuilder(
//            builder: (context, constraints) {
//              return Column(
//                children: [
//                  _title(size),
//                  const SizedBox(height: 30),
//                  Wrap(
//                    alignment: WrapAlignment.center,
//                    spacing: 20,
//                    runSpacing: 20,
//                    children: _buildProjectCards(size),
//                  ),
//                ],
//              );
//            },
//          ),
//        ),
//      );
//    }

//    // ---------------- TITLE ----------------
//    Widget _title(Size size) {
//      return Column(
//        children: [
//          Row(
//            mainAxisAlignment: MainAxisAlignment.center,
//            children: [
//              const Icon(Icons.computer, color: Colors.white, size: 30),
//              const SizedBox(width: 10),
//              CustomTextAlart(
//                "Projects",
//                style: TextStyle(
//                  fontSize: size.width < 540 ? 28 : 40,
//                  fontWeight: FontWeight.bold,
//                  color: Colors.white,
//                ),
//              ),
//              const SizedBox(width: 10),
//              CustomTextAlart(
//                "Made",
//                style: TextStyle(
//                  color: const Color(0xff1FF52D),
//                  fontSize: size.width < 540 ? 28 : 40,
//                  fontWeight: FontWeight.bold,
//                ),
//              ),
//            ],
//          ),
//          const SizedBox(height: 10),
//          CustomTextAlart(
//            "Mobile Development",
//            style: TextStyle(
//              fontSize: size.width < 540 ? 20 : 32,
//              fontWeight: FontWeight.bold,
//              color: Colors.white,
//            ),
//          ),
//        ],
//      );
//    }

//    // ---------------- PROJECT CARDS ----------------
//    List<Widget> _buildProjectCards(Size size) {
//      final bool mobile = isMobile(context);

//      return List.generate(widget.projectsList.length, (index) {
//        final project = widget.projectsList[index];

//        return MouseRegion(
//          onEnter: mobile
//              ? null
//              : (_) => setState(() => _isHovering[index] = true),
//          onExit: mobile
//              ? null
//              : (_) => setState(() => _isHovering[index] = false),
//          child: Container(
//            width: size.width < 540
//                ? size.width * 0.85
//                : size.width < 840
//                    ? 260
//                    : 300,
//            decoration: BoxDecoration(
//              color: const Color(0xff0066CC),
//              borderRadius: BorderRadius.circular(8),
//            ),
//            padding: const EdgeInsets.all(15),
//            child: Stack(
//              children: [
//                // ---------- BASE CONTENT ----------
//                Column(
//                  crossAxisAlignment: CrossAxisAlignment.start,
//                  children: [
//                    CustomTextAlart(
//                      project['name'] ?? 'Project',
//                      style: const TextStyle(
//                        color: Colors.white,
//                        fontSize: 18,
//                        fontWeight: FontWeight.bold,
//                      ),
//                    ),
//                    if (mobile) ...[
//                      const SizedBox(height: 8),
//                      CustomTextAlart(
//                        project['description'] ??
//                            'No description available',
//                             maxLines: 4,
//                                   overflow: TextOverflow.ellipsis,

//                        style: const TextStyle(
//                          color: Colors.white,
//                          fontSize: 14,
//                        ),
//                      ),




                    
//                    ],
//                  ],
//                ),

//                // ---------- HOVER OVERLAY (DESKTOP ONLY) ----------
//                if (!mobile)
//                  Positioned.fill(
//                    child: IgnorePointer(
//                      ignoring: !_isHovering[index],
//                      child: AnimatedOpacity(
//                        opacity: _isHovering[index] ? 1 : 0,
//                        duration: const Duration(milliseconds: 250),
//                        child: Container(
//                          decoration: BoxDecoration(
//                            color: Colors.white.withOpacity(0.85),
//                            borderRadius: BorderRadius.circular(8),
//                          ),
//                          padding: const EdgeInsets.all(12),
//                          child: Column(
//                            mainAxisAlignment: MainAxisAlignment.center,
//                            children: [
//                              CustomTextAlart(
//                                project['name'] ?? 'Project',
//                                textAlign: TextAlign.center,
//                                style: const TextStyle(
//                                  color: Colors.black,
//                                  fontSize: 18,
//                                  fontWeight: FontWeight.bold,
//                                ),
//                              ),
//                              const SizedBox(height: 8),
//                              CustomTextAlart(
//                                project['description'] ??
//                                    'No description available',
//                                textAlign: TextAlign.center,
//                                 maxLines: 4,
//                                   overflow: TextOverflow.ellipsis,

//                                style: const TextStyle(
//                                  color: Colors.black,
//                                  fontSize: 14,
//                                ),
//                              ),
//                            ],
//                          ),
//                        ),
//                      ),
//                    ),
//                  ),
//              ],
//            ),
//          ),
//        );
//      });
//    }
//  }

























// import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// import 'package:flutter/material.dart';

// class ProjectScreen extends StatefulWidget {
//   final List<Map<String, dynamic>> projectsList;
//   final bool hasProjects;

//   const ProjectScreen({
//     super.key,
//     required this.projectsList,
//     required this.hasProjects,
//   });

//   @override
//   State<ProjectScreen> createState() => _ProjectScreenState();
// }

// class _ProjectScreenState extends State<ProjectScreen> {
//   late List<bool> _isHovering;

//   @override
//   void initState() {
//     super.initState();
//     _isHovering = List.generate(widget.projectsList.length, (_) => false);
//   }

//   bool isMobile(BuildContext context) {
//     return MediaQuery.of(context).size.width < 840;
//   }

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;

//     if (!widget.hasProjects || widget.projectsList.isEmpty) {
//       return Container(
//         height: size.height * 1.2,
//         color: const Color(0xff01478C),
//       );
//     }

//     return SingleChildScrollView(
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         color: const Color(0xff01478C),
//         child: Column(
//           children: [
//             _title(size),
//             const SizedBox(height: 30),
//             Wrap(
//               alignment: WrapAlignment.center,
//               spacing: 20,
//               runSpacing: 20,
//               children: _buildProjectCards(size),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- TITLE ----------------
//   Widget _title(Size size) {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.computer, color: Colors.white, size: 30),
//             const SizedBox(width: 10),
//             CustomTextAlart(
//               "Projects",
//               style: TextStyle(
//                 fontSize: size.width < 540 ? 28 : 40,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//             const SizedBox(width: 10),
//             CustomTextAlart(
//               "Made",
//               style: TextStyle(
//                 color: const Color(0xff1FF52D),
//                 fontSize: size.width < 540 ? 28 : 40,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         CustomTextAlart(
//           "Mobile Development",
//           style: TextStyle(
//             fontSize: size.width < 540 ? 20 : 32,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ],
//     );
//   }

//   // ---------------- PROJECT CARDS ----------------
//   List<Widget> _buildProjectCards(Size size) {
//     final bool mobile = isMobile(context);

//     return List.generate(widget.projectsList.length, (index) {
//       final project = widget.projectsList[index];

//       return MouseRegion(
//         onEnter: mobile
//             ? null
//             : (_) => setState(() => _isHovering[index] = true),
//         onExit: mobile
//             ? null
//             : (_) => setState(() => _isHovering[index] = false),
//         child: Container(
//           width: size.width < 540
//               ? size.width * 0.85
//               : size.width < 840
//                   ? 260
//                   : 300,

//           // ✅ DESKTOP / WEB HEIGHT
//           height: mobile ? null : 260,

//           decoration: BoxDecoration(
//             color: const Color(0xff0066CC),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           padding: const EdgeInsets.all(15),
//           child: Stack(
//             children: [
              
// // ---------- BASE CONTENT ----------
// Column(
//   crossAxisAlignment: CrossAxisAlignment.start,
//   children: [
//     if (mobile) ...[
//       CustomTextAlart(
//         project['description'] ?? 'No description available',
//         maxLines: 6,
//         overflow: TextOverflow.ellipsis,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 14,
//         ),
//       ),
//     ],

//     const Spacer(),
//     CustomTextAlart(
//   project['name'] ?? 'Project',
//   textAlign: TextAlign.center,
//   // softWrap: true,
//   maxLines: null, // 👈 unlimited lines
//   overflow: TextOverflow.visible,
//   style: const TextStyle(
//     color: Colors.white,
//     fontSize: 18,
//     fontWeight: FontWeight.bold,
//   ),
// ),
 
//   ],
// ),





// Stack(
//   children: [
//     // ---------- HOVER OVERLAY (TOP AREA ONLY) ----------
//     if (!mobile)
//       Positioned(
//         top: 0,
//         left: 0,
//         right: 0,
//         bottom: 50, // 👈 name wali jagah chor di
//         child: IgnorePointer(
//           ignoring: !_isHovering[index],
//           child: AnimatedOpacity(
//             opacity: _isHovering[index] ? 1 : 0,
//             duration: const Duration(milliseconds: 250),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.85),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               padding: const EdgeInsets.all(12),
//               child: Center(
//                 child: CustomTextAlart(
//                   project['description'] ?? 'No description available',
//                   maxLines: 4,
//                   overflow: TextOverflow.ellipsis,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.black,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),

//     // ---------- NAME (ALWAYS VISIBLE – NO HOVER) ----------
  
//   ],
// ),







//             ],
//           ),
//         ),
//       );
//     });
//   }
// }










// import 'package:cv_builder/views/portfolio_builder_feature/widget/custom_text_alart.dart';
// import 'package:flutter/material.dart';

// class ProjectScreen extends StatefulWidget {
//   final List<Map<String, dynamic>> projectsList;
//   final bool hasProjects;

//   const ProjectScreen({
//     super.key,
//     required this.projectsList,
//     required this.hasProjects,
//   });

//   @override
//   State<ProjectScreen> createState() => _ProjectScreenState();
// }

// class _ProjectScreenState extends State<ProjectScreen> {
//   late List<bool> _isHovering;

//   @override
//   void initState() {
//     super.initState();
//     _isHovering = List.generate(widget.projectsList.length, (_) => false);
//   }

//   bool isMobile(BuildContext context) {
//     return MediaQuery.of(context).size.width < 840;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     if (!widget.hasProjects || widget.projectsList.isEmpty) {
//       return Container(
//         height: size.height * 1.2,
//         color: const Color(0xff01478C),
//       );
//     }

//     return SingleChildScrollView(
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         color: const Color(0xff01478C),
//         child: Column(
//           children: [
//             _title(size),
//             const SizedBox(height: 30),
//             Wrap(
//               alignment: WrapAlignment.center,
//               spacing: 20,
//               runSpacing: 20,
//               children: _buildProjectCards(size),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ---------------- TITLE ----------------
//   Widget _title(Size size) {
//     return Column(
//       children: [
//         // if(size.width>202)
//         Wrap(
//           // mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//              Icon(Icons.computer, color: Colors.white, size:size.width<222?20: 30),
//             const SizedBox(width: 10),
//             CustomTextAlart(
//               "Projects",
//               style: TextStyle(
//                 fontSize: size.width < 540 ?size.width<278?18: 28 : 40,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//             const SizedBox(width: 10),
//             CustomTextAlart(
//               "Made",
//               style: TextStyle(
//                 color: const Color(0xff1FF52D),
//                 fontSize: size.width < 540 ?size.width<278?18: 28 : 40,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//     //   if(size.width<202)
//     // Wrap(

//     //       // mainAxisAlignment: MainAxisAlignment.center,
//     //       children: [
//     //          Icon(Icons.computer, color: Colors.white, size:size.width<222?20: 30),
//     //         const SizedBox(width: 10),
//     //         CustomTextAlart(
//     //           "Projects",
//     //           style: TextStyle(
//     //             fontSize: size.width < 540 ?size.width<278?18: 28 : 40,
//     //             fontWeight: FontWeight.bold,
//     //             color: Colors.white,
//     //           ),
//     //         ),
//     //         const SizedBox(width: 10),
//     //         CustomTextAlart(
//     //           "Made",
//     //           style: TextStyle(
//     //             color: const Color(0xff1FF52D),
//     //             fontSize: size.width < 540 ?size.width<278?18: 28 : 40,
//     //             fontWeight: FontWeight.bold,
//     //           ),
//     //         ),
//     //       ],
//     //     ),
     
//         const SizedBox(height: 10),
//         CustomTextAlart(
//           "Mobile Development",
//           style: TextStyle(
//             fontSize: size.width < 540 ? 20 : 32,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ],
//     );
//   }

//   // ---------------- PROJECT CARDS ----------------
//   List<Widget> _buildProjectCards(Size size) {
//     final bool mobile = isMobile(context);

//     return List.generate(widget.projectsList.length, (index) {
//       final project = widget.projectsList[index];

//       return MouseRegion(
//         onEnter: mobile
//             ? null
//             : (_) => setState(() => _isHovering[index] = true),
//         onExit: mobile
//             ? null
//             : (_) => setState(() => _isHovering[index] = false),
//         child: Container(
//           width: size.width < 540
//               ? size.width * 0.85
//               : size.width < 840
//                   ? 260
//                   : 300,

//           // ✅ Mobile = auto height | Desktop = fixed height
//           height: mobile ? null : 260,

//           decoration: BoxDecoration(
//             color: const Color(0xff0066CC),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           padding: const EdgeInsets.all(15),

//           // ================= MOBILE =================
//           child: mobile
//               ? Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // description always visible on mobile
//                     CustomTextAlart(
//                       project['description'] ??
//                           'No description available',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 14,
//                       ),
//                     ),
//                     const SizedBox(height: 12),

//                     // name (no overflow, unlimited lines)
//                     CustomTextAlart(
//                       project['name'] ?? 'Project',
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 )

//               // ================= DESKTOP / WEB =================
//               : Stack(
//                   children: [
//                     // ---------- BASE (NAME AT BOTTOM) ----------
//                     Column(
//                       children: [
//                         const Spacer(),
//                         CustomTextAlart(
//                           project['name'] ?? 'Project',
//                           textAlign: TextAlign.center,
//                           maxLines: null,
//                           overflow: TextOverflow.visible,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),

//                     // ---------- HOVER OVERLAY (TOP ONLY) ----------
//                     Positioned(
//                       top: 0,
//                       left: 0,
//                       right: 0,
//                       bottom: 50, // name area free
//                       child: IgnorePointer(
//                         ignoring: !_isHovering[index],
//                         child: AnimatedOpacity(
//                           opacity: _isHovering[index] ? 1 : 0,
//                           duration: const Duration(milliseconds: 250),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.9),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             padding: const EdgeInsets.all(12),
//                             child: Center(
//                               child: CustomTextAlart(
//                                 project['description'] ??
//                                     'No description available',
//                                 maxLines: 4,
//                                 overflow: TextOverflow.ellipsis,
//                                 textAlign: TextAlign.center,
//                                 style: const TextStyle(
//                                   color: Colors.black,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       );
//     });
//   }
// }








import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/custom_text_alart.dart';

class ProjectScreen extends StatelessWidget {
  final List<Map<String, dynamic>> projectsList;
  final bool hasProjects;

  const ProjectScreen({
    super.key,
    required this.projectsList,
    required this.hasProjects,
  });

  bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 840;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (!hasProjects || projectsList.isEmpty) {
      return Container(
        height: size.height * 0.8,
        color: const Color(0xff01478C),
      );
    }

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20),
        color: const Color(0xff01478C),
        child: Column(
          children: [
            _title(size),
            const SizedBox(height: 30),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              runSpacing: 20,
              children: _buildProjectCards(context),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- TITLE ----------------
  Widget _title(Size size) {
    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            Icon(
              Icons.computer,
              color: Colors.white,
              size: size.width < 222 ? 20 : 30,
            ),
            const SizedBox(width: 10),
            CustomTextAlart(
              "Projects",
              style: TextStyle(
                fontSize: size.width < 540
                    ? size.width < 278
                        ? 18
                        : 28
                    : 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            CustomTextAlart(
              "Made",
              style: TextStyle(
                color: const Color(0xff1FF52D),
                fontSize: size.width < 540
                    ? size.width < 278
                        ? 18
                        : 28
                    : 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          children: [
            CustomTextAlart(
              "Mobile Development",
              style: TextStyle(
                fontSize: size.width < 540 ? 20 : 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------- PROJECT CARDS ----------------
  List<Widget> _buildProjectCards(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return List.generate(projectsList.length, (index) {
      final project = projectsList[index];

      return Container(
        width: size.width < 540
            ? size.width * 0.85
            : size.width < 840
                ? 260
                : 300,

        // ✅ AUTO HEIGHT
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xff0066CC),
          borderRadius: BorderRadius.circular(8),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -------- DESCRIPTION --------
            CustomTextAlart(
              project['description'] ?? 'No description available',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 12),

            // -------- PROJECT NAME --------
            CustomTextAlart(
              project['name'] ?? 'Project',
              maxLines: null,
              overflow: TextOverflow.visible,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    });
  }
}
