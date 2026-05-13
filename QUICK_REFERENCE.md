# Quick Reference - ShowSkill Navigation & Localization

## 🔀 Navigation (Go Router)

### Basic Navigation
```dart
context.go('/login');           // Replace route
context.push('/signup');        // Push route
context.pop();                  // Go back
```

### With Parameters
```dart
// Define route
GoRoute(
  path: '/profile/:id',
  builder: (context, state) {
    final id = state.pathParameters['id'];
    return ProfileScreen(id: id);
  },
)

// Navigate
context.go('/profile/123');
```

### Named Routes
```dart
context.goNamed('login');
context.pushNamed('signup');
```

## 🌍 Localization

### Use Translation
```dart
Text('key'.tr())                           // Simple
Text('key'.tr(args: ['value']))            // With args
Text('key'.plural(count))                  // Plurals
```

### Change Language
```dart
context.setLocale(Locale('ur'));          // Urdu
context.setLocale(Locale('en'));          // English
```

### Get Current Language
```dart
context.locale.languageCode                // 'en' or 'ur'
```

## 📝 Form Validation

### Email
```dart
if (value == null || value.isEmpty) {
  return 'please_enter_email'.tr();
}
if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
  return 'please_enter_valid_email'.tr();
}
return null;
```

### Password
```dart
if (value == null || value.isEmpty) {
  return 'please_enter_password'.tr();
}
if (value.length < 6) {
  return 'password_min_length'.tr();
}
return null;
```

### Password Match
```dart
if (value != _passwordController.text) {
  return 'passwords_dont_match'.tr();
}
return null;
```

## 🎨 Common UI Patterns

### Language Switcher Button
```dart
IconButton(
  icon: Icon(Icons.language),
  onPressed: () {
    context.setLocale(
      context.locale.languageCode == 'en' 
        ? Locale('ur') 
        : Locale('en')
    );
  },
)
```

### Loading Dialog
```dart
showDialog(
  context: context,
  barrierDismissible: false,
  builder: (_) => Center(child: CircularProgressIndicator()),
);
```

### Success/Error Snackbar
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('message'.tr()),
    backgroundColor: Colors.green, // or Colors.red
  ),
);
```

## 🔐 Authentication Patterns

### Check if Logged In
```dart
bool isLoggedIn = /* your auth check */;
if (!isLoggedIn) {
  context.go('/login');
}
```

### Logout
```dart
await auth.signOut();
context.go('/');
```

### Protected Routes (Add to app_router.dart)
```dart
redirect: (context, state) {
  final isLoggedIn = /* check auth */;
  if (!isLoggedIn && state.matchedLocation != '/login') {
    return '/login';
  }
  return null;
},
```

## 📱 Responsive UI

### Screen Size
```dart
var size = MediaQuery.of(context).size;
double width = size.width;
double height = size.height;
```

### Responsive Padding
```dart
EdgeInsets.symmetric(
  horizontal: size.width * 0.05,
  vertical: size.height * 0.02,
)
```

## 🎯 Available Routes
- `/` - Homepage
- `/login` - Login Screen
- `/signup` - Signup Screen

## 📚 Translation Keys
Common keys in en.json / ur.json:
- `login`, `signup`, `email`, `password`
- `welcome`, `welcome_back`
- `please_enter_email`, `please_enter_password`
- `login_successful`, `account_created`
- `or`, `continue_with_google`

## 🔧 Adding New Features

### New Screen
1. Create screen in `lib/features/`
2. Add route in `app_router.dart`
3. Navigate using `context.go('/route')`

### New Translation
1. Add to `assets/translations/en.json`
2. Add to `assets/translations/ur.json`
3. Use with `.tr()`

## ⚡ Tips
- Use `context.go()` for main navigation
- Use `context.push()` for modal/overlay navigation
- Always validate forms before submission
- Show loading states during async operations
- Handle errors gracefully with localized messages
