import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:showskill/core/utils/app_colors.dart';
import 'package:showskill/core/utils/app_text_styles.dart';
import 'package:showskill/core/utils/app_dimensions.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String email;
  
  const EmailVerificationScreen({
    super.key,
    required this.email,
  });

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final _supabaseService = SupabaseService();
  bool _isResending = false;
  DateTime? _lastResendTime;
  int _resendCooldown = 60; // 60 seconds cooldown

  @override
  void initState() {
    super.initState();
    
    // Check if already logged in
    _checkIfAlreadyLoggedIn();
    
    // Listen for auth state changes (when user clicks verification link)
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      if (!mounted) return;
      
      final event = data.event;
      final session = data.session;
      
      debugPrint('EmailVerificationScreen - Auth event: $event');
      
      if (event == AuthChangeEvent.signedIn && session != null) {
        debugPrint('User verified and signed in, navigating to home');
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            context.go('/');
          }
        });
      }
    });
    
    // Update UI every second to show countdown
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted && !_canResend()) {
        setState(() {}); // Refresh to update countdown
      }
      return mounted;
    });
  }
  
  Future<void> _checkIfAlreadyLoggedIn() async {
    final session = Supabase.instance.client.auth.currentSession;
    if (session != null && mounted) {
      debugPrint('User already logged in, navigating to home');
      context.go('/');
    }
  }

  bool _canResend() {
    if (_lastResendTime == null) return true;
    final difference = DateTime.now().difference(_lastResendTime!);
    return difference.inSeconds >= _resendCooldown;
  }

  int _getRemainingCooldown() {
    if (_lastResendTime == null) return 0;
    final difference = DateTime.now().difference(_lastResendTime!);
    final remaining = _resendCooldown - difference.inSeconds;
    return remaining > 0 ? remaining : 0;
  }

  Future<void> _resendEmail() async {
    if (!_canResend()) {
      final remaining = _getRemainingCooldown();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please wait $remaining seconds before resending'),
            backgroundColor: AppColors.warning,
          ),
        );
      }
      return;
    }

    setState(() => _isResending = true);
    
    try {
      await _supabaseService.resendVerificationEmail(widget.email);
      
      setState(() {
        _lastResendTime = DateTime.now();
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Verification email sent successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = 'Failed to resend email';
        
        // Check for rate limit error
        if (e.toString().contains('429') || e.toString().toLowerCase().contains('rate limit')) {
          errorMessage = 'Too many requests. Please wait a few minutes before trying again.';
          // Increase cooldown for rate limit
          _resendCooldown = 300; // 5 minutes
          setState(() {
            _lastResendTime = DateTime.now();
          });
        } else {
          errorMessage = 'Failed to resend email: ${e.toString()}';
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.error,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isResending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    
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
                
                // Email Icon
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
                
                // Title
                Text(
                  'Verify Your Email',
                  style: AppTextStyles.heading1,
                  textAlign: TextAlign.center,
                ),
                
                SizedBox(height: AppDimensions.spaceMedium),
                
                // Description
                Text(
                  'We have sent a verification link to',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                
                SizedBox(height: AppDimensions.spaceSmall),
                
                Text(
                  widget.email,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                SizedBox(height: AppDimensions.spaceLarge),
                
                // Instructions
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
                          Icon(Icons.info_outline, color: AppColors.primary, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Next Steps:',
                            style: AppTextStyles.label.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppDimensions.spaceSmall),
                      _buildStep('1', 'Check your email inbox'),
                      _buildStep('2', 'Click the verification link'),
                      _buildStep('3', 'Return here to login'),
                    ],
                  ),
                ),
                
                SizedBox(height: AppDimensions.spaceXLarge),
                
                // Resend Email Button
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeightMedium,
                  child: OutlinedButton.icon(
                    onPressed: (_isResending || !_canResend()) ? null : _resendEmail,
                    icon: _isResending
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                            ),
                          )
                        : Icon(Icons.refresh, color: _canResend() ? AppColors.primary : Colors.grey),
                    label: Text(
                      _isResending 
                          ? 'Sending...' 
                          : !_canResend() 
                              ? 'Resend in ${_getRemainingCooldown()}s' 
                              : 'Resend Verification Email',
                      style: AppTextStyles.button.copyWith(
                        color: _canResend() ? AppColors.primary : Colors.grey,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.primary, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                      ),
                    ),
                  ),
                ),
                
                SizedBox(height: AppDimensions.spaceMedium),

                // Open Mail App quick action
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeightMedium,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      // Try to open the default mail app; fallback to showing a message
                      const url = 'mailto:';
                      try {
                        // Using url_launcher would be ideal; keep simple fallback to show a snackbar for now
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Open your mail app and check inbox/spam.')),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Unable to open mail app. Please check your email manually.')),
                        );
                      }
                    },
                    icon: Icon(Icons.mail_outline, color: Colors.white),
                    label: Text('Open Mail App', style: AppTextStyles.button.copyWith(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                
                SizedBox(height: AppDimensions.spaceMedium),
                
                // Back to Login Button
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.buttonHeightMedium,
                  child: ElevatedButton(
                    onPressed: () => context.go('/login'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Back to Login',
                      style: AppTextStyles.button,
                    ),
                  ),
                ),
                
                SizedBox(height: AppDimensions.spaceLarge),
                
                // Help Text
                Text(
                  "Didn't receive the email? Check your spam folder",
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
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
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
