// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class GoogleLoginButton extends StatefulWidget {
//   // const GoogleLoginButton({Key? key}) : super(key: key);
//   // final String _userId;

//   @override
//   State<GoogleLoginButton> createState() => _GoogleLoginButtonState();
// }

// class _GoogleLoginButtonState extends State<GoogleLoginButton> {
//   Future<void> signInWithGoogle(BuildContext context) async {
//     final supabase = Supabase.instance.client;

//     try {
//       await supabase.auth.signInWithOAuth(Provider.google);

//       Navigator.pushReplacementNamed(context, '/home'); // ⭐ CHANGE #2
//     } catch (e) {
//       print('Error during Google sign-in: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () async {
//         // await signInWithGoogle.();
//         await signInWithGoogle(context); // ⭐ IMPORTANT
//       },
//       splashColor: Colors.transparent,
//       highlightColor: Colors.transparent,
//       child: Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: 20, // aap apni zarurat ke mutabiq change kar sakte hain
//           vertical: 12,
//         ),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: Colors.white,
//         ),
//         child: Text(
//           "Sign in with google",
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w500,
//             color: Color(0xff111827),
//           ),
//         ),
//       ),
//     );
//   }
// }
