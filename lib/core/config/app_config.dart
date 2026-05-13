import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get supabaseUrl => _readRequired('SUPABASE_URL');
  static String get supabaseAnonKey => _readRequired('SUPABASE_ANON_KEY');

  static bool get enableEmailVerification {
    final value = dotenv.env['ENABLE_EMAIL_VERIFICATION']?.trim().toLowerCase();
    if (kDebugMode && value == 'false') {
      return false;
    }
    if (value == null || value.isEmpty) {
      return true;
    }
    return value == 'true';
  }

  static int get sessionTimeoutMinutes =>
      _readInt('SESSION_TIMEOUT_MINUTES', defaultValue: 60);

  static String get authRedirectScheme =>
      _readOptional('AUTH_REDIRECT_SCHEME', defaultValue: 'showskill');

  static String get authRedirectHost =>
      _readOptional('AUTH_REDIRECT_HOST', defaultValue: 'auth-callback');

  static String get authRedirectUri =>
      '$authRedirectScheme://$authRedirectHost';

  static String get webAuthRedirectUrl =>
      _readOptional('WEB_AUTH_REDIRECT_URL', defaultValue: '');

  static String get publicAppBaseUrl =>
      _readOptional('PUBLIC_APP_BASE_URL', defaultValue: '');

  static String _readRequired(String key) {
    final value = dotenv.env[key]?.trim();
    if (value == null || value.isEmpty) {
      throw StateError('Missing required environment variable: $key');
    }
    return value;
  }

  static String _readOptional(String key, {required String defaultValue}) {
    final value = dotenv.env[key]?.trim();
    if (value == null || value.isEmpty) {
      return defaultValue;
    }
    return value;
  }

  static bool _readBool(String key, {required bool defaultValue}) {
    final value = dotenv.env[key]?.trim().toLowerCase();
    if (value == null || value.isEmpty) {
      return defaultValue;
    }
    return value == 'true';
  }

  static int _readInt(String key, {required int defaultValue}) {
    final value = dotenv.env[key]?.trim();
    return int.tryParse(value ?? '') ?? defaultValue;
  }
}
