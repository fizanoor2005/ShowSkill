import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/core/utils/app_dimensions.dart';
import 'package:showskill/core/utils/app_text_styles.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';
import 'package:showskill/features/auth/view_model/auth_view_model.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthViewModel>(
      create: (context) => AuthViewModel(context.read<AuthRepository>()),
      child: const _ResetPasswordView(),
    );
  }
}

class _ResetPasswordView extends StatelessWidget {
  const _ResetPasswordView();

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
                  onPressed: () => _returnToLogin(context),
                ),
                SizedBox(height: size.height * 0.05),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'reset_password'.tr(),
                        style: AppTextStyles.heading1,
                      ),
                      SizedBox(height: AppDimensions.spaceSmall),
                      Text(
                        'reset_password_subtitle'.tr(),
                        style: AppTextStyles.subtitle,
                        textAlign: TextAlign.center,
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
                              color: Colors.grey[600],
                            ),
                            onPressed: viewModel.togglePasswordVisibility,
                          ),
                        ),
                        validator: (value) =>
                            viewModel.validatePassword(value)?.tr(),
                      ),
                      SizedBox(height: AppDimensions.spaceXLarge),
                      Text('confirm_password'.tr(), style: AppTextStyles.label),
                      SizedBox(height: AppDimensions.spaceSmall),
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
                      SizedBox(height: AppDimensions.spaceXLarge),
                      SizedBox(
                        width: double.infinity,
                        height: AppDimensions.buttonHeightMedium,
                        child: ElevatedButton(
                          onPressed: viewModel.isSubmitting
                              ? null
                              : () => _handleChangePassword(context, viewModel),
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
                              : Text(
                                  'change_password'.tr(),
                                  style: AppTextStyles.button,
                                ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'forgot_password_hint'.tr(),
                        style: AppTextStyles.bodyMedium,
                      ),
                      SizedBox(height: size.height * 0.1),
                      Center(
                        child: TextButton(
                          onPressed: () => _returnToLogin(context),
                          child: Text(
                            'back_to_login'.tr(),
                            style: AppTextStyles.linkMedium,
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
      ),
    );
  }

  Future<void> _handleChangePassword(
    BuildContext context,
    AuthViewModel viewModel,
  ) async {
    final result = await viewModel.changePassword();
    if (!context.mounted || result == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.messageKey.tr(args: result.messageArgs)),
        backgroundColor: result.isSuccess ? AppColors.success : AppColors.error,
      ),
    );

    if (result.isSuccess) {
      await _returnToLogin(context);
    }
  }

  Future<void> _returnToLogin(BuildContext context) async {
    await context.read<AuthRepository>().clearSession();
    if (!context.mounted) {
      return;
    }

    context.go(AppRoutes.login);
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
      prefixIcon: Icon(prefixIcon, color: AppColors.greyShade600),
      suffixIcon: suffixIcon,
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
        borderSide: BorderSide(color: AppColors.primary),
      ),
    );
  }
}
