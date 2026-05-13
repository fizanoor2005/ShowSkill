import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hovering/hovering.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/features/cv_builder_feature/cv_template/view_templates.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/core/utils/app_text_styles.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final PageController _controller = PageController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int currentPage = 0;
  bool _isDeletingAccount = false;
  late final SupabaseService _supabaseService;
  StreamSubscription<AuthState>? _authSubscription;
  User? _currentUser;

  final List slides = [
    {'image': 'assets/images/templates/cv1.png'},
    {'image': 'assets/images/templates/cv2.png'},
    {'image': 'assets/images/templates/cv3.png'},
    {'image': 'assets/images/templates/cv4.png'},
    {'image': 'assets/images/templates/cv5.png'},
    {'image': 'assets/images/templates/cv6.png'},
    {'image': 'assets/images/templates/cv7.png'},
    {'image': 'assets/images/templates/cv8.png'},
    {'image': 'assets/images/templates/cv9.png'},
    {'image': 'assets/images/templates/cv10.png'},
  ];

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

  void nextPage() {
    if (currentPage < slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  void prevPage() {
    if (currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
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
  void dispose() {
    _authSubscription?.cancel();
    _controller.dispose();
    super.dispose();
  }

  PreferredSizeWidget _buildMobileAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          Image.asset('assets/images/logo.png', height: 34),
          const SizedBox(width: 12),
        ],
      ),
      actions: [_buildMobileHeaderActions()],
    );
  }

  Widget _buildMobileHeaderActions() {
    if (_hasSignedInAccount) {
      return Container(
        margin: const EdgeInsets.only(right: 16),
        child: IconButton(
          onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
          icon: const Icon(Icons.menu_rounded, color: AppColors.primary),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildMobileAuthButton(
            label: 'Login',
            filled: false,
            onTap: () => context.go(AppRoutes.login),
          ),
          const SizedBox(width: 8),
          _buildMobileAuthButton(
            label: 'Sign Up',
            filled: true,
            onTap: () => context.go(AppRoutes.signup),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileAuthButton({
    required String label,
    required bool filled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: filled ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.primary, width: 1.2),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: filled ? Colors.white : AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context, Size size) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: size.width * 0.02,
          right: size.width * 0.02,
          top: size.height * 0.02,
          bottom: size.height * 0.02,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/images/logo.png', height: 35),
            _hasSignedInAccount
                ? Row(
                    children: [
                      Container(
                        constraints: const BoxConstraints(maxWidth: 280),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundGrey,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.primaryVeryLight),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildUserAvatar(
                              radius: 18,
                              textStyle: AppTextStyles.buttonSmall,
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                _userEmail,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      TextButton.icon(
                        onPressed: () => _handleLogout(context),
                        icon: const Icon(
                          Icons.logout,
                          color: AppColors.primary,
                        ),
                        label: Text('Logout', style: AppTextStyles.link),
                      ),
                      const SizedBox(width: 4),
                      TextButton.icon(
                        onPressed: _isDeletingAccount
                            ? null
                            : () => _handleDeleteAccount(context),
                        icon: _isDeletingAccount
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(
                                Icons.delete_forever_outlined,
                                color: AppColors.error,
                              ),
                        label: Text(
                          _isDeletingAccount ? 'Deleting...' : 'Delete Account',
                          style: AppTextStyles.link.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      HoverWidget(
                        onHover: (_) {},
                        hoverChild: _buildDesktopAuthButton(
                          label: 'Login',
                          filled: false,
                          onTap: () => context.go(AppRoutes.login),
                          backgroundColor: Colors.grey.shade300,
                          textColor: Colors.black,
                        ),
                        child: _buildDesktopAuthButton(
                          label: 'Login',
                          filled: false,
                          onTap: () => context.go(AppRoutes.login),
                        ),
                      ),
                      const SizedBox(width: 12),
                      HoverWidget(
                        onHover: (_) {},
                        hoverChild: _buildDesktopAuthButton(
                          label: 'Sign Up',
                          filled: true,
                          onTap: () => context.go(AppRoutes.signup),
                          backgroundColor: const Color(0xffE85D04),
                        ),
                        child: _buildDesktopAuthButton(
                          label: 'Sign Up',
                          filled: true,
                          onTap: () => context.go(AppRoutes.signup),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopAuthButton({
    required String label,
    required VoidCallback onTap,
    required bool filled,
    Color? backgroundColor,
    Color? textColor,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: backgroundColor ?? (filled ? AppColors.primary : Colors.white),
          borderRadius: BorderRadius.circular(6),
          border: filled
              ? null
              : Border.all(color: const Color(0xffFF6500), width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: textColor ?? (filled ? Colors.white : Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildHomeActionButtons(double maxWidth) {
    const spacing = 16.0;
    final columns = maxWidth >= 480 ? 3 : (maxWidth >= 220 ? 2 : 1);
    final cardWidth = columns == 1
        ? maxWidth
        : (maxWidth - (spacing * (columns - 1))) / columns;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        _buildHomeActionCard(
          width: cardWidth,
          icon: Icons.contact_page_outlined,

          label: 'Build CV',
          onTap: () => context.push('/upload-resume'),
        ),
        _buildHomeActionCard(
          width: cardWidth,
          icon: Icons.web_asset_outlined,
          label: 'Build Portfolio',
          onTap: () => context.push('/portfolio-button'),
        ),
        _buildHomeActionCard(
          width: cardWidth,
          icon: Icons.assignment_outlined,

          label: 'Build Resume',
          onTap: () => context.push('/start-resume'),
        ),
      ],
    );
  }

  Widget _buildHomeActionCard({
    required double width,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: width,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Ink(
            height: 96,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD9B3).withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xffFF6500), width: 1.8),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: const Color(0xffFF6500), size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
               
              ],
            ),
          ),
        ),
      ),
    );
  }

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
                      Image.asset('assets/images/logo.png', height: 32),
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
                    // Text(
                    //   'Signed In Account',
                    //   style: AppTextStyles.bodyLarge.copyWith(
                    //     fontWeight: FontWeight.w700,
                    //   ),
                    // ),
                    // const SizedBox(height: 8),
                    // _buildDrawerActionTile(
                    //   context: context,
                    //   icon: Icons.email_outlined,
                    //   title: 'Signed in account',
                    //   subtitle: email,
                    //   onTap: () {},
                    // ),
                    // const SizedBox(height: 14),
                    Text(
                      'Account Actions',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.logout_rounded,
                      title: 'Logout',
                      subtitle:
                          'Sign out from this account on this device and return to the home screen.',
                      onTap: () => _handleLogout(context),
                    ),
                    const SizedBox(height: 14),
                    _buildDrawerActionTile(
                      context: context,
                      icon: Icons.delete_forever_outlined,
                      title: 'Delete Account',
                      subtitle:
                          'Permanently remove this account from the app and Supabase.',
                      onTap: () => _handleDeleteAccount(context),
                      destructive: true,
                    ),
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
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: filled ? Colors.white : AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: filled
                            ? Colors.white70
                            : AppColors.textSecondary,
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
    _closeEndDrawerIfOpen(context);
    if (!mounted) {
      return;
    }

    context.go(route);
  }

  Future<void> _handleLogout(BuildContext context) async {
    final accountEmail = _userEmail;
    _closeEndDrawerIfOpen(context);
    await _supabaseService.signOut();
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          accountEmail == 'No email linked yet'
              ? 'You have been signed out from the current account.'
              : 'You have been signed out from $accountEmail.',
        ),
        backgroundColor: AppColors.success,
      ),
    );
    context.go(AppRoutes.home);
  }

  Future<void> _handleDeleteAccount(BuildContext context) async {
    final account = _accountUser;
    if (account == null) {
      _closeEndDrawerIfOpen(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please sign in before deleting an account.'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final accountEmail = account.email?.trim().isNotEmpty == true
        ? account.email!.trim()
        : 'your current account';

    _closeEndDrawerIfOpen(context);
    final shouldContinue = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Delete account',
            style: TextStyle(
              color: Color(0xffFF6500),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: Text(
            'This will permanently delete $accountEmail from ShowSkill and Supabase. Public portfolio links owned by this account will also be removed. This action cannot be undone.',
            style: const TextStyle(color: Colors.black87, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
              child: const Text(
                'Delete forever',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldContinue != true || !mounted) {
      return;
    }

    setState(() {
      _isDeletingAccount = true;
    });

    var progressDialogVisible = false;
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return const AlertDialog(
            content: Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Deleting your account and clearing this session...',
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
    await Future<void>.delayed(Duration.zero);
    progressDialogVisible = true;

    try {
      await _supabaseService.deleteCurrentUserAccount();
      if (!mounted) {
        return;
      }

      if (progressDialogVisible) {
        Navigator.of(context, rootNavigator: true).pop();
        progressDialogVisible = false;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Your account $accountEmail has been permanently deleted.',
          ),
          backgroundColor: AppColors.success,
        ),
      );
      context.go(AppRoutes.home);
    } catch (error) {
      if (!mounted) {
        return;
      }

      if (progressDialogVisible) {
        Navigator.of(context, rootNavigator: true).pop();
        progressDialogVisible = false;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'We could not delete $accountEmail right now. ${_formatErrorMessage(error)}',
          ),
          backgroundColor: AppColors.error,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDeletingAccount = false;
        });
      }
    }
  }

  void _closeEndDrawerIfOpen(BuildContext context) {
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
  }

  String _formatErrorMessage(Object error) {
    final rawMessage = error.toString().trim();
    if (rawMessage.isEmpty) {
      return 'Please try again.';
    }
    if (rawMessage.startsWith('Exception: ')) {
      return rawMessage.substring('Exception: '.length).trim();
    }
    return rawMessage;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width <= 768;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: isMobile ? _buildMobileAppBar() : null,
      endDrawer: isMobile && _hasSignedInAccount
          ? _buildMobileAuthDrawer(context)
          : null,
      body: Column(
        children: [
          if (!isMobile) _buildDesktopHeader(context, size),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: Color(0xffF9FAFB),
                    padding: EdgeInsets.only(
                      top: size.height * 0.04,
                      bottom: size.height * 0.04,
                    ),
                    child: Container(
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: size.width * 0.05,
                          right: size.width * 0.05,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Build your CV, Resume & Portfolio.",
                              style: TextStyle(fontSize: 35, height: 1.1),
                            ),
                            Text(
                              "Showcase your skills online.",
                              style: TextStyle(
                                fontSize: 35,
                                color: Color(0xffFF6500),
                                height: 1.1,
                              ),
                            ),
                            SizedBox(height: 10),
                            Column(
                              children: [
                                Text(
                                  "Create your CV, Resume and turn them into personal websites instantly. Stand out from the crowd with a professional online presence.",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Color(0xff4A5565),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return _buildHomeActionButtons(
                                  constraints.maxWidth,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(
                      top: size.height * 0.04,
                      bottom: size.height * 0.04,
                      left: size.width * 0.05,
                      right: size.width * 0.05,
                    ),
                    child: size.width <= 470
                        ? Column(
                            children: [
                              // Title
                              Text(
                                "Beautiful Templates",
                                style: TextStyle(fontSize: 25),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Choose from our collection of professionally designed templates",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xff4A5565),
                                ),
                                textAlign: TextAlign.center,
                              ),

                              SizedBox(height: size.height * 0.02),

                              /// Carousel
                              Center(
                                child: SizedBox(
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: Container(
                                      height: 400,
                                      decoration: BoxDecoration(
                                        color: Colors.white,

                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(
                                          color: Color(0xffFF6500),
                                          width: 2,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.1,
                                            ),
                                            blurRadius: 20,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          PageView.builder(
                                            controller: _controller,
                                            onPageChanged: (page) {
                                              setState(() {
                                                currentPage = page;
                                              });
                                            },
                                            itemCount: slides.length,
                                            itemBuilder: (context, index) {
                                              final slide = slides[index];
                                              return Padding(
                                                padding: const EdgeInsets.all(
                                                  10,
                                                ),
                                                child: Container(
                                                  margin: const EdgeInsets.all(
                                                    12,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                        (slide['image'] !=
                                                                    null &&
                                                                (slide['image']
                                                                        as String)
                                                                    .isNotEmpty)
                                                            ? slide['image']
                                                            : 'assets/images/logo.png',
                                                      ),
                                                      fit: BoxFit.fitHeight,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),

                                          /// Left Arrow
                                          Positioned(
                                            left: -15,
                                            top: 0,
                                            bottom: 0,
                                            child: Center(
                                              child: GestureDetector(
                                                onTap: prevPage,
                                                child: Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color:
                                                                Colors.black12,
                                                            blurRadius: 8,
                                                            offset: Offset(
                                                              0,
                                                              5,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                  child: const Icon(
                                                    Icons.chevron_left,
                                                    size: 28,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          /// Right Arrow
                                          Positioned(
                                            right: -15,
                                            top: 0,
                                            bottom: 0,
                                            child: Center(
                                              child: GestureDetector(
                                                onTap: nextPage,
                                                child: Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color:
                                                                Colors.black12,
                                                            blurRadius: 8,
                                                            offset: Offset(
                                                              0,
                                                              5,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                  child: const Icon(
                                                    Icons.chevron_right,
                                                    size: 28,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: size.height * 0.02),

                              /// Dots (UNCHANGED)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(slides.length, (index) {
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    width: currentPage == index ? 16 : 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: currentPage == index
                                          ? Color(0xffFF5F00)
                                          : Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  );
                                }),
                              ),

                              SizedBox(height: size.height * 0.04),

                              /// Button (UNCHANGED STYLE)
                              InkWell(
                                onTap: () {
                                  // context.push('/cv-templates');
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ViewTemplatesSection(),
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 60,
                                  width: 180,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey.shade200,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    color: Color(0xffFF6500),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "View All Templates",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              // Title
                              Text(
                                "Beautiful Templates",
                                style: TextStyle(fontSize: 25),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Choose from our collection of professionally designed templates",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xff4A5565),
                                ),
                                textAlign: TextAlign.center,
                              ),

                              SizedBox(height: size.height * 0.02),

                              /// Carousel
                              Center(
                                child: SizedBox(
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: Container(
                                      height: 400,
                                      width: 400,
                                      decoration: BoxDecoration(
                                        color: Colors.white,

                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(
                                          color: Color(0xffFF6500),
                                          width: 2,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.1,
                                            ),
                                            blurRadius: 20,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          PageView.builder(
                                            controller: _controller,
                                            onPageChanged: (page) {
                                              setState(() {
                                                currentPage = page;
                                              });
                                            },
                                            itemCount: slides.length,
                                            itemBuilder: (context, index) {
                                              final slide = slides[index];
                                              return Padding(
                                                padding: const EdgeInsets.all(
                                                  10,
                                                ),
                                                child: Container(
                                                  margin: const EdgeInsets.all(
                                                    12,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                        (slide['image'] !=
                                                                    null &&
                                                                (slide['image']
                                                                        as String)
                                                                    .isNotEmpty)
                                                            ? slide['image']
                                                            : 'assets/images/logo.png',
                                                      ),
                                                      fit: BoxFit.fitHeight,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),

                                          /// Left Arrow
                                          Positioned(
                                            left: -15,
                                            top: 0,
                                            bottom: 0,
                                            child: Center(
                                              child: GestureDetector(
                                                onTap: prevPage,
                                                child: Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color:
                                                                Colors.black12,
                                                            blurRadius: 8,
                                                            offset: Offset(
                                                              0,
                                                              5,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                  child: const Icon(
                                                    Icons.chevron_left,
                                                    size: 28,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          /// Right Arrow
                                          Positioned(
                                            right: -15,
                                            top: 0,
                                            bottom: 0,
                                            child: Center(
                                              child: GestureDetector(
                                                onTap: nextPage,
                                                child: Container(
                                                  width: 52,
                                                  height: 52,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color:
                                                                Colors.black12,
                                                            blurRadius: 8,
                                                            offset: Offset(
                                                              0,
                                                              5,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                  child: const Icon(
                                                    Icons.chevron_right,
                                                    size: 28,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: size.height * 0.02),

                              /// Dots (UNCHANGED)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(slides.length, (index) {
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    width: currentPage == index ? 16 : 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: currentPage == index
                                          ? Color(0xffFF5F00)
                                          : Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  );
                                }),
                              ),

                              SizedBox(height: size.height * 0.04),

                              /// Button (UNCHANGED STYLE)
                              InkWell(
                                onTap: () {
                                  // context.push('/cv-templates');
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ViewTemplatesSection(),
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 60,
                                  width: 180,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey.shade200,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    color: Color(0xffFF6500),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "View All Templates",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
