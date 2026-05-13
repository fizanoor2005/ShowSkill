import 'package:flutter/material.dart';
import 'package:showskill/features/portfolio_builder_feature/widget/url_input_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

final RegExp _portfolioEmailReg = RegExp(
  r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
  caseSensitive: false,
);

bool isValidPortfolioEmail(String? value) {
  final normalized = value?.trim() ?? '';
  return normalized.isNotEmpty && _portfolioEmailReg.hasMatch(normalized);
}

String? validatePortfolioEmail(
  String? value, {
  bool allowEmpty = false,
  String fieldLabel = 'Email',
}) {
  final normalized = value?.trim() ?? '';
  if (normalized.isEmpty) {
    return allowEmpty ? null : '$fieldLabel cannot be empty';
  }

  if (!isValidPortfolioEmail(normalized)) {
    return 'Enter a valid email address';
  }

  return null;
}

void showPortfolioContactSnackBar(
  BuildContext context,
  String message, {
  Color? backgroundColor,
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) {
    return;
  }

  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
    ),
  );
}

Future<String?> showPortfolioEmailInputDialog(
  BuildContext context, {
  required String title,
  String label = 'Contact Email',
  String? initialValue,
  String hintText = 'owner@example.com',
  bool allowEmpty = true,
}) {
  return showPortfolioUrlInputDialog(
    context,
    title: title,
    label: label,
    initialValue: initialValue,
    hintText: hintText,
    allowEmpty: allowEmpty,
    helperText:
        'Enter the email address that should receive contact form messages.',
    keyboardType: TextInputType.emailAddress,
    icon: Icons.alternate_email_rounded,
    saveButtonText: 'Save Email',
    validator: (value) => validatePortfolioEmail(
      value,
      allowEmpty: allowEmpty,
      fieldLabel: label,
    ),
  );
}

Future<bool> launchPortfolioContactEmail(
  BuildContext context, {
  required String recipientEmail,
  required String senderName,
  required String senderEmail,
  String? senderPhone,
  String? subject,
  required String message,
}) async {
  final normalizedRecipient = recipientEmail.trim();
  final normalizedName = senderName.trim();
  final normalizedSenderEmail = senderEmail.trim();
  final normalizedPhone = senderPhone?.trim() ?? '';
  final normalizedMessage = message.trim();

  if (!isValidPortfolioEmail(normalizedRecipient)) {
    showPortfolioContactSnackBar(
      context,
      'This portfolio does not have a valid contact email yet.',
      backgroundColor: Colors.red,
    );
    return false;
  }

  if (normalizedName.isEmpty) {
    showPortfolioContactSnackBar(
      context,
      'Please enter your name.',
      backgroundColor: Colors.red,
    );
    return false;
  }

  if (!isValidPortfolioEmail(normalizedSenderEmail)) {
    showPortfolioContactSnackBar(
      context,
      'Please enter a valid email address.',
      backgroundColor: Colors.red,
    );
    return false;
  }

  if (normalizedMessage.isEmpty) {
    showPortfolioContactSnackBar(
      context,
      'Please enter your message.',
      backgroundColor: Colors.red,
    );
    return false;
  }

  final emailSubject = (subject?.trim().isNotEmpty ?? false)
      ? subject!.trim()
      : 'New portfolio inquiry from $normalizedName';

  final bodyLines = <String>[
    'Name: $normalizedName',
    'Email: $normalizedSenderEmail',
    if (normalizedPhone.isNotEmpty) 'Phone: $normalizedPhone',
    '',
    'Message:',
    normalizedMessage,
  ];

  final emailUri = Uri(
    scheme: 'mailto',
    path: normalizedRecipient,
    queryParameters: {
      'subject': emailSubject,
      'body': bodyLines.join('\n'),
    },
  );

  final launched = await launchUrl(emailUri);
  if (!launched) {
    showPortfolioContactSnackBar(
      context,
      'Unable to open the mail app on this device.',
      backgroundColor: Colors.red,
    );
    return false;
  }

  showPortfolioContactSnackBar(context, 'Opening your mail app...');
  return true;
}
