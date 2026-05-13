// // // import 'package:animated_text_kit/animated_text_kit.dart';
// // // import 'package:flutter/material.dart';
// // // import 'custom_text_alart.dart';

// // // class CustomAnimatedTextAlert extends StatelessWidget {
// // //   final String text;
// // //   final TextStyle style;

// // //   const CustomAnimatedTextAlert({
// // //     super.key,
// // //     required this.text,
// // //     required this.style,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return AnimatedTextKit(
// // //       // 🔴 🔴 🔴 YAHAN ALERT CALL HO RAHA HAI
// // //       onTap: () {
// // //         CustomTextAlart.showEditDialog(
// // //           context,
// // //           initialText: text,
// // //           onChanged: (value) {
// // //             // yahan future me state update kar sakti ho
// // //           },
// // //         );
// // //       },

// // //       animatedTexts: [TyperAnimatedText(text, textStyle: style)],

// // //       totalRepeatCount: 100,
// // //       pause: const Duration(milliseconds: 1000),
// // //       displayFullTextOnTap: true,
// // //       stopPauseOnTap: true,
// // //     );
// // //   }
// // // }

// // import 'package:flutter/material.dart';
// // import 'package:animated_text_kit/animated_text_kit.dart';
// // import 'custom_text_alart.dart'; // aapka existing CustomTextAlart import

// // class CustomAnimatedText extends StatelessWidget {
// //   final String text;
// //   final double screenWidth;
// //   final VoidCallback? onTap;

// //   const CustomAnimatedText({
// //     super.key,
// //     required this.text,
// //     required this.screenWidth,
// //     this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onTap: onTap, // ye tap ko handle karega
// //       child: AnimatedTextKit(
// //         animatedTexts: [
// //           TyperAnimatedText(
// //             text,
// //             textStyle: TextStyle(
// //               color: Colors.blue,
// //               fontSize: screenWidth < 830
// //                   ? screenWidth < 245
// //                         ? screenWidth < 170
// //                               ? 10
// //                               : 15
// //                         : 20
// //                   : 25,
// //               fontWeight: FontWeight.w700,
// //             ),
// //           ),
// //         ],
// //         totalRepeatCount: 100,
// //         pause: const Duration(milliseconds: 1000),
// //         displayFullTextOnTap: true,
// //         stopPauseOnTap: true,
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:animated_text_kit/animated_text_kit.dart';
// import 'custom_text_alart.dart';

// class CustomAnimatedText extends StatelessWidget {
//   final String text;
//   final double screenWidth;
//   final VoidCallback? onTap;

//   const CustomAnimatedText({
//     super.key,
//     required this.text,
//     required this.screenWidth,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap, // GestureDetector outside
//       child: AbsorbPointer(
//         // Ye ensure karega ke AnimatedTextKit ke andar tap propagate na ho
//         child: AnimatedTextKit(
//           animatedTexts: [
//             TyperAnimatedText(
//               text,
//               textStyle: TextStyle(
//                 color: Colors.blue,
//                 fontSize: screenWidth < 830
//                     ? screenWidth < 245
//                           ? screenWidth < 170
//                                 ? 10
//                                 : 15
//                           : 20
//                     : 25,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ],
//           totalRepeatCount: 100,
//           pause: const Duration(milliseconds: 1000),
//           displayFullTextOnTap: true,
//           stopPauseOnTap: true,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

// class CustomAnimatedText extends StatelessWidget {
//   final String text;
//   final double screenWidth;
//   final VoidCallback? onTap;

//   const CustomAnimatedText({
//     super.key,
//     required this.text,
//     required this.screenWidth,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap, // tap outside
//       child: AbsorbPointer(
//         child: AnimatedTextKit(
//           animatedTexts: [
//             TyperAnimatedText(
//               text,
//               textStyle: TextStyle(
//                 color: Colors.blue,
//                 fontSize: screenWidth < 830
//                     ? screenWidth < 245
//                           ? screenWidth < 170
//                                 ? 10
//                                 : 15
//                           : 20
//                     : 25,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ],
//           totalRepeatCount: 100,
//           pause: const Duration(milliseconds: 1000),
//           displayFullTextOnTap: true,
//           stopPauseOnTap: true,
//         ),
//       ),
//     );
//   }
// }

class CustomAnimatedText extends StatelessWidget {
  final String text;
  final double screenWidth;
  final VoidCallback? onTap;

  const CustomAnimatedText({
    super.key,
    required this.text,
    required this.screenWidth,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: AnimatedTextKit(
          key: ValueKey(text), // 🔥 MAIN FIX
          animatedTexts: [
            TyperAnimatedText(
              text,
              textStyle: TextStyle(
                color: Colors.blue,
                fontSize: screenWidth < 830
                    ? screenWidth < 245
                          ? screenWidth < 170
                                ? 10
                                : 15
                          : 20
                    : 25,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          totalRepeatCount: 100,
          pause: const Duration(milliseconds: 1000),
          displayFullTextOnTap: true,
          stopPauseOnTap: true,
        ),
      ),
    );
  }
}
