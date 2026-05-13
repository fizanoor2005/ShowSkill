import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DeepLinkHandler {
  static void initialize(BuildContext context) {
    // Listen to auth state changes from deep links
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      final event = data.event;
      final session = data.session;
      
      debugPrint('Auth event: $event');
      
      if (event == AuthChangeEvent.signedIn && session != null) {
        // User successfully verified email and signed in
        debugPrint('User signed in, navigating to home');
        context.go('/');
      } else if (event == AuthChangeEvent.tokenRefreshed) {
        debugPrint('Token refreshed');
      }
    });
  }
  
  static Future<void> handleInitialLink(BuildContext context) async {
    try {
      final session = Supabase.instance.client.auth.currentSession;
      if (session != null) {
        // User is already logged in
        context.go('/');
      }
    } catch (e) {
      debugPrint('Error handling initial link: $e');
    }
  }
}
