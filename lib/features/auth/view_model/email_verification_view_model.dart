import 'dart:async';

import 'package:flutter/material.dart';
import 'package:showskill/core/services/supabase_service.dart';
import 'package:showskill/features/auth/model/auth_action_result.dart';
import 'package:showskill/features/auth/repository/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EmailVerificationViewModel extends ChangeNotifier {
  EmailVerificationViewModel({
    required this.email,
    required AuthRepository authRepository,
    required SupabaseService supabaseService,
  })  : _authRepository = authRepository,
        _supabaseService = supabaseService {
    _initialize();
  }

  final String email;
  final AuthRepository _authRepository;
  final SupabaseService _supabaseService;

  StreamSubscription<AuthState>? _authSubscription;
  Timer? _cooldownTicker;

  bool _isResending = false;
  bool _shouldNavigateHome = false;
  DateTime? _lastResendTime;
  int _resendCooldownSeconds = 60;

  bool get isResending => _isResending;

  bool get canResend {
    if (_lastResendTime == null) {
      return true;
    }

    final elapsedSeconds = DateTime.now().difference(_lastResendTime!).inSeconds;
    return elapsedSeconds >= _resendCooldownSeconds;
  }

  int get remainingCooldownSeconds {
    if (_lastResendTime == null) {
      return 0;
    }

    final elapsedSeconds = DateTime.now().difference(_lastResendTime!).inSeconds;
    final remaining = _resendCooldownSeconds - elapsedSeconds;
    return remaining > 0 ? remaining : 0;
  }

  bool consumeHomeNavigation() {
    if (!_shouldNavigateHome) {
      return false;
    }

    _shouldNavigateHome = false;
    return true;
  }

  Future<AuthActionResult> resendVerificationEmail() async {
    if (!canResend) {
      return AuthActionResult.failure(
        messageKey: 'resend_wait_seconds',
        messageArgs: <String>[remainingCooldownSeconds.toString()],
      );
    }

    _isResending = true;
    notifyListeners();

    final result = await _authRepository.resendVerificationEmail(email);

    if (result.isSuccess) {
      _lastResendTime = DateTime.now();
      _resendCooldownSeconds = 60;
    } else if (result.messageKey == 'too_many_requests_wait') {
      _lastResendTime = DateTime.now();
      _resendCooldownSeconds = 300;
    }

    _isResending = false;
    notifyListeners();
    return result;
  }

  void _initialize() {
    if (_supabaseService.hasVerifiedSession) {
      _shouldNavigateHome = true;
    }

    _authSubscription = _supabaseService.authStateChanges.listen(
      (AuthState data) {
        final event = data.event;
        final session = data.session;

        final hasVerifiedSession = session?.user.emailConfirmedAt != null;
        if (event == AuthChangeEvent.signedIn && hasVerifiedSession) {
          _shouldNavigateHome = true;
          notifyListeners();
        }
      },
    );

    _cooldownTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_lastResendTime != null && !canResend) {
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _cooldownTicker?.cancel();
    super.dispose();
  }
}
