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

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthViewModel>(
      create: (context) => AuthViewModel(context.read<AuthRepository>()),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatelessWidget {
  const _ForgotPasswordView();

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
                  onPressed: () => context.go(AppRoutes.login),
                ),
                SizedBox(height: size.height * 0.05),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'forgot_password'.tr(),
                        style: AppTextStyles.heading1,
                      ),
                      SizedBox(height: AppDimensions.spaceSmall),
                      Text(
                        'forgot_password_subtitle'.tr(),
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
                      SizedBox(height: AppDimensions.spaceXLarge),
                      SizedBox(
                        width: double.infinity,
                        height: AppDimensions.buttonHeightMedium,
                        child: ElevatedButton(
                          onPressed: viewModel.isResetting
                              ? null
                              : () => _handleReset(context, viewModel),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusLarge,
                              ),
                            ),
                            elevation: 0,
                          ),
                          child: viewModel.isResetting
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
                                  'send_reset_link'.tr(),
                                  style: AppTextStyles.button,
                                ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'forgot_password_hint'.tr(),
                        style: AppTextStyles.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(height: size.height * 0.08),
                      Center(
                        child: TextButton(
                          onPressed: () => context.go(AppRoutes.login),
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

  Future<void> _handleReset(
    BuildContext context,
    AuthViewModel viewModel,
  ) async {
    final result = await viewModel.resetPassword();
    if (!context.mounted || result == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.messageKey.tr(args: result.messageArgs)),
        backgroundColor: result.isSuccess ? AppColors.success : AppColors.error,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyles.hint,
      filled: true,
      fillColor: AppColors.greyShade50,
      prefixIcon: Icon(prefixIcon, color: AppColors.greyShade600),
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
