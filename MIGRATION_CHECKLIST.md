# Quick Migration Checklist

## ✅ Completed
- [x] Created Utils files (colors, text styles, strings, dimensions, assets)
- [x] Created Provider classes (AuthProvider, HomepageProvider)
- [x] Updated `lib/homepage.dart` - **DONE**
- [x] Updated `lib/features/auth/view/login_screen.dart` - **DONE**
- [x] Updated `lib/core/controller/resume_controller.dart` - **DONE**

## 📝 Next Files to Update

### 🔴 **URGENT** - Auth Screens
- [ ] `lib/features/auth/view/signup_screen.dart`
  - Convert to StatelessWidget with AuthProvider
  - Replace all Colors with AppColors
  - Replace all GoogleFonts with AppTextStyles
  - Replace setState with provider.toggleConfirmPasswordVisibility

**Quick Steps:**
```dart
// 1. Add imports
import 'package:provider/provider.dart';
import 'package:showskill/core/utils/app_utils.dart';
import 'package:showskill/core/providers/auth_provider.dart';

// 2. Convert to StatelessWidget
class SignupScreen extends StatelessWidget {

// 3. Wrap with Provider
return ChangeNotifierProvider(
  create: (_) => AuthProvider(),
  child: Consumer<AuthProvider>(
    builder: (context, authProvider, child) {

// 4. Replace:
Color(0xffFF6500) → AppColors.primary
Colors.white → AppColors.white
Colors.grey[600] → AppColors.greyShade600
GoogleFonts.poppins(...) → AppTextStyles.heading1 / bodyLarge / etc
_obscurePassword → authProvider.obscurePassword
setState(() => _obscurePassword = !_obscurePassword) → authProvider.togglePasswordVisibility()
```

### 🟡 **HIGH PRIORITY** - Portfolio Screens

#### File: `lib/features/portfolio_builder_feature/porifolio_screen.dart`
Lines with setState: 1037, 1157, 1565
**Action:** Create `PortfolioProvider` and migrate setState

#### File: `lib/features/portfolio_builder_feature/header/home_screen.dart`
Lines with setState: 1145, 1235
**Action:** Create `HomeScreenProvider` and migrate

### 🟢 **MEDIUM PRIORITY** - Experience & Headers

#### `lib/features/portfolio_builder_feature/experience/fizaexperience.dart`
- Has initState (lines 38-39)
- Has setState (lines 52, 56, 93)
- **Action:** Create `ExperienceProvider`

#### `lib/features/portfolio_builder_feature/header/fizaheader.dart`
- Has setState (lines 70, 87, 101, 146, 193)
- **Action:** Create `FizaHeaderProvider`

#### `lib/features/portfolio_builder_feature/header/kabeerheader.dart`
- Has setState (lines 76, 93, 107, 152, 209)
- **Action:** Create `KabeerHeaderProvider`

### ⚪ **LOW PRIORITY** - Skills & Others

#### Skills Files:
- `lib/features/portfolio_builder_feature/skills/kabeerskills.dart` - has initState
- `lib/features/portfolio_builder_feature/skills/fizaskills.dart` - has initState

#### Portfolio Files:
- `lib/features/portfolio_builder_feature/portfolio.dart` - has initState
- `lib/features/portfolio_builder_feature/kabeerportfolio.dart` - has initState
- `lib/features/portfolio_builder_feature/cvtojson.dart` - has multiple setState
- `lib/features/portfolio_builder_feature/work/work_screen.dart` - has setState

## 🎨 Color Replacement Guide

### Common Replacements:
```dart
// Primary Colors
Color(0xffFF6500) → AppColors.primary
Color(0xffFF5F00) → AppColors.primaryLight
Color(0xFFFFD9B3) → AppColors.primaryVeryLight

// Background
Colors.white → AppColors.background
Color(0xffF9FAFB) → AppColors.backgroundGrey

// Text
Colors.black → AppColors.textPrimary
Color(0xff4A5565) → AppColors.textSecondary
Colors.grey[600] → AppColors.greyShade600

// UI Elements
Colors.grey.shade300 → AppColors.greyMedium
Colors.grey.shade200 → AppColors.greyLight
Colors.grey[50] → AppColors.greyShade50

// Status
Colors.green → AppColors.success
Colors.red → AppColors.error
```

## 📐 Dimension Replacements:
```dart
padding: 16 → AppDimensions.paddingMedium
borderRadius: 12 → AppDimensions.radiusLarge
borderRadius: 6 → AppDimensions.radiusSmall
height: 50 → AppDimensions.buttonHeightMedium
border width: 1 → AppDimensions.borderWidthThin
border width: 2 → AppDimensions.borderWidthMedium
```

## ✍️ Text Style Replacements:
```dart
GoogleFonts.poppins(fontSize: 32, fontWeight: bold, color: primary)
  → AppTextStyles.heading1

GoogleFonts.poppins(fontSize: 16, color: greyShade600)
  → AppTextStyles.subtitle

GoogleFonts.poppins(fontSize: 14, fontWeight: w500, color: black87)
  → AppTextStyles.label

GoogleFonts.poppins(fontSize: 16, fontWeight: w600, color: white)
  → AppTextStyles.button

GoogleFonts.poppins(color: grey[400])
  → AppTextStyles.hint
```

## 🔄 Provider Pattern Example

### Creating a New Provider:
```dart
// lib/core/providers/my_feature_provider.dart
import 'package:flutter/material.dart';

class MyFeatureProvider extends ChangeNotifier {
  // Private state
  bool _isLoading = false;
  int _selectedIndex = 0;
  
  // Getters
  bool get isLoading => _isLoading;
  int get selectedIndex => _selectedIndex;
  
  // Methods
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
  
  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  
  @override
  void dispose() {
    // Clean up
    super.dispose();
  }
}
```

### Using the Provider:
```dart
// In your widget
return ChangeNotifierProvider(
  create: (_) => MyFeatureProvider(),
  child: Consumer<MyFeatureProvider>(
    builder: (context, provider, child) {
      return Column(
        children: [
          if (provider.isLoading) CircularProgressIndicator(),
          ElevatedButton(
            onPressed: () => provider.setLoading(true),
            child: Text('Load'),
          ),
        ],
      );
    },
  ),
);
```

## 📦 Assets Migration

Replace hardcoded paths:
```dart
'assets/images/logo.png' → AppAssets.logo
'assets/images/templates/cv1.png' → AppAssets.cv1
'assets/images/templates/cv2.png' → AppAssets.cv2
// or
'assets/images/templates/cv$index.png' → AppAssets.template(index)
```

## 🚀 Testing After Migration

After updating each file:
1. Run `flutter pub get`
2. Check for errors: Look at Problems panel in VS Code
3. Hot reload the app
4. Test the feature works
5. Mark as complete ✅

## 💡 Pro Tips

1. **One file at a time** - Don't try to update everything at once
2. **Test frequently** - Hot reload after each change
3. **Use Find & Replace** - For common patterns like `Color(0xffFF6500)` → `AppColors.primary`
4. **Keep original code** - Comment out old code instead of deleting until tested
5. **Check imports** - Make sure to import `app_utils.dart` and Provider

## 📞 Common Issues

### Issue: "AppColors not found"
**Solution:** Add import:
```dart
import 'package:showskill/core/utils/app_utils.dart';
```

### Issue: "Provider not found"
**Solution:** Add imports:
```dart
import 'package:provider/provider.dart';
import 'package:showskill/core/providers/providers.dart';
```

### Issue: "setState called in StatelessWidget"
**Solution:** Use provider method:
```dart
// Old: setState(() => _value = x);
// New: provider.setValue(x);
```

### Issue: "The method 'tr' isn't defined"
**Solution:** Add import:
```dart
import 'package:easy_localization/easy_localization.dart';
```
