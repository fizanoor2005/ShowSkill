import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/features/auth/model/auth_action_result.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';
import 'package:showskill/features/auth/view_model/auth_view_model.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthViewModel>(
      create: (context) => AuthViewModel(context.read<AuthRepository>()),
      child: const _SignupView(),
    );
  }
}

class _SignupView extends StatelessWidget {
  const _SignupView();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AuthViewModel>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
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
                  icon: const Icon(Icons.arrow_back, color: Color(0xffFF6500)),
                  onPressed: () => context.go(AppRoutes.home),
                ),
                SizedBox(height: size.height * 0.03),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'create_account'.tr(),
                        style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xffFF6500),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'signup_to_get_started'.tr(),
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.04),
                Form(
                  key: viewModel.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('full_name'.tr(), style: _labelStyle()),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: viewModel.nameController,
                        keyboardType: TextInputType.name,
                        decoration: _inputDecoration(
                          hintText: 'enter_name'.tr(),
                          prefixIcon: Icons.person_outline,
                        ),
                        validator: (value) =>
                            viewModel.validateName(value)?.tr(),
                      ),
                      const SizedBox(height: 20),
                      Text('email'.tr(), style: _labelStyle()),
                      const SizedBox(height: 8),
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
                      const SizedBox(height: 20),
                      Text('password'.tr(), style: _labelStyle()),
                      const SizedBox(height: 8),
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
                              color: Colors.grey[600],
                            ),
                            onPressed: viewModel.togglePasswordVisibility,
                          ),
                        ),
                        validator: (value) =>
                            viewModel.validatePassword(value)?.tr(),
                      ),
                      const SizedBox(height: 20),
                      Text('confirm_password'.tr(), style: _labelStyle()),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: viewModel.confirmPasswordController,
                        obscureText: viewModel.obscureConfirmPassword,
                        decoration: _inputDecoration(
                          hintText: 'confirm_your_password'.tr(),
                          prefixIcon: Icons.lock_outline,
                          suffixIcon: IconButton(
                            icon: Icon(
                              viewModel.obscureConfirmPassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.grey[600],
                            ),
                            onPressed:
                                viewModel.toggleConfirmPasswordVisibility,
                          ),
                        ),
                        validator: (value) =>
                            viewModel.validateConfirmPassword(value)?.tr(),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Checkbox(
                            value: viewModel.acceptTerms,
                            onChanged: (value) =>
                                viewModel.setAcceptTerms(value ?? false),
                            activeColor: const Color(0xffFF6500),
                          ),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                                children: [
                                  TextSpan(text: 'i_agree_to'.tr()),
                                  TextSpan(
                                    text: 'terms_conditions'.tr(),
                                    style: const TextStyle(
                                      color: Color(0xffFF6500),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: viewModel.isSubmitting
                              ? null
                              : () =>
                                    _confirmAndHandleSignup(context, viewModel),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xffFF6500),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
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
                              : Text(
                                  'signup'.tr(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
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
                            'already_have_account'.tr(),
                            style: GoogleFonts.poppins(color: Colors.grey[600]),
                          ),
                          TextButton(
                            onPressed: () => context.go(AppRoutes.login),
                            child: Text(
                              'login'.tr(),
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

  Future<void> _confirmAndHandleSignup(
    BuildContext context,
    AuthViewModel viewModel,
  ) async {
    final shouldProceed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('confirm_create_account_title'.tr()),
          content: Text('confirm_create_account_message'.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text('cancel'.tr()),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text('confirm'.tr()),
            ),
          ],
        );
      },
    );

    if (shouldProceed != true || !context.mounted) {
      return;
    }

    await _handleSignup(context, viewModel);
  }

  Future<void> _handleSignup(
    BuildContext context,
    AuthViewModel viewModel,
  ) async {
    final result = await viewModel.signup();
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
      ),
    );

    switch (result.navigationTarget) {
      case AuthNavigationTarget.home:
        context.go(AppRoutes.home);
        break;
      case AuthNavigationTarget.emailVerification:
        context.go(AppRoutes.emailVerification, extra: result.email);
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

  TextStyle _labelStyle() {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Colors.black87,
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: GoogleFonts.poppins(color: Colors.grey[400]),
      filled: true,
      fillColor: Colors.grey[50],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xffFF6500), width: 2),
      ),
      prefixIcon: Icon(prefixIcon, color: const Color(0xffFF6500)),
      suffixIcon: suffixIcon,
    );
  }
}
