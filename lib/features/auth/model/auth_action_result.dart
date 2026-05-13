import 'package:flutter/foundation.dart';

enum AuthNavigationTarget { none, home, emailVerification, login }

@immutable
class AuthActionResult {
  const AuthActionResult({
    required this.isSuccess,
    required this.messageKey,
    this.messageArgs = const <String>[],
    this.fallbackMessage,
    this.navigationTarget = AuthNavigationTarget.none,
    this.email,
  });

  final bool isSuccess;
  final String messageKey;
  final List<String> messageArgs;
  final String? fallbackMessage;
  final AuthNavigationTarget navigationTarget;
  final String? email;

  factory AuthActionResult.success({
    required String messageKey,
    List<String> messageArgs = const <String>[],
    AuthNavigationTarget navigationTarget = AuthNavigationTarget.none,
    String? email,
  }) {
    return AuthActionResult(
      isSuccess: true,
      messageKey: messageKey,
      messageArgs: messageArgs,
      navigationTarget: navigationTarget,
      email: email,
    );
  }

  factory AuthActionResult.failure({
    required String messageKey,
    List<String> messageArgs = const <String>[],
    String? fallbackMessage,
    AuthNavigationTarget navigationTarget = AuthNavigationTarget.none,
    String? email,
  }) {
    return AuthActionResult(
      isSuccess: false,
      messageKey: messageKey,
      messageArgs: messageArgs,
      fallbackMessage: fallbackMessage,
      navigationTarget: navigationTarget,
      email: email,
    );
  }
}
