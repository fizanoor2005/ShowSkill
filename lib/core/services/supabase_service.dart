import 'dart:math';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:showskill/core/config/app_config.dart';
import 'package:url_launcher/url_launcher.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  SupabaseClient get client => Supabase.instance.client;
  Stream<AuthState> get authStateChanges => client.auth.onAuthStateChange;
  Session? get currentSession => client.auth.currentSession;
  bool get hasActiveSession => currentSession != null;
  bool get hasVerifiedSession {
    final user = currentUser;
    return currentSession != null && user?.emailConfirmedAt != null;
  }

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      anonKey: AppConfig.supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
      ),
    );
    await _consumePlatformAuthLaunchUri();
  }

  /// Supabase only reads the initial URI on web; on mobile, cold-start links
  /// are not always replayed on [uriLinkStream] before the first frame.
  static Future<void> _consumePlatformAuthLaunchUri() async {
    if (kIsWeb) {
      return;
    }
    try {
      final uri = await AppLinks().getInitialLink();
      if (uri == null) {
        return;
      }
      if (!_isLikelySupabaseAuthCallback(uri)) {
        return;
      }
      await Supabase.instance.client.auth.getSessionFromUrl(uri);
    } catch (e) {
      debugPrint('Initial auth deep link: $e');
    }
  }

  static bool _isLikelySupabaseAuthCallback(Uri uri) {
    final query = uri.queryParameters;
    if (query.containsKey('code')) {
      return true;
    }
    if (query.containsKey('error') || query.containsKey('error_description')) {
      return true;
    }
    final fragment = uri.fragment;
    return fragment.contains('access_token') ||
        fragment.contains('error_description');
  }

  // Sign up with email and password
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String fullName,
    String? redirectTo,
  }) async {
    final effectiveRedirectTo = redirectTo ?? _emailRedirectTo();
    final shouldUseRedirect =
        AppConfig.enableEmailVerification && effectiveRedirectTo != null;

    try {
      final response = await _performSignUp(
        email: email,
        password: password,
        fullName: fullName,
        redirectTo: shouldUseRedirect ? effectiveRedirectTo : null,
      );

      debugPrint(
        'Supabase signUp response: '
        'email=${response.user?.email}, '
        'emailConfirmedAt=${response.user?.emailConfirmedAt}, '
        'hasSession=${response.session != null}',
      );
      return response;
    } catch (e) {
      if (effectiveRedirectTo != null && _isConfirmationEmailFailure(e)) {
        try {
          final fallbackResponse = await _performSignUp(
            email: email,
            password: password,
            fullName: fullName,
          );
          debugPrint(
            'Supabase signUp succeeded on fallback without emailRedirectTo.',
          );
          return fallbackResponse;
        } catch (_) {
          // Keep original exception context by rethrowing the first failure.
        }
      }

      debugPrint('Supabase signUp error: $e');
      rethrow;
    }
  }

  Future<AuthResponse> _performSignUp({
    required String email,
    required String password,
    required String fullName,
    String? redirectTo,
  }) {
    if (redirectTo == null) {
      return client.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );
    }

    return client.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: redirectTo,
      data: {'full_name': fullName},
    );
  }

  bool _isConfirmationEmailFailure(Object error) {
    final message = error.toString().toLowerCase();
    return message.contains('error sending confirmation email');
  }

  // Sign in with email and password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await client.auth.signOut();
  }

  Future<void> deleteCurrentUserAccount() async {
    final user = currentUser;
    if (user == null) {
      throw StateError('Please sign in before deleting your account.');
    }

    await client.rpc('delete_current_user_account');
    await client.auth.signOut();
  }

  // Get current user
  User? get currentUser => client.auth.currentUser;

  // Check if user is logged in
  bool get isLoggedIn => hasVerifiedSession;

  // Resend verification email
  Future<void> resendVerificationEmail(String email) async {
    try {
      await client.auth.resend(
        type: OtpType.signup,
        email: email,
        emailRedirectTo: _emailRedirectTo(),
      );
    } catch (e) {
      rethrow;
    }
  }

  // Reset password via email link
  Future<void> resetPasswordForEmail(String email, {String? redirectTo}) async {
    try {
      final effectiveRedirectTo = redirectTo ?? _emailRedirectTo();
      await client.auth.resetPasswordForEmail(
        email,
        redirectTo: effectiveRedirectTo,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updatePassword(String password) async {
    try {
      await client.auth.updateUser(UserAttributes(password: password));
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> savePublicPortfolio({
    String? existingSlug,
    required String templateKey,
    required List<Map<String, dynamic>> portfolioData,
    String? title,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw StateError('Please sign in to generate a public portfolio URL.');
    }

    final slug = (existingSlug?.trim().isNotEmpty ?? false)
        ? existingSlug!.trim()
        : _generatePortfolioSlug();

    final payload = <String, dynamic>{
      'slug': slug,
      'owner_id': user.id,
      'title': title,
      'template_key': templateKey,
      'portfolio_data': portfolioData,
      'is_public': true,
    };

    if (existingSlug?.trim().isNotEmpty ?? false) {
      final response = await client
          .from('public_portfolios')
          .update(payload)
          .eq('slug', slug)
          .eq('owner_id', user.id)
          .select()
          .single();
      return Map<String, dynamic>.from(response);
    }

    final response = await client
        .from('public_portfolios')
        .insert(payload)
        .select()
        .single();
    return Map<String, dynamic>.from(response);
  }

  Future<Map<String, dynamic>?> fetchPublicPortfolio(String slug) async {
    final response = await client
        .from('public_portfolios')
        .select('slug, title, template_key, portfolio_data, is_public')
        .eq('slug', slug)
        .eq('is_public', true)
        .maybeSingle();

    if (response == null) {
      return null;
    }

    return Map<String, dynamic>.from(response);
  }

  String buildPublicPortfolioUrl(String slug) {
    final baseUrl = resolvePublicAppBaseUrl();
    if (baseUrl == null || baseUrl.isEmpty) {
      throw StateError(
        'Unable to build a working portfolio URL. Open the web app on a reachable LAN/public address or set PUBLIC_APP_BASE_URL in .env. Example: http://192.168.0.107:52017 or https://your-domain.com.',
      );
    }

    final normalizedBaseUrl = _normalizePublicBaseUrl(baseUrl);
    final route = '${AppRoutes.publicPortfolio}/$slug';
    return '$normalizedBaseUrl$route';
  }

  String? resolvePublicAppBaseUrl() {
    final configuredBaseUrl = AppConfig.publicAppBaseUrl.trim();
    final configuredPublicBaseUrl = _resolveConfiguredBaseUrl(configuredBaseUrl);
    if (configuredPublicBaseUrl != null) {
      return configuredPublicBaseUrl;
    }

    final webRedirectUrl = AppConfig.webAuthRedirectUrl.trim();
    final redirectDerivedBaseUrl = _resolveConfiguredBaseUrl(
      webRedirectUrl,
      stripLastPathSegment: true,
    );
    if (redirectDerivedBaseUrl != null) {
      return redirectDerivedBaseUrl;
    }

    final currentWebBaseUrl = _resolveCurrentWebBaseUrl(allowLoopback: true);
    if (currentWebBaseUrl != null) {
      return currentWebBaseUrl;
    }

    return null;
  }

  String? _resolveCurrentWebBaseUrl({required bool allowLoopback}) {
    if (!kIsWeb || (Uri.base.scheme != 'http' && Uri.base.scheme != 'https')) {
      return null;
    }

    if (!allowLoopback && _isLoopbackUri(Uri.base)) {
      return null;
    }

    return _normalizePublicBaseUrl(Uri.base.origin);
  }

  String? _resolveConfiguredBaseUrl(
    String rawValue, {
    bool stripLastPathSegment = false,
  }) {
    if (rawValue.trim().isEmpty) {
      return null;
    }

    final parsed = Uri.tryParse(rawValue.trim());
    if (parsed == null ||
        (parsed.scheme != 'http' && parsed.scheme != 'https') ||
        _isLoopbackUri(parsed)) {
      return null;
    }

    final pathSegments = parsed.pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList();

    if (stripLastPathSegment && pathSegments.isNotEmpty) {
      pathSegments.removeLast();
    } else if (pathSegments.isNotEmpty &&
        pathSegments.last.toLowerCase() == 'auth-callback') {
      pathSegments.removeLast();
    }

    final normalizedPath = pathSegments.isEmpty
        ? ''
        : '/${pathSegments.join('/')}';

    return _normalizePublicBaseUrl('${parsed.origin}$normalizedPath');
  }

  bool _isLoopbackUri(Uri? uri) {
    if (uri == null) {
      return false;
    }

    final host = uri.host.trim().toLowerCase();
    return host == 'localhost' ||
        host == '127.0.0.1' ||
        host == '0.0.0.0' ||
        host == '::1';
  }

  String _normalizePublicBaseUrl(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return trimmed;
    }

    final parsed = Uri.tryParse(trimmed);
    if (parsed == null) {
      return trimmed.endsWith('/')
          ? trimmed.substring(0, trimmed.length - 1)
          : trimmed;
    }

    final normalizedPath = parsed.path == '/'
        ? ''
        : parsed.path.endsWith('/')
        ? parsed.path.substring(0, parsed.path.length - 1)
        : parsed.path;
    return '${parsed.origin}$normalizedPath';
  }

  // Sign in with Google
  Future<bool> signInWithGoogle() async {
    try {
      final redirectTo = _googleRedirectTo();
      final launched = await client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: redirectTo,
        scopes: 'email profile',
        queryParams: const {'prompt': 'select_account'},
        authScreenLaunchMode: kIsWeb
            ? LaunchMode.platformDefault
            : LaunchMode.externalApplication,
      );
      return launched;
    } catch (e) {
      debugPrint('Google Sign-In error: $e');
      rethrow;
    }
  }

  String? _googleRedirectTo() {
    final emailRedirectTo = _emailRedirectTo();
    if (emailRedirectTo != null) {
      return emailRedirectTo;
    }

    if (!kIsWeb) {
      return AppConfig.authRedirectUri;
    }

    return null;
  }

  String? _emailRedirectTo() {
    if (!kIsWeb) {
      return AppConfig.authRedirectUri;
    }

    final configuredWebRedirect = AppConfig.webAuthRedirectUrl.trim();
    if (configuredWebRedirect.isNotEmpty) {
      return configuredWebRedirect;
    }

    final current = Uri.base;
    if (current.scheme == 'http' || current.scheme == 'https') {
      return '${current.origin}/auth-callback';
    }

    return null;
  }

  String _generatePortfolioSlug() {
    const alphabet = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random.secure();
    final buffer = StringBuffer();
    for (var i = 0; i < 12; i++) {
      buffer.write(alphabet[random.nextInt(alphabet.length)]);
    }
    return buffer.toString();
  }
}
