part of 'edit_resume_section.dart';

// Custom TextInputFormatter for GPA/CGPA validation
// Allows format: X.XX where X is a single digit (0-9)
class GpaInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Allow empty string
    if (text.isEmpty) {
      return newValue;
    }

    // Allow only digits and a single decimal point
    if (!RegExp(r'^[\d\.]*$').hasMatch(text)) {
      return oldValue;
    }

    // Prevent multiple decimal points
    if (text.split('.').length > 2) {
      return oldValue;
    }

    // Check format: X.XX (single digit before decimal, max 2 after)
    if (text.contains('.')) {
      final parts = text.split('.');
      // Only one digit before decimal
      if (parts[0].length > 1) {
        return oldValue;
      }
      // Max 2 digits after decimal
      if (parts[1].length > 2) {
        return oldValue;
      }
    } else {
      // Without decimal, max 1 digit
      if (text.length > 1) {
        return oldValue;
      }
    }

    // Validate value is within range (0.0 - 5.0)
    final value = double.tryParse(text);
    if (value != null && value > 5.0) {
      return oldValue;
    }
    
    return newValue;
  }
}

Widget _fieldError(
  TextEditingController controller,
  String label,
  bool isSmallMobile,
  {int maxLines = 1}
) {
  String? msg;
  final text = controller.text.trim();
  final lower = label.toLowerCase();

  // Determine field-specific length limits
  int minLen = 3;
  int maxLen = _maxLengthFor(label, maxLines);
  if (lower.contains('email')) {
    minLen = 6;
  } else if (lower.contains('job') || lower.contains('title')) {
    minLen = 2;
  } else if (lower.contains('name')) {
    minLen = 2;
  } else if (lower.contains('summary') || lower.contains('professional')) {
    minLen = 50;
  } else if (lower.contains('description')) {
    minLen = 10;
  } else if (lower.contains('phone') ||
      lower.contains('mobile') ||
      lower.contains('number') ||
      lower.contains('contact')) {
    minLen = 7;
  } else if (lower.contains('website') || lower.contains('linkedin')) {
    minLen = 5;
  } else if (lower.contains('location')) {
    minLen = 2;
  } else if (lower.contains('skill')) {
    minLen = 2;
  } else if (lower.contains('hobby') || lower.contains('hobbies')) {
    minLen = 2;
  }

  // Improved regex patterns
  // Use Unicode letter class so non-Latin names are accepted (e.g., Urdu, Arabic)
  final nameReg = RegExp(r"^[\p{L}\s\.\-']+$", unicode: true);
  final jobReg = RegExp(r"^[\p{L}0-9\s\-&.,/()]+$", unicode: true);
  final emailReg = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  final phoneReg = RegExp(r'^[\d\s\+\-\(\)]+$');
  // Allow letters, digits, spaces, commas, hyphens, dots and underscore in locations.
  // Use a Dart-compatible pattern; `\w` in Unicode mode covers word characters (letters, digits, underscore).
  final locationReg = RegExp(r"^[\p{L}0-9\s\.\-+#/]+$", unicode: true);
  final websiteReg = RegExp(r"^(https?://)?[a-zA-Z0-9\-._~:/?#\[\]@!$&'()*+,;=%]+$");
  final linkedInReg = RegExp(r"^(https?://)?(www\.)?linkedin\.com/in/[a-zA-Z0-9\-_]+/?$|^[a-zA-Z0-9\-_]+$");
  // Allow multiline summaries and Unicode punctuation/symbols
  final summaryReg = RegExp(r'^[\p{L}0-9\s\p{P}\p{S}]+$', unicode: true);
  final skillReg = RegExp(r"^[\p{L}0-9\s\.\-+#/]+$", unicode: true);
  final hobbyReg = RegExp(r"^[\p{L}\s\-,]+$", unicode: true);
  final gpaReg = RegExp(r'^\d(\.\d{1,2})?$'); // Matches X.XX format (e.g., 3.5, 4.00)

  if (text.isNotEmpty) {
    if (lower.contains('email')) {
      if (!emailReg.hasMatch(text)) {
        msg = 'Invalid email format (example: user@domain.com)';
      }
    } else if (lower.contains('name')) {
      if (!nameReg.hasMatch(text)) {
        msg = 'Name can only contain letters, spaces, dots, hyphens, and apostrophes';
      }
    } else if (lower.contains('job') || lower.contains('title')) {
      if (!jobReg.hasMatch(text)) {
        msg = 'Job title contains invalid characters';
      }
    } else if (lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('number') ||
        lower.contains('contact')) {
      if (!phoneReg.hasMatch(text)) {
        msg = 'Phone can only contain digits, spaces, +, -, and parentheses';
      }
    } else if (lower.contains('location')) {
      if (!locationReg.hasMatch(text)) {
        msg = 'Location can only contain letters, numbers, spaces, commas, hyphens, dots, and underscores';
      }
    } else if (lower.contains('website')) {
      if (!websiteReg.hasMatch(text)) {
        msg = 'Invalid website URL format';
      }
    } else if (lower.contains('linkedin')) {
      if (!linkedInReg.hasMatch(text)) {
        msg = 'Invalid LinkedIn profile (e.g., linkedin.com/in/username)';
      }
    } else if (lower.contains('summary') || lower.contains('professional')) {
      if (!summaryReg.hasMatch(text)) {
        msg = 'Summary contains invalid special characters';
      }
    } else if (lower.contains('skill')) {
      if (!skillReg.hasMatch(text)) {
        msg = 'Skill can only contain letters, numbers, spaces, and tech symbols (., -, +, #, /)';
      }
    } else if (lower.contains('hobby') || lower.contains('hobbies')) {
      if (!hobbyReg.hasMatch(text)) {
        msg = 'Hobby can only contain letters, spaces, hyphens, and commas';
      }
    } else if (lower.contains('gpa') || lower.contains('cgpa')) {
      if (!gpaReg.hasMatch(text)) {
        msg = 'GPA must be in format: X.XX (e.g., 3.5, 4.00)';
      } else {
        final gpaValue = double.tryParse(text);
        if (gpaValue != null && (gpaValue < 0.0 || gpaValue > 5.0)) {
          msg = 'GPA must be between 0.0 and 5.0';
        }
      }
    }

    // Length checks
    if (msg == null) {
      if (text.length < minLen) {
        msg = 'Minimum $minLen characters required';
      } else if (text.length > maxLen) {
        msg = 'Maximum $maxLen characters allowed';
      }
    }
  }

  if (msg == null) return const SizedBox.shrink();
  
  return Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Text(
      msg,
      style: TextStyle(
        color: Colors.red,
        fontSize: isSmallMobile ? 11 : 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

// Shows an error when a start/end year range is invalid (start > end).
Widget _dateRangeError(
  TextEditingController startController,
  TextEditingController endController,
  bool isSmallMobile,
) {
  final startText = startController.text.trim();
  final endText = endController.text.trim();

  if (startText.isEmpty || endText.isEmpty) return const SizedBox.shrink();

  final startYear = int.tryParse(startText);
  final endYear = int.tryParse(endText);

  if (startYear == null || endYear == null) return const SizedBox.shrink();

  if (startYear > endYear) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        'Please ensure the Start Year is earlier than or equal to the End Year.',
        style: TextStyle(
          color: Colors.red,
          fontSize: isSmallMobile ? 11 : 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  return const SizedBox.shrink();
}
