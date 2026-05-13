# 🔄 Refactoring Guide - Provider & Utils Migration

## Overview
Your ShowSkill project has been refactored to use **Provider** for state management and **Utils** for all constants (colors, text styles, strings, dimensions, assets).

## ✅ What's Been Done

### 1. **Created Utils Files**
All hardcoded values moved to centralized utility files:

#### 📁 `lib/core/utils/`
- **`app_colors.dart`** - All colors centralized
  ```dart
  AppColors.primary          // Color(0xffFF6500)
  AppColors.background       // Colors.white
  AppColors.textPrimary      // Colors.black
  AppColors.success          // Colors.green
  AppColors.error            // Colors.red
  ```

- **`app_text_styles.dart`** - All text styles using Google Fonts
  ```dart
  AppTextStyles.heading1     // 32px, bold, primary
  AppTextStyles.bodyLarge    // 16px, normal
  AppTextStyles.button       // 16px, w600, white
  AppTextStyles.label        // 14px, w500
  ```

- **`app_strings.dart`** - All hardcoded strings
  ```dart
  AppStrings.appName
  AppStrings.welcomeBack
  AppStrings.login
  AppStrings.signup
  ```

- **`app_dimensions.dart`** - All sizing values
  ```dart
  AppDimensions.paddingMedium       // 16.0
  AppDimensions.radiusLarge         // 12.0
  AppDimensions.buttonHeightMedium  // 50.0
  ```

- **`app_assets.dart`** - All asset paths
  ```dart
  AppAssets.logo
  AppAssets.template(1)  // Returns cv1.png path
  ```

- **`app_utils.dart`** - Single import for all utils
  ```dart
  import 'package:showskill/core/utils/app_utils.dart';
  // Now you have access to all utils!
  ```

### 2. **Created Provider Classes**
State management with ChangeNotifier:

#### 📁 `lib/core/providers/`
- **`auth_provider.dart`** - Manages auth state
  - Form controllers (email, password, name)
  - Password visibility toggles
  - Form validation
  - Loading states
  
- **`homepage_provider.dart`** - Manages homepage state
  - Page controller
  - Current page tracking
  - Navigation methods (nextPage, prevPage)
  
- **`providers.dart`** - Single import for all providers
  ```dart
  import 'package:showskill/core/providers/providers.dart';
  ```

### 3. **Refactored Files**

#### ✅ Updated Files:
1. **`lib/homepage.dart`**
   - ✅ Converted from StatefulWidget to Stateless with Provider
   - ✅ Replaced all hardcoded colors with AppColors
   - ✅ Replaced all asset paths with AppAssets
   - ✅ Replaced setState with Provider

2. **`lib/features/auth/view/login_screen.dart`**
   - ✅ Converted to Stateless with Provider
   - ✅ All colors → AppColors
   - ✅ All text styles → AppTextStyles
   - ✅ All strings → translations with .tr()
   - ✅ All dimensions → AppDimensions
   - ✅ Password toggle uses Provider

3. **`lib/core/controller/resume_controller.dart`**
   - ✅ Added go_router import
   - ✅ Updated Navigator.pop to context.pop

## 📖 How to Use

### Using Utils Constants

**Before:**
```dart
Container(
  color: Color(0xffFF6500),
  padding: EdgeInsets.all(16),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Text(
    'Login',
    style: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  ),
)
```

**After:**
```dart
import 'package:showskill/core/utils/app_utils.dart';

Container(
  color: AppColors.primary,
  padding: EdgeInsets.all(AppDimensions.paddingMedium),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
  ),
  child: Text(
    'login'.tr(),
    style: AppTextStyles.button,
  ),
)
```

### Using Provider

**Before (StatefulWidget):**
```dart
class MyScreen extends StatefulWidget {
  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  bool _isVisible = false;

  void toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: toggleVisibility,
      icon: Icon(_isVisible ? Icons.visibility : Icons.visibility_off),
    );
  }
}
```

**After (Provider):**
```dart
import 'package:provider/provider.dart';
import 'package:showskill/core/providers/auth_provider.dart';

class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return IconButton(
            onPressed: authProvider.togglePasswordVisibility,
            icon: Icon(
              authProvider.obscurePassword 
                ? Icons.visibility_off 
                : Icons.visibility
            ),
          );
        },
      ),
    );
  }
}
```

## 🔧 Remaining Tasks

Files that still need refactoring:

### High Priority
1. **`lib/features/auth/view/signup_screen.dart`** - Convert to Provider
2. **`lib/features/portfolio_builder_feature/porifolio_screen.dart`** - Convert setState to Provider
3. **`lib/features/portfolio_builder_feature/header/home_screen.dart`** - Update colors & setState

### Medium Priority
4. **`lib/features/portfolio_builder_feature/experience/fizaexperience.dart`** - Convert to Provider
5. **`lib/features/portfolio_builder_feature/header/fizaheader.dart`** - Update setState
6. **`lib/features/portfolio_builder_feature/header/kabeerheader.dart`** - Update setState
7. **`lib/features/portfolio_builder_feature/skills/kabeerskills.dart`** - Update initState
8. **`lib/features/portfolio_builder_feature/skills/fizaskills.dart`** - Update initState

### Low Priority  
9. **`lib/features/portfolio_builder_feature/portfolio.dart`** - Update initState
10. **`lib/features/portfolio_builder_feature/kabeerportfolio.dart`** - Update initState
11. **`lib/features/portfolio_builder_feature/cvtojson.dart`** - Update setState
12. **`lib/features/portfolio_builder_feature/work/work_screen.dart`** - Update initState

## 📋 Step-by-Step Migration Guide

### For Each File:

1. **Create Provider (if needed)**
   ```dart
   class MyFeatureProvider extends ChangeNotifier {
     bool _isLoading = false;
     bool get isLoading => _isLoading;
     
     void setLoading(bool value) {
       _isLoading = value;
       notifyListeners();
     }
   }
   ```

2. **Update Imports**
   ```dart
   import 'package:provider/provider.dart';
   import 'package:showskill/core/utils/app_utils.dart';
   import 'package:showskill/core/providers/providers.dart';
   ```

3. **Convert Widget**
   ```dart
   // From StatefulWidget to StatelessWidget
   class MyScreen extends StatelessWidget {
     @override
     Widget build(BuildContext context) {
       return ChangeNotifierProvider(
         create: (_) => MyProvider(),
         child: Consumer<MyProvider>(
           builder: (context, provider, child) {
             // Use provider instead of setState
             return YourWidget();
           },
         ),
       );
     }
   }
   ```

4. **Replace Hardcoded Values**
   - Colors → `AppColors.xxx`
   - Strings → `AppStrings.xxx` or `'key'.tr()`
   - Dimensions → `AppDimensions.xxx`
   - Assets → `AppAssets.xxx`
   - Text Styles → `AppTextStyles.xxx`

5. **Update State Management**
   - `setState(() => value = x)` → `provider.setValue(x)`
   - `_variable` → `provider.variable`
   - `initState()` → Provider's constructor or create method

## 🎯 Benefits

✅ **Centralized Constants** - Change once, update everywhere
✅ **Better State Management** - No setState spaghetti code
✅ **Easier Theming** - Update colors in one file
✅ **Improved Testability** - Providers are easily testable
✅ **Cleaner Code** - Separation of concerns
✅ **Type Safety** - Constants prevent typos
✅ **Scalability** - Easy to add new features

## 🚀 Quick Commands

### Add a new color:
```dart
// In app_colors.dart
static const Color newColor = Color(0xFFXXXXXX);
```

### Add a new text style:
```dart
// In app_text_styles.dart
static TextStyle newStyle = GoogleFonts.poppins(
  fontSize: 18,
  color: AppColors.primary,
);
```

### Create a new provider:
```dart
// In lib/core/providers/my_provider.dart
class MyProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  
  void increment() {
    _count++;
    notifyListeners();
  }
}
```

## 📞 Need Help?

Check these files for examples:
- Utils usage: `lib/homepage.dart`
- Provider usage: `lib/features/auth/view/login_screen.dart`
- Provider creation: `lib/core/providers/auth_provider.dart`
