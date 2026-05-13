// ⚠️ IMPORTANT: Configure your Supabase credentials here
// 
// TO GET YOUR SUPABASE URL:
// 1. Go to https://app.supabase.com
// 2. Select your project
// 3. Go to Settings > API
// 4. Copy your "Project URL"
// 5. Paste it below

import 'package:showskill/core/config/app_config.dart';

class SupabaseConfig {
  // 🔧 Your Supabase project URL
  static String get supabaseUrl => AppConfig.supabaseUrl;
  
  // ✅ Your Supabase publishable/anon key
  static String get supabaseAnonKey => AppConfig.supabaseAnonKey;
  
  // � Google OAuth Client ID (for mobile/desktop)
  // Get this from Google Cloud Console > APIs & Services > Credentials
  static String get googleClientId => '';
  
  // �📝 Additional configuration
  static bool get enableEmailVerification => AppConfig.enableEmailVerification;
  static int get sessionTimeoutMinutes => AppConfig.sessionTimeoutMinutes;

  // IMPORTANT: Set a redirect URL for verification links.
  // For web deployment set a valid HTTPS URL, e.g. 'https://app.yourdomain.com/email-verification'
  // For mobile apps use a custom scheme deep link (and add it to Supabase Redirect URLs), e.g. 'showskill://auth-callback'
  // Update this value to the URL you will use for handling verification redirects.
  static String get emailRedirectTo => AppConfig.authRedirectUri;
}
