import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:showskill/core/router/app_routes.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/core/utils/app_dimensions.dart';
import 'package:showskill/core/utils/app_text_styles.dart';
import 'package:showskill/features/auth/model/auth_action_result.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';
import 'package:showskill/features/auth/view_model/email_verification_view_model.dart';
import 'package:url_launcher/url_launcher.dart';

class EmailVerificationScreen extends StatelessWidget {
  const EmailVerificationScreen({
    super.key,
    required this.email,
  });

  final String email;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<EmailVerificationViewModel>(
      create: (context) => EmailVerificationViewModel(
        email: email,
        authRepository: context.read<AuthRepository>(),
        supabaseService: context.read<SupabaseService>(),
      ),
      child: _EmailVerificationView(email: email),
    );
  }
}

class _EmailVerificationView extends StatelessWidget {
  const _EmailVerificationView({
    required this.email,
  });

  final String email;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<EmailVerificationViewModel>();
    final size = MediaQuery.of(context).size;

    if (viewModel.consumeHomeNavigation()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go(AppRoutes.home);
        }
      });
    }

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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: size.height * 0.1),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primaryVeryLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.email_outlined,
                    size: 50,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXLarge),
                Text(
                  'verify_your_email'.tr(),
                  style: AppTextStyles.heading1,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppDimensions.spaceMedium),
                Text(
                  'we_have_sent_a_verification_link_to'.tr(),
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppDimensions.spaceSmall),
                Text(
                  email,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppDimensions.spaceLarge),
                Container(
                  padding: EdgeInsets.all(AppDimensions.paddingMedium),
                  decoration: BoxDecoration(
                    color: AppColors.greyShade50,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                    border: Border.all(color: AppColors.greyLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline,
                              color: AppColors.primary, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'next_steps'.tr(),
                            style: AppTextStyles.label.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppDimensions.spaceSmall),
                      _buildStep('1', 'check_email_inbox'.tr()),
                      _buildStep('2', 'click_verification_link'.tr()),
                      _buildStep('3', 'return_here_to_login'.tr()),
                    ],
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXLarge),
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeightMedium,
                  child: OutlinedButton.icon(
                    onPressed: (viewModel.isResending || !viewModel.canResend)
                        ? null
                        : () => _handleResend(context, viewModel),
                    icon: viewModel.isResending
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.primary,
                              ),
                            ),
                          )
                        : Icon(
                            Icons.refresh,
                            color: viewModel.canResend
                                ? AppColors.primary
                                : Colors.grey,
                          ),
                    label: Text(
                      viewModel.isResending
                          ? 'sending'.tr()
                          : viewModel.canResend
                              ? 'resend_verification_email'.tr()
                              : 'resend_in_seconds'.tr(args: [
                                  viewModel.remainingCooldownSeconds.toString(),
                                ]),
                      style: AppTextStyles.button.copyWith(
                        color:
                            viewModel.canResend ? AppColors.primary : Colors.grey,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.primary, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusLarge,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppDimensions.spaceMedium),
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeightMedium,
                  child: ElevatedButton.icon(
                    onPressed: () => _openMailApp(context),
                    icon: const Icon(Icons.mail_outline, color: Colors.white),
                    label: Text(
                      'open_mail_app'.tr(),
                      style: AppTextStyles.button.copyWith(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusLarge,
                        ),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                SizedBox(height: AppDimensions.spaceMedium),
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeightMedium,
                  child: ElevatedButton(
                    onPressed: () => _returnToLogin(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusLarge,
                        ),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'back_to_login'.tr(),
                      style: AppTextStyles.button,
                    ),
                  ),
                ),
                SizedBox(height: AppDimensions.spaceLarge),
                Text(
                  'check_spam_folder'.tr(),
                  style: AppTextStyles.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _returnToLogin(BuildContext context) async {
    await context.read<AuthRepository>().clearSession();
    if (!context.mounted) {
      return;
    }

    context.go(AppRoutes.login);
  }

  Future<void> _handleResend(
    BuildContext context,
    EmailVerificationViewModel viewModel,
  ) async {
    final result = await viewModel.resendVerificationEmail();
    if (!context.mounted) {
      return;
    }

    _showResult(context, result);
  }

  Future<void> _openMailApp(BuildContext context) async {
    final opened = await launchUrl(
      Uri(scheme: 'mailto'),
      mode: LaunchMode.externalApplication,
    );

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          opened ? 'open_mail_app_hint'.tr() : 'unable_to_open_mail_app'.tr(),
        ),
        backgroundColor: opened ? AppColors.success : AppColors.warning,
      ),
    );
  }

  void _showResult(BuildContext context, AuthActionResult result) {
    final translated = result.messageKey.tr(args: result.messageArgs);
    final message =
        translated != result.messageKey ? translated : result.fallbackMessage ?? result.messageKey;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            result.isSuccess ? AppColors.success : AppColors.error,
        duration: const Duration(seconds: 5),
      ),
    );
  }

  Widget _buildStep(String number, String text) {
    return Padding(
      padding: EdgeInsets.only(top: AppDimensions.spaceSmall),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
