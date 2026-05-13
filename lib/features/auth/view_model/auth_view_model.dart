import 'package:flutter/material.dart';
import 'package:showskill/features/auth/model/auth_action_result.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._authRepository);

  final AuthRepository _authRepository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;
  bool _isSubmitting = false;
  bool _isGoogleSubmitting = false;
  bool _isResetting = false;

  bool get obscurePassword => _obscurePassword;
  bool get obscureConfirmPassword => _obscureConfirmPassword;
  bool get acceptTerms => _acceptTerms;
  bool get isSubmitting => _isSubmitting;
  bool get isGoogleSubmitting => _isGoogleSubmitting;
  bool get isResetting => _isResetting;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  void setAcceptTerms(bool value) {
    _acceptTerms = value;
    notifyListeners();
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'please_enter_name';
    }
    return null;
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'please_enter_email';
    }

    final emailPattern = RegExp(
      r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
      caseSensitive: false,
    );
    if (!emailPattern.hasMatch(email)) {
      return 'please_enter_valid_email';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_password';
    }
    if (value.length < 6) {
      return 'password_min_length';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_confirm_password';
    }
    if (value != passwordController.text) {
      return 'passwords_dont_match';
    }
    return null;
  }

  Future<AuthActionResult?> login() async {
    if (!formKey.currentState!.validate()) {
      return null;
    }

    _isSubmitting = true;
    notifyListeners();

    final result = await _authRepository.signInWithEmail(
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    _isSubmitting = false;
    notifyListeners();
    return result;
  }

  Future<AuthActionResult?> signup() async {
    if (!formKey.currentState!.validate()) {
      return null;
    }

    if (!_acceptTerms) {
      return AuthActionResult.failure(messageKey: 'please_accept_terms');
    }

    _isSubmitting = true;
    notifyListeners();

    final result = await _authRepository.signUpWithEmail(
      email: emailController.text.trim(),
      password: passwordController.text,
      fullName: nameController.text.trim(),
    );

    _isSubmitting = false;
    notifyListeners();
    return result;
  }

  Future<AuthActionResult?> resetPassword() async {
    if (!formKey.currentState!.validate()) {
      return null;
    }

    _isResetting = true;
    notifyListeners();

    final result = await _authRepository.resetPassword(
      emailController.text.trim(),
    );

    _isResetting = false;
    notifyListeners();
    return result;
  }

  Future<AuthActionResult?> changePassword() async {
    if (!formKey.currentState!.validate()) {
      return null;
    }

    _isSubmitting = true;
    notifyListeners();

    final result = await _authRepository.updatePassword(
      passwordController.text.trim(),
    );

    _isSubmitting = false;
    notifyListeners();

    if (result.isSuccess) {
      passwordController.clear();
      confirmPasswordController.clear();
    }

    return result;
  }

  Future<AuthActionResult> signInWithGoogle() async {
    _isGoogleSubmitting = true;
    notifyListeners();

    final result = await _authRepository.signInWithGoogle();

    _isGoogleSubmitting = false;
    notifyListeners();
    return result;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
