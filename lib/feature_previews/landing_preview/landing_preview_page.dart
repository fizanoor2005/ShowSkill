import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/core/utils/app_text_styles.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LandingPreviewPage extends StatefulWidget {
  const LandingPreviewPage({super.key});

  @override
  State<LandingPreviewPage> createState() => _LandingPreviewPageState();
}

class _LandingPreviewPageState extends State<LandingPreviewPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _desktopScrollController = ScrollController();
  final GlobalKey _homeSectionKey = GlobalKey();
  final GlobalKey _featuresSectionKey = GlobalKey();
  final GlobalKey _templatesSectionKey = GlobalKey();
  final GlobalKey _stepsSectionKey = GlobalKey();
  late final SupabaseService _supabaseService;
  StreamSubscription<AuthState>? _authSubscription;
  User? _currentUser;
  bool _isDeletingAccount = false;

  User? get _accountUser =>
      _currentUser ?? _supabaseService.currentSession?.user;
  bool get _hasSignedInAccount => _accountUser != null;
  String get _userEmail => _accountUser?.email ?? 'No email linked yet';
  String? get _avatarUrl =>
      _accountUser?.userMetadata?['avatar_url']?.toString();
  String get _avatarInitial {
    final source =
        _accountUser?.email?.trim() ??
        _accountUser?.userMetadata?['full_name']?.toString().trim() ??
        '';
    if (source.isEmpty) {
      return 'U';
    }
    return source.substring(0, 1).toUpperCase();
  }

  @override
  void initState() {
    super.initState();
    _supabaseService = SupabaseService();
    _currentUser = _supabaseService.currentUser;
    _authSubscription = _supabaseService.authStateChanges.listen((_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _currentUser = _supabaseService.currentUser;
      });
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _desktopScrollController.dispose();
    super.dispose();
  }

  Widget _buildUserAvatar({
    required double radius,
    required TextStyle textStyle,
  }) {
    final avatarUrl = _avatarUrl;
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.primary,
      foregroundImage: avatarUrl != null && avatarUrl.isNotEmpty
          ? NetworkImage(avatarUrl)
          : null,
      child: Text(_avatarInitial, style: textStyle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 1000;
          return isDesktop
              ? _LandingDesktop(
                  scaffoldKey: _scaffoldKey,
                  scrollController: _desktopScrollController,
                  homeKey: _homeSectionKey,
                  featuresKey: _featuresSectionKey,
                  templatesKey: _templatesSectionKey,
                  stepsKey: _stepsSectionKey,
                  hasSignedInAccount: _hasSignedInAccount,
                  userEmail: _userEmail,
                  buildUserAvatar: _buildUserAvatar,
                onLogout: () => _handleLogout(context),
                onDeleteAccount: () => _handleDeleteAccount(context),
                isDeletingAccount: _isDeletingAccount,
              )
            : _LandingMobile(
                scaffoldKey: _scaffoldKey,
                hasSignedInAccount: _hasSignedInAccount,
                userEmail: _userEmail,
                buildUserAvatar: _buildUserAvatar,
                onLogout: () => _handleLogout(context),
                onDeleteAccount: () => _handleDeleteAccount(context),
                isDeletingAccount: _isDeletingAccount,
                authDrawer: _buildMobileAuthDrawer(context),
              );
        },
      ),
    );
  }

  // --- Auth Handlers & UI (Copied from Homepage) ---

  Widget _buildMobileAuthDrawer(BuildContext context) {
    final email = _userEmail;
    return Drawer(
      width: 320,
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryVeryLight,
                    AppColors.primaryVeryLight.withOpacity(0.45),
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _BrandMark(
                        textStyle: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        iconSize: 24,
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _buildUserAvatar(
                    radius: 28,
                    textStyle: AppTextStyles.button.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _hasSignedInAccount ? 'Account Center' : 'Join ShowSkill',
                    style: AppTextStyles.heading3,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _hasSignedInAccount
                        ? email
                        : 'Access your CV, portfolio, and account tools from one place.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (!_hasSignedInAccount) ...[
                    Text(
                      'Quick Access',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.login_rounded,
                      title: 'Login',
                      subtitle:
                          'Sign in to continue building your CV and portfolio.',
                      onTap: () => _navigateToRoute(context, AppRoutes.login),
                    ),
                    const SizedBox(height: 14),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.person_add_alt_1_rounded,
                      title: 'Sign Up',
                      subtitle:
                          'Create your account and start showcasing your work.',
                      onTap: () => _navigateToRoute(context, AppRoutes.signup),
                      filled: true,
                    ),
                  ] else ...[
                    Text(
                      'Build Tools',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.contact_page_outlined,
                      title: 'Build CV',
                      subtitle: 'Create an ATS-friendly CV in minutes.',
                      onTap: () =>
                          _navigateToRoute(context, AppRoutes.uploadResume),
                    ),
                    const SizedBox(height: 12),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.assignment_outlined,
                      title: 'Build Resume',
                      subtitle: 'Choose from professional templates.',
                      onTap: () =>
                          _navigateToRoute(context, AppRoutes.startResume),
                    ),
                    const SizedBox(height: 12),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.web_asset_outlined,
                      title: 'Build Portfolio',
                      subtitle: 'Turn your CV into a personal website.',
                      onTap: () =>
                          _navigateToRoute(context, AppRoutes.portfolioButton),
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerActionTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool filled = false,
    bool destructive = false,
  }) {
    final accentColor = destructive ? AppColors.error : AppColors.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: filled
                ? AppColors.primary
                : destructive
                ? AppColors.error.withOpacity(0.06)
                : AppColors.backgroundGrey,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: filled
                  ? AppColors.primary
                  : destructive
                  ? AppColors.error.withOpacity(0.18)
                  : AppColors.primaryVeryLight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: filled
                      ? Colors.white.withOpacity(0.16)
                      : accentColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: filled ? Colors.white : accentColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: filled ? Colors.white : AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color:
                            filled ? Colors.white70 : AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: filled ? Colors.white : accentColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _navigateToRoute(BuildContext context, String route) async {
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
    if (!mounted) {
      return;
    }
    context.push(route);
  }

  Future<void> _handleLogout(BuildContext context) async {
    final accountEmail = _userEmail;
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
    await _supabaseService.signOut();
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You have been signed out from $accountEmail.'),
        backgroundColor: AppColors.success,
      ),
    );
    context.go(AppRoutes.home);
  }

  Future<void> _handleDeleteAccount(BuildContext context) async {
    final account = _accountUser;
    if (account == null) {
      return;
    }
    final accountEmail = account.email ?? 'your account';
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }

    final shouldContinue = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Delete account',
          style: TextStyle(
            color: Color(0xffFF6500),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'This will permanently delete $accountEmail. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (shouldContinue != true || !mounted) {
      return;
    }

    setState(() => _isDeletingAccount = true);
    try {
      await _supabaseService.deleteCurrentUserAccount();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Account $accountEmail deleted.')));
      context.go(AppRoutes.home);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error deleting account: $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isDeletingAccount = false);
    }
  }
}

const double _desktopMaxWidth = 1200;
const double _desktopSectionPadding = 80;
const double _mobileSectionPadding = 32;
const double _mobileContentMaxWidth = 360;

class _LandingDesktop extends StatelessWidget {
  const _LandingDesktop({
    required this.scaffoldKey,
    required this.scrollController,
    required this.homeKey,
    required this.featuresKey,
    required this.templatesKey,
    required this.stepsKey,
    required this.hasSignedInAccount,
    required this.userEmail,
    required this.buildUserAvatar,
    required this.onLogout,
    required this.onDeleteAccount,
    required this.isDeletingAccount,
  });

  final GlobalKey<ScaffoldState> scaffoldKey;
  final ScrollController scrollController;
  final GlobalKey homeKey;
  final GlobalKey featuresKey;
  final GlobalKey templatesKey;
  final GlobalKey stepsKey;
  final bool hasSignedInAccount;
  final String userEmail;
  final Widget Function({required double radius, required TextStyle textStyle})
  buildUserAvatar;
  final VoidCallback onLogout;
  final VoidCallback onDeleteAccount;
  final bool isDeletingAccount;

  void _scrollTo(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!targetContext.mounted) {
        return;
      }
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          children: [
            _DesktopHeader(
              hasSignedInAccount: hasSignedInAccount,
              userEmail: userEmail,
              buildUserAvatar: buildUserAvatar,
              onLogout: onLogout,
              onDeleteAccount: onDeleteAccount,
              isDeletingAccount: isDeletingAccount,
              onHomeTap: () => _scrollTo(homeKey),
              onFeaturesTap: () => _scrollTo(featuresKey),
              onTemplatesTap: () => _scrollTo(templatesKey),
              onHowItWorksTap: () => _scrollTo(stepsKey),
            ),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFF8F5), Color(0xFFFFFFFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  KeyedSubtree(
                    key: homeKey,
                    child: _DesktopHero(
                      onBrowseTemplates: () =>
                          context.go(AppRoutes.viewTemplates),
                    ),
                  ),
                  KeyedSubtree(
                    key: featuresKey,
                    child: const _FeatureSection(isDesktop: true),
                  ),
                  KeyedSubtree(
                    key: templatesKey,
                    child: const _TemplateSection(isDesktop: true),
                  ),
                  KeyedSubtree(
                    key: stepsKey,
                    child: const _HowItWorksSection(isDesktop: true),
                  ),
                  _CallToActionSection(
                    isDesktop: true,
                    onBrowseTemplates: () =>
                        context.go(AppRoutes.viewTemplates),
                  ),
                  const _FooterSection(isDesktop: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LandingMobile extends StatelessWidget {
  const _LandingMobile({
    required this.scaffoldKey,
    required this.hasSignedInAccount,
    required this.userEmail,
    required this.buildUserAvatar,
    required this.onLogout,
    required this.onDeleteAccount,
    required this.isDeletingAccount,
    required this.authDrawer,
  });

  final GlobalKey<ScaffoldState> scaffoldKey;
  final bool hasSignedInAccount;
  final String userEmail;
  final Widget Function({required double radius, required TextStyle textStyle})
  buildUserAvatar;
  final VoidCallback onLogout;
  final VoidCallback onDeleteAccount;
  final bool isDeletingAccount;
  final Widget authDrawer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      endDrawer: hasSignedInAccount ? authDrawer : null,
      bottomNavigationBar: const _MobileBottomNav(),
      body: Column(
        children: [
          _MobileHeader(
            scaffoldKey: scaffoldKey,
            hasSignedInAccount: hasSignedInAccount,
          ),
          const Expanded(
            child: Center(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: _MobileHero(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopHeader extends StatelessWidget {
  const _DesktopHeader({
    required this.hasSignedInAccount,
    required this.userEmail,
    required this.buildUserAvatar,
    required this.onLogout,
    required this.onDeleteAccount,
    required this.isDeletingAccount,
    required this.onHomeTap,
    required this.onFeaturesTap,
    required this.onTemplatesTap,
    required this.onHowItWorksTap,
  });

  final bool hasSignedInAccount;
  final String userEmail;
  final Widget Function({required double radius, required TextStyle textStyle})
  buildUserAvatar;
  final VoidCallback onLogout;
  final VoidCallback onDeleteAccount;
  final bool isDeletingAccount;
  final VoidCallback onHomeTap;
  final VoidCallback onFeaturesTap;
  final VoidCallback onTemplatesTap;
  final VoidCallback onHowItWorksTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _desktopMaxWidth),
          child: Row(
            children: [
              _BrandMark(
                textStyle: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                iconSize: 28,
              ),
              const Spacer(),
              Row(
                children: [
                  _NavLink(label: 'Home', onTap: onHomeTap),
                  _NavLink(label: 'Features', onTap: onFeaturesTap),
                  _NavLink(label: 'Templates', onTap: onTemplatesTap),
                  _NavLink(label: 'How It Works', onTap: onHowItWorksTap),
                ],
              ),
              const Spacer(),
              const Spacer(),
              if (hasSignedInAccount)
                InkWell(
                  onTap: () => context.push(AppRoutes.profile),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 280),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundGrey,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primaryVeryLight),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        buildUserAvatar(
                          radius: 16,
                          textStyle: AppTextStyles.buttonSmall.copyWith(
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            userEmail,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Row(
                  children: [
                    _GhostButton(
                      label: 'Login',
                      onPressed: () => context.go(AppRoutes.login),
                      height: 40,
                    ),
                    const SizedBox(width: 12),
                    _PrimaryButton(
                      label: 'Sign Up ',
                      onPressed: () => context.go(AppRoutes.signup),
                      height: 40,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileHeader extends StatelessWidget {
  const _MobileHeader({
    required this.scaffoldKey,
    required this.hasSignedInAccount,
  });

  final GlobalKey<ScaffoldState> scaffoldKey;
  final bool hasSignedInAccount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _mobileContentMaxWidth),
          child: Row(
            children: [
              
              _BrandMark(
                textStyle: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                iconSize: 20,
              ),
              const Spacer(),
              if (hasSignedInAccount)
                IconButton(
                  onPressed: () => scaffoldKey.currentState?.openEndDrawer(),
                  icon: const Icon(
                    Icons.menu_rounded,
                    color: AppColors.primary,
                  ),
                )
              else
                Row(
                  children: [
                    _GhostButton(
                      label: 'Login',
                      onPressed: () => context.go(AppRoutes.login),
                      height: 32,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      fontSize: 13,
                    ),
                    const SizedBox(width: 8),
                    _GhostButton(
                      label: 'Sign Up',
                      onPressed: () => context.go(AppRoutes.signup),
                      height: 32,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      fontSize: 13,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _DesktopHero extends StatelessWidget {
  const _DesktopHero({required this.onBrowseTemplates});

  final VoidCallback onBrowseTemplates;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 32,
        vertical: _desktopSectionPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _desktopMaxWidth),
          child: Stack(
            children: [
              Positioned(
                right: 20,
                top: -20,
                child: _SoftCircle(size: 200, opacity: 0.22),
              ),
              Positioned(
                right: 100,
                top: 80,
                child: _SoftCircle(size: 100, opacity: 0.15),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Badge(label: 'CV | RESUME | PORTFOLIO'),
                        const SizedBox(height: 24),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.poppins(
                              fontSize: 58,
                              fontWeight: FontWeight.w800,
                              height: 1.08,
                              color: AppColors.textPrimary,
                              letterSpacing: -1.0,
                            ),
                            children: const [
                              TextSpan(text: 'Build your CV,\nResume & '),
                              TextSpan(
                                text: 'Portfolio.',
                                style: TextStyle(color: AppColors.primary),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Showcase your skills online.',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Choose a template, fill in your details, and download your CV or Resume as a PDF - or turn it into a personal portfolio website. Done in minutes.',
                          style: GoogleFonts.poppins(
                            fontSize: 17,
                            height: 1.7,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 36),
                        Row(
                          children: [
                            _PrimaryButton(
                              label: 'Get Started ',
                              onPressed: () {
                                context.go(AppRoutes.getStartedPreview);
                              },
                              height: 54,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                              ),
                              fontSize: 15,
                            ),
                            const SizedBox(width: 16),
                            _GhostButton(
                              label: 'View Templates',
                              onPressed: () {
                                onBrowseTemplates();
                              },
                              height: 54,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                              ),
                              fontSize: 15,
                            ),
                          ],
                        ),
                        const SizedBox(height: 44),
                        // Row(

                        //   children: [
                        //     ..._stats.map(
                        //       (stat) => Padding(
                        //         padding: const EdgeInsets.only(right: 40),
                        //         child: _StatTile(
                        //           value: stat.value,
                        //           label: stat.label,
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 60),
                  const Expanded(
                    flex: 4,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: _ResumePreviewCard(isCompact: false),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileHero extends StatelessWidget {
  const _MobileHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _mobileContentMaxWidth),
          child: SizedBox(
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  right: -40,
                  top: -8,
                  child: _SoftCircle(size: 175, opacity: 0.22),
                ),
                Positioned(
                  right: 40,
                  top: 38,
                  child: _SoftCircle(size: 92, opacity: 0.18),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Badge(
                        label: 'CV | RESUME | PORTFOLIO',
                        upperCase: false,
                      ),
                      const SizedBox(height: 16),
                      RichText(
                        textAlign: TextAlign.left,
                        text: TextSpan(
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            height: 1.15,
                            color: AppColors.textPrimary,
                          ),
                          children: const [
                            TextSpan(text: 'Build your\nCV, Resume &\n'),
                            TextSpan(
                              text: 'Portfolio.',
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Showcase your skills online.',
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Create your CV and Resume effortlessly and instantly transform them into a professional personal website.',
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          height: 1.6,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: _CompactFeatureCard(
                              icon: Icons.description_outlined,
                              title: 'Build CV',
                              subtitle: 'Guided builder',
                              tint: const Color(0xFFFFF1E7),
                              iconColor: AppColors.primary,
                              onTap: () => context.push(AppRoutes.uploadPage),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _CompactFeatureCard(
                              icon: Icons.monitor_outlined,
                              title: 'Portfolio',
                              subtitle: 'Showcase work',
                              tint: const Color(0xFFEAF2FF),
                              iconColor: const Color(0xFF4A6CF7),
                              onTap: () =>
                                  context.push(AppRoutes.portfolioButton),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _ActionTile(
                        icon: Icons.description_outlined,
                        label: 'Build Resume',
                        subtitle: 'Professional templates',
                        onTap: () => context.push(AppRoutes.resumeTemplates),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureSection extends StatelessWidget {
  const _FeatureSection({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return _SectionWrapper(
      isDesktop: isDesktop,
      background: AppColors.backgroundGrey,
      child: Column(
        children: [
          _SectionTitle(
            title: 'Simple. Fast. Professional.',
            subtitle:
                'Everything you need to create a great CV, Resume or Portfolio - without any design skills.',
            isDesktop: isDesktop,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 28,
            runSpacing: 28,
            children: _features
                .map(
                  (feature) => _FeatureCard(
                    feature: feature,
                    width: isDesktop ? 360 : double.infinity,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _TemplateSection extends StatelessWidget {
  const _TemplateSection({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return _SectionWrapper(
      isDesktop: isDesktop,
      child: Column(
        children: [
          _SectionTitle(
            title: 'Beautiful Templates',
            subtitle:
                'Choose from our collection of professionally designed templates',
            isDesktop: isDesktop,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: _templates
                .map(
                  (template) => _TemplateCard(
                    template: template,
                    width: isDesktop ? 280 : double.infinity,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _HowItWorksSection extends StatelessWidget {
  const _HowItWorksSection({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return _SectionWrapper(
      isDesktop: isDesktop,
      background: AppColors.backgroundGrey,
      child: Column(
        children: [
          _SectionTitle(
            title: 'Ready in minutes.',
            subtitle:
                'Three simple steps - and your CV, Resume or Portfolio is done.',
            isDesktop: isDesktop,
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 28,
            runSpacing: 28,
            children: _steps
                .map(
                  (step) => _StepCard(
                    step: step,
                    width: isDesktop ? 260 : double.infinity,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

// class _TestimonialSection extends StatelessWidget {
//   const _TestimonialSection({required this.isDesktop});

//   final bool isDesktop;

//   @override
//   Widget build(BuildContext context) {
//     return _SectionWrapper(
//       isDesktop: isDesktop,
//       child: Column(
//         children: [
//           _SectionTitle(
//             title: 'Trusted by thousands of job seekers.',
//             subtitle: 'Here\'s what our users have to say.',
//             isDesktop: isDesktop,
//           ),
//           const SizedBox(height: 28),
//           Wrap(
//             spacing: 28,
//             runSpacing: 28,
//             children: _testimonials
//                 .map(
//                   (testimonial) => _TestimonialCard(
//                     testimonial: testimonial,
//                     width: isDesktop ? 360 : double.infinity,
//                   ),
//                 )
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

class _CallToActionSection extends StatelessWidget {
  const _CallToActionSection({
    required this.isDesktop,
    required this.onBrowseTemplates,
  });

  final bool isDesktop;
  final VoidCallback onBrowseTemplates;

  @override
  Widget build(BuildContext context) {
    return _SectionWrapper(
      isDesktop: isDesktop,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 60 : 24,
          vertical: isDesktop ? 48 : 36,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFF141414), Color(0xFF2B2B2B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: isDesktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.poppins(
                              fontSize: 36,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                              color: Colors.white,
                            ),
                            children: const [
                              TextSpan(text: 'Your '),
                              TextSpan(
                                text: 'CV',
                                style: TextStyle(color: AppColors.primary),
                              ),
                              TextSpan(text: ' is one step away.'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Pick a template, enter your details, and download your professional CV or Resume today - completely free to start.',
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            height: 1.6,
                            color: Colors.white.withOpacity(0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  Row(
                    children: [
                      _PrimaryButton(
                        label: 'Get started',
                        onPressed: () {
                          context.go(AppRoutes.getStartedPreview);
                        },
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        fontSize: 14,
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          onPressed: () {
                            onBrowseTemplates();
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(
                              color: Colors.white.withOpacity(0.6),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Browse templates',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        color: Colors.white,
                      ),
                      children: const [
                        TextSpan(text: 'Your '),
                        TextSpan(
                          text: 'CV',
                          style: TextStyle(color: AppColors.primary),
                        ),
                        TextSpan(text: ' is one step away.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Pick a template, enter your details, and download your professional CV or Resume today - completely free to start.',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      height: 1.6,
                      color: Colors.white.withOpacity(0.75),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _PrimaryButton(
                    label: 'Get started free',
                    onPressed: () {
                      context.go(AppRoutes.getStartedPreview);
                    },
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: () {
                        onBrowseTemplates();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withOpacity(0.6)),
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Browse templates',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _FooterSection extends StatelessWidget {
  const _FooterSection({required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF101010),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 40 : 20,
        vertical: isDesktop ? 32 : 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _desktopMaxWidth),
          child: isDesktop
              ? Row(
                  children: [
                    _BrandMark(
                      textStyle: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      iconSize: 24,
                      invert: true,
                    ),
                    const Spacer(),
                    Wrap(
                      spacing: 18,
                      children: _footerLinks
                          .map(
                            (label) => Text(
                              label,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.white70,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BrandMark(
                      textStyle: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      iconSize: 22,
                      invert: true,
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      children: _footerLinks
                          .map(
                            (label) => Text(
                              label,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _SectionWrapper extends StatelessWidget {
  const _SectionWrapper({
    required this.child,
    required this.isDesktop,
    this.background,
  });

  final Widget child;
  final bool isDesktop;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: background ?? Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 32 : 20,
        vertical: isDesktop ? _desktopSectionPadding : _mobileSectionPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _desktopMaxWidth),
          child: child,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.subtitle,
    required this.isDesktop,
  });

  final String title;
  final String subtitle;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: isDesktop ? 38 : 28,
            fontWeight: FontWeight.w700,
            height: 1.15,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: isDesktop ? 16 : 14,
            height: 1.6,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, this.upperCase = true});

  final String label;
  final bool upperCase;

  @override
  Widget build(BuildContext context) {
    final displayLabel = upperCase ? label.toUpperCase() : label;
    final letterSpacing = upperCase ? 0.6 : 0.2;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.primaryVeryLight.withOpacity(0.35),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, size: 14, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(
            displayLabel,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              letterSpacing: letterSpacing,
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({
    required this.textStyle,
    required this.iconSize,
    this.invert = false,
    this.showIcon = true,
  });

  final TextStyle textStyle;
  final double iconSize;
  final bool invert;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final logoColor = invert ? Colors.white : AppColors.textPrimary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showIcon) ...[
          Image.asset(
            'assets/images/updated.png',
            height: 40,
            color: logoColor == Colors.white ? Colors.white : null,
          ),
          const SizedBox(width: 6),
        ],
        RichText(
          text: TextSpan(
            style: textStyle,
            children: [
               TextSpan(text: 'Show',
                style: textStyle.copyWith(color: AppColors.primary),

              ),
              TextSpan(
                text: 'Skill',
                style: textStyle.copyWith(color: AppColors.primary),
              ),
             
            ],
          ),
        ),
      ],
    );
  }
}

class _SoftCircle extends StatelessWidget {
  const _SoftCircle({required this.size, this.opacity = 0.28});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryVeryLight.withOpacity(opacity),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.onPressed,
    required this.height,
    this.padding,
    this.fontSize,
  });

  final String label;
  final VoidCallback onPressed;
  final double height;
  final EdgeInsets? padding;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: fontSize ?? 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _GhostButton extends StatelessWidget {
  const _GhostButton({
    required this.label,
    required this.onPressed,
    required this.height,
    this.padding,
    this.fontSize,
  });

  final String label;
  final VoidCallback onPressed;
  final double height;
  final EdgeInsets? padding;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 18),
          side: BorderSide(color: AppColors.greyLight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: fontSize ?? 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
            height: 1.0,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _ResumePreviewCard extends StatelessWidget {
  const _ResumePreviewCard({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isCompact ? 16 : 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.greyLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.06),
            blurRadius: 40,
            spreadRadius: 2,
            offset: const Offset(0, 16),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: isCompact ? 18 : 26,
                backgroundColor: AppColors.primary,
                child: Text(
                  'AS',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: isCompact ? 12 : 15,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Arham Sarwar',
                    style: GoogleFonts.poppins(
                      fontSize: isCompact ? 12 : 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Frontend Developer',
                    style: GoogleFonts.poppins(
                      fontSize: isCompact ? 10 : 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryVeryLight.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  'Open to work',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isCompact ? 14 : 20),
          _PreviewLabel(label: 'Experience'),
          const SizedBox(height: 8),
          _PreviewLine(widthFactor: 0.95),
          const SizedBox(height: 4),
          _PreviewLine(widthFactor: 0.75),
          SizedBox(height: isCompact ? 10 : 16),
          _PreviewLabel(label: 'Skills'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _PreviewChip(label: 'React'),
              _PreviewChip(label: 'Node.js'),
              _PreviewChip(label: 'UI/UX'),
              _PreviewChip(label: 'Figma'),
              if (!isCompact) _PreviewChip(label: 'TypeScript'),
            ],
          ),
          SizedBox(height: isCompact ? 10 : 16),
          _PreviewLabel(label: 'Education'),
          const SizedBox(height: 8),
          _PreviewLine(widthFactor: 0.8),
          const SizedBox(height: 4),
          _PreviewLine(widthFactor: 0.55),
          if (!isCompact) ...[
            const SizedBox(height: 16),
            _PreviewLabel(label: 'Hobbies'),
            const SizedBox(height: 8),
            Row(
              children: [
                _PreviewChip(label: 'Computer Learning'),
                const SizedBox(width: 6),
                _PreviewChip(label: 'Creative Writing'),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PreviewLabel extends StatelessWidget {
  const _PreviewLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: AppColors.primary,
      ),
    );
  }
}

class _PreviewLine extends StatelessWidget {
  const _PreviewLine({required this.widthFactor});

  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

class _PreviewChip extends StatelessWidget {
  const _PreviewChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryVeryLight.withOpacity(0.4),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature, required this.width});

  final _FeatureData feature;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.greyLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: feature.tint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(feature.icon, color: feature.iconColor, size: 26),
          ),
          const SizedBox(height: 20),
          Text(
            feature.title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            feature.subtitle,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactFeatureCard extends StatelessWidget {
  const _CompactFeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tint,
    required this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color tint;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      constraints: const BoxConstraints(minHeight: 136),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: iconColor),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return card;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: card,
      ),
    );
  }
}

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({required this.template, required this.width});

  final _TemplateData template;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: template.highlight ? AppColors.primary : AppColors.greyLight,
          width: template.highlight ? 1.5 : 1,
        ),
        boxShadow: [
          if (template.highlight)
            BoxShadow(
              color: AppColors.primary.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            )
          else
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: template.previewColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Container(
                height: 120,
                width: 84,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.greyLight),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 8,
                      width: 42,
                      color: AppColors.primaryVeryLight,
                    ),
                    const SizedBox(height: 8),
                    Container(height: 6, width: 52, color: AppColors.greyLight),
                    const SizedBox(height: 6),
                    Container(height: 6, width: 44, color: AppColors.greyLight),
                    const SizedBox(height: 6),
                    Container(height: 6, width: 48, color: AppColors.greyLight),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                template.name,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              if (template.tag.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryVeryLight.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    template.tag,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            template.subtitle,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.step, required this.width});

  final _StepData step;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.greyLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
              color: AppColors.primaryVeryLight.withOpacity(0.3),
            ),
            child: Center(
              child: Text(
                step.number,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            step.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            step.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  const _TestimonialCard({required this.testimonial, required this.width});

  final _TestimonialData testimonial;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.greyLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(
              5,
              (_) => const Icon(Icons.star, size: 18, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '"${testimonial.quote}"',
            style: GoogleFonts.poppins(
              fontSize: 15,
              height: 1.7,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primaryVeryLight.withOpacity(0.6),
                child: Text(
                  testimonial.initials,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    testimonial.name,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    testimonial.role,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.greyLight),
        ),
        child: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFE9F8EE),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.description_outlined,
                size: 22,
                color: Color(0xFF2DAA58),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ]
                    ),
                  ),
                    const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.primary,
            ),
                ],
              ),
            ),
          
          
      );

      
     
  }
}

class _MobileBottomNav extends StatelessWidget {
  const _MobileBottomNav();

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: const Color(0xffFF6500),
      unselectedItemColor: AppColors.greyShade,
      selectedFontSize: 11,
      unselectedFontSize: 10,
      onTap: (index) {
        if (index == 0) {
          context.go(AppRoutes.home);
        } else if (index == 1) {
          context.push(AppRoutes.viewTemplates);
        } else if (index == 2) {
          context.push(AppRoutes.profile);
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_rounded),
          label: 'Templates',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}

class _FeatureData {
  const _FeatureData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tint,
    required this.iconColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color tint;
  final Color iconColor;
}

class _TemplateData {
  const _TemplateData({
    required this.name,
    required this.subtitle,
    required this.previewColor,
    this.tag = '',
    this.highlight = false,
  });

  final String name;
  final String subtitle;
  final Color previewColor;
  final String tag;
  final bool highlight;
}

class _StepData {
  const _StepData({
    required this.number,
    required this.title,
    required this.subtitle,
  });

  final String number;
  final String title;
  final String subtitle;
}

class _TestimonialData {
  const _TestimonialData({
    required this.name,
    required this.role,
    required this.quote,
    required this.initials,
  });

  final String name;
  final String role;
  final String quote;
  final String initials;
}

class _StatData {
  const _StatData({required this.value, required this.label});

  final String value;
  final String label;
}

const List<String> _footerLinks = [
  'About',
  'Privacy',
  'Terms',
  'Contact',
  'Blog',
];

const List<_FeatureData> _features = [
  _FeatureData(
    icon: Icons.description_outlined,
    title: 'Professional templates',
    subtitle:
        'Choose from a wide collection of professionally designed CV and Resume templates built to impress employers.',
    tint: Color(0xFFFFF1E7),
    iconColor: AppColors.primary,
  ),
  _FeatureData(
    icon: Icons.edit_note_outlined,
    title: 'Step-by-step editor',
    subtitle:
        'Fill in your details using our simple guided editor - no design skills or technical knowledge needed.',
    tint: Color(0xFFEAF2FF),
    iconColor: Color(0xFF4A6CF7),
  ),
  _FeatureData(
    icon: Icons.picture_as_pdf_outlined,
    title: 'Download as PDF',
    subtitle:
        'Once your CV or Resume is ready, download it instantly as a clean, print-ready PDF file.',
    tint: Color(0xFFEAF8EF),
    iconColor: Color(0xFF2DAA58),
  ),
  _FeatureData(
    icon: Icons.public_outlined,
    title: 'Personal portfolio website',
    subtitle:
        'Turn your CV into a personal website instantly. Share your portfolio link with anyone - no hosting required.',
    tint: Color(0xFFFFF6E6),
    iconColor: Color(0xFFE7A100),
  ),
  _FeatureData(
    icon: Icons.upload_file_outlined,
    title: 'Upload your existing CV',
    subtitle:
        'Already have a CV? Upload it as a PDF and we\'ll generate your portfolio website from it automatically.',
    tint: Color(0xFFF3EEFF),
    iconColor: Color(0xFF6B5BFF),
  ),
  _FeatureData(
    icon: Icons.layers_outlined,
    title: 'Multiple document types',
    subtitle:
        'Build a CV, a Resume, or a Portfolio - all in one place, using the same simple process.',
    tint: Color(0xFFEAF7FF),
    iconColor: Color(0xFF2A9DF4),
  ),
];

const List<_TemplateData> _templates = [
  _TemplateData(
    name: 'Modern',
    subtitle: 'Clean . Bold . ATS',
    previewColor: Color(0xFFFFF4EC),
    tag: 'Popular',
    highlight: true,
  ),
  _TemplateData(
    name: 'Classic',
    subtitle: 'Minimal . Pro',
    previewColor: Color(0xFFEFF5FF),
  ),
  _TemplateData(
    name: 'Creative',
    subtitle: 'Fresh . Unique',
    previewColor: Color(0xFFEFF9F1),
  ),
  _TemplateData(
    name: 'Executive',
    subtitle: 'Dark . Premium',
    previewColor: Color(0xFF1C1C1C),
  ),
];

const List<_StepData> _steps = [
  _StepData(
    number: '1',
    title: 'Pick a template',
    subtitle:
        'Browse our collection and choose the template that works best for you.',
  ),
  _StepData(
    number: '2',
    title: 'Enter your details',
    subtitle:
        'Fill in your name, experience, education, and skills using our simple step-by-step form.',
  ),
  _StepData(
    number: '3',
    title: 'Download or share',
    subtitle:
        'Download your finished CV or Resume as a PDF - or share your portfolio as a live website link.',
  ),
];

// const List<_TestimonialData> _testimonials = [
//   _TestimonialData(
//     name: 'Sara Ahmed',
//     role: 'Marketing Executive',
//     quote:
//         'I had my CV ready in under 10 minutes. The templates look so professional - I got called for an interview the same week.',
//     initials: 'SA',
//   ),
//   _TestimonialData(
//     name: 'Ali Khan',
//     role: 'Freelance Designer',
//     quote:
//         'The portfolio website feature is amazing. I just filled in my details and got a personal website I could share with clients right away.',
//     initials: 'AK',
//   ),
//   _TestimonialData(
//     name: 'Zara Fatima',
//     role: 'Fresh Graduate',
//     quote:
//         'Super easy to use. I uploaded my old CV and within seconds I had a portfolio link ready to share. Highly recommended.',
//     initials: 'ZF',
//   ),
// ];
