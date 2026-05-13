# ShowSkill - Authentication & Localization Guide

## 🎯 Features Implemented

### 1. Professional Authentication UI
- **Login Screen** - Clean, modern design with:
  - Email/Password fields with validation
  - Password visibility toggle
  - "Forgot Password" option
  - Google Sign-In integration ready
  - Direct link to Sign Up
  
- **Signup Screen** - Complete registration flow with:
  - Full name, email, password fields
  - Password confirmation with matching validation
  - Terms & Conditions acceptance
  - Google Sign-In option
  - Direct link to Login

### 2. Go Router Navigation
- Declarative routing with go_router
- Named routes for easy navigation
- Deep linking support ready
- Type-safe navigation

### 3. Multi-Language Support
- English (en)
- Urdu (ur)
- Easy to add more languages

## 📱 How to Use

### Navigate to Login/Signup
From anywhere in your app:
```dart
// Go to login
context.go('/login');

// Go to signup  
context.go('/signup');

// Go back to home
context.go('/');
```

### Change Language Programmatically
```dart
import 'package:easy_localization/easy_localization.dart';

// Switch to Urdu
context.setLocale(Locale('ur'));

// Switch to English
context.setLocale(Locale('en'));

// Get current language
String currentLang = context.locale.languageCode;
```

### Use Translations in Your Widgets
```dart
import 'package:easy_localization/easy_localization.dart';

Text('welcome'.tr())  // Shows: "Welcome" or "خوش آمدید"
Text('login'.tr())    // Shows: "Login" or "لاگ ان"
```

### Add Language Switcher to AppBar
```dart
import 'package:showskill/core/widgets/language_switcher.dart';

AppBar(
  title: Text('app_name'.tr()),
  actions: [
    LanguageSwitcher(),  // Dropdown to switch language
  ],
)
```

## 🔧 Adding New Translations

### 1. Edit translation files:
**English** (`assets/translations/en.json`):
```json
{
  "your_key": "Your English Text"
}
```

**Urdu** (`assets/translations/ur.json`):
```json
{
  "your_key": "آپ کا اردو متن"
}
```

### 2. Use in code:
```dart
Text('your_key'.tr())
```

## 🎨 UI Theme
- **Primary Color**: Orange (#FF6500)
- **Font**: Google Fonts - Poppins
- **Design Style**: Modern, Clean, Professional
- **Responsive**: Works on all screen sizes

## 📝 Form Validation Examples

### Email Validation
```dart
validator: (value) {
  if (value == null || value.isEmpty) {
    return 'please_enter_email'.tr();
  }
  if (!value.contains('@')) {
    return 'please_enter_valid_email'.tr();
  }
  return null;
}
```

### Password Validation
```dart
validator: (value) {
  if (value == null || value.isEmpty) {
    return 'please_enter_password'.tr();
  }
  if (value.length < 6) {
    return 'password_min_length'.tr();
  }
  return null;
}
```

## 🚀 Next Steps for Backend Integration

### 1. Firebase Authentication
```dart
import 'package:firebase_auth/firebase_auth.dart';

// In your login screen
final auth = FirebaseAuth.instance;
try {
  await auth.signInWithEmailAndPassword(
    email: _emailController.text,
    password: _passwordController.text,
  );
  context.go('/');  // Navigate to home
} catch (e) {
  // Show error
}
```

### 2. Supabase Authentication
```dart
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;
try {
  await supabase.auth.signInWithPassword(
    email: _emailController.text,
    password: _passwordController.text,
  );
  context.go('/');
} catch (e) {
  // Show error
}
```

## 📂 Project Structure
```
lib/
├── main.dart                          # App entry with routing & localization
├── homepage.dart                      # Home page with login/signup buttons
├── core/
│   ├── router/
│   │   └── app_router.dart           # Go Router configuration
│   └── widgets/
│       └── language_switcher.dart    # Language dropdown widget
└── features/
    └── auth/
        └── view/
            ├── login_screen.dart     # Login UI
            └── signup_screen.dart    # Signup UI

assets/
└── translations/
    ├── en.json                       # English translations
    └── ur.json                       # Urdu translations
```

## 🔑 Available Translation Keys
- app_name
- welcome, welcome_back
- login, signup
- email, password, confirm_password, full_name
- forgot_password
- dont_have_account, already_have_account
- login_to_continue, signup_to_get_started
- enter_email, enter_password, enter_name, confirm_your_password
- please_enter_email, please_enter_valid_email
- please_enter_password, password_min_length
- please_enter_name, please_confirm_password
- passwords_dont_match
- i_agree_to, terms_conditions
- please_accept_terms
- login_successful, account_created
- continue_with_google
- or
- home, profile, settings, logout

## 💡 Tips
1. Always use `.tr()` for any user-facing text
2. Keep translation keys descriptive and organized
3. Test both languages before releasing
4. Use context.go() for navigation instead of Navigator
5. Validate forms before submitting
6. Show loading indicators during authentication

## 🐛 Troubleshooting

### If translations don't show:
1. Make sure translation files are in `assets/translations/`
2. Check pubspec.yaml includes the assets path
3. Run `flutter pub get`
4. Hot restart the app (not just hot reload)

### If navigation doesn't work:
1. Ensure go_router is installed
2. Check app_router.dart has the route defined
3. Use `context.go()` or `context.push()` not Navigator

### If forms don't validate:
1. Check _formKey is initialized
2. Call `_formKey.currentState!.validate()` before submit
3. Ensure validators return null for success, String for error
