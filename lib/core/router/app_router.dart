import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/config/app_config.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/home/widget/start_resume.dart';
import 'package:showskill/features/resume_builder_feature/resume_upload_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:showskill/features/home/portfolio_button.dart';
import 'package:showskill/features/home/widget/upload_resume.dart';
import 'package:showskill/feature_previews/landing_preview/landing_preview_page.dart';
import 'package:showskill/feature_previews/get_started_preview/get_started_preview_page.dart';
import 'package:showskill/features/auth/view/email_verification_screen_mvvm.dart';
import 'package:showskill/features/auth/view/forgot_password_screen.dart';
import 'package:showskill/features/auth/view/login_screen.dart';
import 'package:showskill/features/auth/view/reset_password_screen.dart';
import 'package:showskill/features/auth/view/signup_screen_mvvm.dart';
import 'package:showskill/core/utils/app_dialog_theme.dart';
import 'package:showskill/features/auth/profile_page.dart';

import 'package:showskill/features/portfolio_builder_feature/porifolio_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/main_dashboard_screen.dart';
import 'package:showskill/features/portfolio_builder_feature/portfolio.dart';
import 'package:showskill/features/portfolio_builder_feature/kabeerportfolio.dart';
import 'package:showskill/features/portfolio_builder_feature/share/public_portfolio_screen.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/templates_section.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/view_templates.dart';
import 'package:showskill/features/cv_builder_feature/upload_page.dart';
import 'package:showskill/features/home/widget/start_resume.dart';
import 'package:showskill/features/resume_builder_feature/resume_upload_page.dart';

class _AuthRouterRefreshNotifier extends ChangeNotifier {
  _AuthRouterRefreshNotifier(this._supabaseService) {
    _authSubscription = _supabaseService.authStateChanges.listen((state) {
      // Keep recovery intent until GoRouter consumes it — later events
      // (e.g. tokenRefreshed) must not erase passwordRecovery navigation.
      if (state.event == AuthChangeEvent.passwordRecovery) {
        _pendingPasswordRecoveryNavigation = true;
      }
      notifyListeners();
    });
  }

  final SupabaseService _supabaseService;
  StreamSubscription<dynamic>? _authSubscription;
  bool _pendingPasswordRecoveryNavigation = false;

  bool consumePasswordRecoveryEvent() {
    if (!_pendingPasswordRecoveryNavigation) {
      return false;
    }
    _pendingPasswordRecoveryNavigation = false;
    return true;
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}

class AppRouter {
  static final SupabaseService _supabaseService = SupabaseService();
  static final _AuthRouterRefreshNotifier _authRefreshNotifier =
      _AuthRouterRefreshNotifier(_supabaseService);

  static const Set<String> _publicRoutes = <String>{
    AppRoutes.home,
    AppRoutes.login,
    AppRoutes.signup,
    AppRoutes.forgotPassword,
    AppRoutes.resetPassword,
    AppRoutes.authCallback,
    AppRoutes.emailVerification,
    AppRoutes.publicPortfolio,
    AppRoutes.startResume,
    AppRoutes.resumeTemplates,
    AppRoutes.uploadResume, // Also added CV builder to public
    AppRoutes.getStartedPreview,
    AppRoutes.viewTemplates,
    AppRoutes.uploadPage,
  };

  static bool _isPublicLocation(String location) {
    return _publicRoutes.contains(location) ||
        location.startsWith('${AppRoutes.publicPortfolio}/');
  }

  static GoRouter createRouter({String? initialLocation}) {
    return GoRouter(
      initialLocation: initialLocation ?? AppRoutes.home,
      refreshListenable: _authRefreshNotifier,
      redirect: (context, state) {
      if (_authRefreshNotifier.consumePasswordRecoveryEvent()) {
        return AppRoutes.resetPassword;
      }

      final uri = state.uri;
      final queryParameters = <String, String>{};
      queryParameters.addAll(uri.queryParameters);
      if (uri.fragment.isNotEmpty) {
        try {
          queryParameters.addAll(Uri.splitQueryString(uri.fragment));
        } catch (_) {
          // Ignore invalid fragment parsing.
        }
      }

      final isRecoveryLink =
          ((uri.scheme == AppConfig.authRedirectScheme &&
                  uri.host == AppConfig.authRedirectHost) ||
              uri.path == AppRoutes.authCallback) &&
          queryParameters['type'] == 'recovery';

      if (isRecoveryLink) {
        return AppRoutes.resetPassword;
      }

      final hasVerifiedSession = _supabaseService.hasVerifiedSession;
      final location = state.matchedLocation;
      final isPublicRoute = _isPublicLocation(location);

      if (hasVerifiedSession &&
          (location == AppRoutes.login ||
              location == AppRoutes.signup ||
              location == AppRoutes.emailVerification ||
              location == AppRoutes.forgotPassword)) {
        return AppRoutes.home;
      }

      if (!hasVerifiedSession && !isPublicRoute) {
        return AppRoutes.login;
      }

      if (hasVerifiedSession && location == AppRoutes.authCallback) {
        return AppRoutes.home;
      }

      return null;
    },
      routes: [
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const LandingPreviewPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        name: 'reset-password',
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.authCallback,
        name: 'auth-callback',
        builder: (context, state) => const _AuthCallbackScreen(),
      ),
      GoRoute(
        path: AppRoutes.emailVerification,
        name: 'email-verification',
        builder: (context, state) {
          final email = state.extra as String? ?? '';
          return EmailVerificationScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.uploadResume,
        name: 'upload-resume',
        builder: (context, state) => const UploadResume(),
      ),
      GoRoute(
        path: AppRoutes.cvTemplates,
        name: 'cv-templates',
        builder: (context, state) => TemplatesSection(
          selectedTemplateIndex: 0,
          onTemplateSelected: (index) {},
        ),
      ),
      GoRoute(
        path: AppRoutes.uploadPage,
        name: 'upload-page',
        builder: (context, state) => const UploadPage(),
      ),
      GoRoute(
        path: AppRoutes.startResume,
        name: 'start-resume',
        builder: (context, state) => const StartResume(),
      ),
      GoRoute(
        path: AppRoutes.getStartedPreview,
        name: 'get-started-preview',
        builder: (context, state) => const GetStartedPreviewPage(),
      ),
      GoRoute(
        path: AppRoutes.resumeTemplates,
        name: 'resume-templates',
        builder: (context, state) => const ResumeUploadPage(),
      ),

      GoRoute(
        path: AppRoutes.portfolioScreen,
        name: 'portfolio-screen',
        builder: (context, state) {
          final extra = state.extra;
          List<Map<String, dynamic>>? cvData;
          if (extra is List) {
            cvData = extra
                .whereType<Map>()
                .map((item) => item.map((k, v) => MapEntry(k.toString(), v)))
                .toList();
          } else {
            cvData = null;
          }
          return AppDialogTheme.wrapPortfolio(
            context,
            PortfolioScreen(cvData: cvData),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.mainDashboard,
        name: 'main-dashboard',
        builder: (context, state) {
          final extra = state.extra;
          List<Map<String, dynamic>>? cvData;
          if (extra is List) {
            cvData = extra
                .whereType<Map>()
                .map((item) => item.map((k, v) => MapEntry(k.toString(), v)))
                .toList();
          } else {
            cvData = null;
          }
          return AppDialogTheme.wrapPortfolio(
            context,
            MainDashboardScreen(cvData: cvData),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.portfolioButton,
        name: 'portfolio-button',
        builder: (context, state) {
          return const PortfolioButton();
        },
      ),
      GoRoute(
        path: '${AppRoutes.publicPortfolio}/:slug',
        name: 'public-portfolio',
        builder: (context, state) {
          final slug = state.pathParameters['slug'] ?? '';
          return AppDialogTheme.wrapPortfolio(
            context,
            PublicPortfolioScreen(slug: slug),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.fizaPortfolio,
        name: 'fiza-portfolio',
        builder: (context, state) {
          final extra = state.extra;
          List<Map<String, dynamic>>? cvData;
          if (extra is List) {
            cvData = extra
                .whereType<Map>()
                .map((item) => item.map((k, v) => MapEntry(k.toString(), v)))
                .toList();
          } else {
            cvData = null;
          }
          return AppDialogTheme.wrapPortfolio(
            context,
            FizaPortfolio(cvData: cvData),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.kabeerPortfolio,
        name: 'kabeer-portfolio',
        builder: (context, state) {
          final extra = state.extra;
          List<Map<String, dynamic>>? cvData;
          if (extra is List) {
            cvData = extra
                .whereType<Map>()
                .map((item) => item.map((k, v) => MapEntry(k.toString(), v)))
                .toList();
          } else {
            cvData = null;
          }
          return AppDialogTheme.wrapPortfolio(
            context,
            KabeerPortfolio(cvData: cvData),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: 'profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.viewTemplates,
        name: 'view-templates',
        builder: (context, state) => const ViewTemplatesSection(),
      ),
      ],
      errorBuilder: (context, state) => Scaffold(
        body: SafeArea(
          child: Center(child: Text('Page not found: ${state.matchedLocation}')),
        ),
      ),
    );
  }

  static final GoRouter router = createRouter();
}

class _AuthCallbackScreen extends StatelessWidget {
  const _AuthCallbackScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text('Completing Google sign-in...'),
            ],
          ),
        ),
      ),
    );
  }
}
