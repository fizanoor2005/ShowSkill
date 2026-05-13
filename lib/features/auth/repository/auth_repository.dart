import 'package:shared_preferences/shared_preferences.dart';
import 'package:showskill/core/config/app_config.dart';
import 'package:showskill/core/constants/app_preference_keys.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/auth/model/auth_action_result.dart';

class AuthRepository {
  AuthRepository(this._supabaseService);

  final SupabaseService _supabaseService;

  Future<AuthActionResult> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabaseService.signIn(
        email: email,
        password: password,
      );
      final user = response.user;

      if (user == null) {
        return AuthActionResult.failure(messageKey: 'auth_generic_error');
      }

      if (user.emailConfirmedAt == null) {
        await clearSession();
        return AuthActionResult.failure(
          messageKey: 'please_verify_email_before_login',
          navigationTarget: AuthNavigationTarget.emailVerification,
          email: email,
        );
      }

      return AuthActionResult.success(
        messageKey: 'login_successful',
        navigationTarget: AuthNavigationTarget.home,
      );
    } catch (error) {
      return _mapErrorToResult(error, email: email);
    }
  }

  Future<AuthActionResult> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final response = await _supabaseService.signUp(
        email: email,
        password: password,
        fullName: fullName,
      );

      if (response.user == null) {
        return AuthActionResult.failure(messageKey: 'signup_failed');
      }

      await _persistOnboardingState();

      final shouldRequireEmailVerification =
          AppConfig.enableEmailVerification &&
          response.user!.emailConfirmedAt == null;

      if (!shouldRequireEmailVerification) {
        return AuthActionResult.success(
          messageKey: 'account_created',
          navigationTarget: AuthNavigationTarget.home,
        );
      }

      await clearSession();
      return AuthActionResult.success(
        messageKey: 'verification_email_sent_to',
        messageArgs: <String>[email],
        navigationTarget: AuthNavigationTarget.emailVerification,
        email: email,
      );
    } catch (error) {
      return _mapErrorToResult(error, email: email);
    }
  }

  Future<AuthActionResult> signInWithGoogle() async {
    try {
      final launched = await _supabaseService.signInWithGoogle();

      if (!launched) {
        return AuthActionResult.failure(messageKey: 'auth_generic_error');
      }

      if (_supabaseService.currentUser != null) {
        await _persistOnboardingState();
        return AuthActionResult.success(
          messageKey: 'google_sign_in_success',
          navigationTarget: AuthNavigationTarget.home,
        );
      }

      return AuthActionResult.success(messageKey: 'redirecting_to_google');
    } catch (error) {
      return _mapErrorToResult(error);
    }
  }

  Future<AuthActionResult> resendVerificationEmail(String email) async {
    try {
      await _supabaseService.resendVerificationEmail(email);
      return AuthActionResult.success(
        messageKey: 'verification_email_sent_successfully',
      );
    } catch (error) {
      return _mapErrorToResult(error, email: email);
    }
  }

  Future<AuthActionResult> resetPassword(String email) async {
    try {
      await _supabaseService.resetPasswordForEmail(email);
      return AuthActionResult.success(messageKey: 'password_reset_link_sent');
    } catch (error) {
      return _mapErrorToResult(error, email: email);
    }
  }

  Future<AuthActionResult> updatePassword(String password) async {
    try {
      await _supabaseService.updatePassword(password);
      await clearSession();
      return AuthActionResult.success(
        messageKey: 'password_changed_success',
        navigationTarget: AuthNavigationTarget.login,
      );
    } catch (error) {
      return _mapErrorToResult(error);
    }
  }

  Future<void> clearSession() async {
    if (!_supabaseService.hasActiveSession) {
      return;
    }

    await _supabaseService.signOut();
  }

  Future<void> _persistOnboardingState() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(AppPreferenceKeys.firstTime, false);
  }

  AuthActionResult _mapErrorToResult(Object error, {String? email}) {
    final rawMessage = error.toString().trim();
    final normalizedMessage = rawMessage.toLowerCase();
    final emailVerificationTarget = email != null
        ? AuthNavigationTarget.emailVerification
        : AuthNavigationTarget.none;

    if (normalizedMessage.contains('invalid login credentials')) {
      return AuthActionResult.failure(
        messageKey: 'invalid_login_credentials',
        fallbackMessage: rawMessage,
      );
    }

    if (normalizedMessage.contains('email not confirmed') ||
        normalizedMessage.contains('email not verified')) {
      return AuthActionResult.failure(
        messageKey: 'please_verify_email_before_login',
        fallbackMessage: rawMessage,
        navigationTarget: emailVerificationTarget,
        email: email,
      );
    }

    if (normalizedMessage.contains('user already registered')) {
      return AuthActionResult.failure(
        messageKey: 'user_already_registered',
        fallbackMessage: rawMessage,
        navigationTarget: emailVerificationTarget,
        email: email,
      );
    }

    if (normalizedMessage.contains('error sending confirmation email')) {
      return AuthActionResult.failure(
        messageKey: 'confirmation_email_service_error',
        fallbackMessage:
            'Verification email could not be sent right now. Check Supabase Auth email provider/SMTP settings and try again.',
      );
    }

    if (normalizedMessage.contains('429') ||
        normalizedMessage.contains('rate limit')) {
      return AuthActionResult.failure(
        messageKey: 'too_many_requests_wait',
        fallbackMessage: rawMessage,
      );
    }

    if (normalizedMessage.contains('password should be at least')) {
      return AuthActionResult.failure(
        messageKey: 'password_min_length',
        fallbackMessage: rawMessage,
      );
    }

    if (normalizedMessage.contains('redirect in progress') ||
        normalizedMessage.contains('oauth')) {
      return AuthActionResult.success(messageKey: 'redirecting_to_google');
    }

    return AuthActionResult.failure(
      messageKey: 'auth_generic_error',
      fallbackMessage: rawMessage,
    );
  }
}
