import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/core/utils/app_dimensions.dart';
import 'package:showskill/core/utils/app_text_styles.dart';
import 'package:showskill/features/auth/model/auth_action_result.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';
import 'package:showskill/features/auth/view_model/auth_view_model.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthViewModel>(
      create: (context) => AuthViewModel(context.read<AuthRepository>()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AuthViewModel>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: size.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: AppColors.primary),
                  onPressed: () => context.go(AppRoutes.home),
                ),
                SizedBox(height: size.height * 0.05),
                Center(
                  child: Column(
                    children: [
                      Text('welcome_back'.tr(), style: AppTextStyles.heading1),
                      SizedBox(height: AppDimensions.spaceSmall),
                      Text(
                        'login_to_continue'.tr(),
                        style: AppTextStyles.subtitle,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.05),
                Form(
                  key: viewModel.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('email'.tr(), style: AppTextStyles.label),
                      SizedBox(height: AppDimensions.spaceSmall),
                      TextFormField(
                        controller: viewModel.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _inputDecoration(
                          hintText: 'enter_email'.tr(),
                          prefixIcon: Icons.email_outlined,
                        ),
                        validator: (value) =>
                            viewModel.validateEmail(value)?.tr(),
                      ),
                      SizedBox(height: AppDimensions.spaceLarge),
                      Text('password'.tr(), style: AppTextStyles.label),
                      SizedBox(height: AppDimensions.spaceSmall),
                      TextFormField(
                        controller: viewModel.passwordController,
                        obscureText: viewModel.obscurePassword,
                        decoration: _inputDecoration(
                          hintText: 'enter_password'.tr(),
                          prefixIcon: Icons.lock_outline,
                          suffixIcon: IconButton(
                            icon: Icon(
                              viewModel.obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: AppColors.greyShade600,
                            ),
                            onPressed: viewModel.togglePasswordVisibility,
                          ),
                        ),
                        validator: (value) =>
                            viewModel.validatePassword(value)?.tr(),
                      ),
                      SizedBox(height: AppDimensions.spaceMedium),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => context.go(AppRoutes.forgotPassword),
                          child: Text(
                            'forgot_password'.tr(),
                            style: AppTextStyles.linkMedium,
                          ),
                        ),
                      ),
                      SizedBox(height: AppDimensions.spaceXLarge),
                      SizedBox(
                        width: double.infinity,
                        height: AppDimensions.buttonHeightMedium,
                        child: ElevatedButton(
                          onPressed: viewModel.isSubmitting
                              ? null
                              : () => _handleEmailLogin(context, viewModel),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusLarge,
                              ),
                            ),
                            elevation: 0,
                          ),
                          child: viewModel.isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Text('login'.tr(), style: AppTextStyles.button),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey[300])),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'or'.tr(),
                              style: GoogleFonts.poppins(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey[300])),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton.icon(
                          onPressed: viewModel.isGoogleSubmitting
                              ? null
                              : () => _handleGoogleSignIn(context, viewModel),
                          icon: viewModel.isGoogleSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.red,
                                    ),
                                  ),
                                )
                              : const Icon(
                                  Icons.g_mobiledata,
                                  size: 24,
                                  color: Colors.red,
                                ),
                          label: Text(
                            viewModel.isGoogleSubmitting
                                ? 'google_signing_in'.tr()
                                : 'continue_with_google'.tr(),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.grey[300]!),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'dont_have_account'.tr(),
                            style: GoogleFonts.poppins(color: Colors.grey[600]),
                          ),
                          TextButton(
                            onPressed: () => context.go(AppRoutes.signup),
                            child: Text(
                              'signup'.tr(),
                              style: GoogleFonts.poppins(
                                color: const Color(0xffFF6500),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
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

  Future<void> _handleEmailLogin(
    BuildContext context,
    AuthViewModel viewModel,
  ) async {
    final result = await viewModel.login();
    if (!context.mounted || result == null) {
      return;
    }

    _handleAuthResult(context, result);
  }

  Future<void> _handleGoogleSignIn(
    BuildContext context,
    AuthViewModel viewModel,
  ) async {
    final result = await viewModel.signInWithGoogle();
    if (!context.mounted) {
      return;
    }

    _handleAuthResult(context, result);
  }

  void _handleAuthResult(BuildContext context, AuthActionResult result) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_resolveMessage(context, result)),
        backgroundColor: result.isSuccess ? AppColors.success : AppColors.error,
        action:
            result.navigationTarget == AuthNavigationTarget.emailVerification
            ? SnackBarAction(
                label: 'resend'.tr(),
                textColor: Colors.white,
                onPressed: () {
                  context.go(AppRoutes.emailVerification, extra: result.email);
                },
              )
            : null,
      ),
    );

    switch (result.navigationTarget) {
      case AuthNavigationTarget.home:
        context.go(AppRoutes.home);
        break;
      case AuthNavigationTarget.emailVerification:
        context.go(AppRoutes.emailVerification, extra: result.email ?? '');
        break;
      case AuthNavigationTarget.login:
        context.go(AppRoutes.login);
        break;
      case AuthNavigationTarget.none:
        break;
    }
  }

  String _resolveMessage(BuildContext context, AuthActionResult result) {
    final translated = result.messageKey.tr(args: result.messageArgs);
    if (translated != result.messageKey) {
      return translated;
    }
    return result.fallbackMessage ?? result.messageKey;
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyles.hint,
      filled: true,
      fillColor: AppColors.greyShade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        borderSide: BorderSide(color: AppColors.greyLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        borderSide: BorderSide(color: AppColors.greyLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        borderSide: BorderSide(
          color: AppColors.primary,
          width: AppDimensions.borderWidthMedium,
        ),
      ),
      prefixIcon: Icon(prefixIcon, color: AppColors.primary),
      suffixIcon: suffixIcon,
    );
  }
}
