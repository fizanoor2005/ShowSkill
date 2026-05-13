# ShowSkill - تصدیق اور مقامیت کی رہنما

## 🎯 نافذ شدہ خصوصیات

### 1. پیشہ ورانہ تصدیق کا UI
- **لاگ ان اسکرین** - صاف، جدید ڈیزائن کے ساتھ:
  - ای میل/پاس ورڈ فیلڈز توثیق کے ساتھ
  - پاس ورڈ کی مرئیت ٹوگل
  - "پاس ورڈ بھول گئے" کا آپشن
  - گوگل سائن ان انٹیگریشن تیار
  - سائن اپ کا براہ راست لنک
  
- **سائن اپ اسکرین** - مکمل رجسٹریشن فلو کے ساتھ:
  - پورا نام، ای میل، پاس ورڈ فیلڈز
  - پاس ورڈ کی تصدیق میچنگ توثیق کے ساتھ
  - شرائط و ضوابط کی قبولیت
  - گوگل سائن ان آپشن
  - لاگ ان کا براہ راست لنک

### 2. Go Router نیویگیشن
- go_router کے ساتھ اعلانیہ روٹنگ
- آسان نیویگیشن کے لیے نام والے راستے
- ڈیپ لنکنگ سپورٹ تیار
- ٹائپ محفوظ نیویگیشن

### 3. کثیر لسانی معاونت
- انگریزی (en)
- اردو (ur)
- مزید زبانیں شامل کرنا آسان

## 📱 استعمال کیسے کریں

### لاگ ان/سائن اپ پر نیویگیٹ کریں
آپ کی ایپ میں کہیں سے بھی:
```dart
// لاگ ان پر جائیں
context.go('/login');

// سائن اپ پر جائیں
context.go('/signup');

// ہوم پر واپس جائیں
context.go('/');
```

### زبان کو پروگرامیٹک طور پر تبدیل کریں
```dart
import 'package:easy_localization/easy_localization.dart';

// اردو میں تبدیل کریں
context.setLocale(Locale('ur'));

// انگریزی میں تبدیل کریں
context.setLocale(Locale('en'));

// موجودہ زبان حاصل کریں
String currentLang = context.locale.languageCode;
```

### اپنے ویجٹس میں ترجمے استعمال کریں
```dart
import 'package:easy_localization/easy_localization.dart';

Text('welcome'.tr())  // دکھاتا ہے: "Welcome" یا "خوش آمدید"
Text('login'.tr())    // دکھاتا ہے: "Login" یا "لاگ ان"
```

### AppBar میں زبان سوئچر شامل کریں
```dart
import 'package:showskill/core/widgets/language_switcher.dart';

AppBar(
  title: Text('app_name'.tr()),
  actions: [
    LanguageSwitcher(),  // زبان تبدیل کرنے کے لیے ڈراپ ڈاؤن
  ],
)
```

## 🔧 نئے ترجمے شامل کرنا

### 1. ترجمہ فائلوں میں ترمیم کریں:
**انگریزی** (`assets/translations/en.json`):
```json
{
  "your_key": "Your English Text"
}
```

**اردو** (`assets/translations/ur.json`):
```json
{
  "your_key": "آپ کا اردو متن"
}
```

### 2. کوڈ میں استعمال کریں:
```dart
Text('your_key'.tr())
```

## 🎨 UI تھیم
- **بنیادی رنگ**: نارنجی (#FF6500)
- **فونٹ**: گوگل فونٹس - Poppins
- **ڈیزائن طرز**: جدید، صاف، پیشہ ورانہ
- **ریسپانسیو**: تمام اسکرین سائز پر کام کرتا ہے

## 📝 فارم کی توثیق کی مثالیں

### ای میل کی توثیق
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

### پاس ورڈ کی توثیق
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

## 🚀 بیک اینڈ انٹیگریشن کے اگلے قدم

### 1. Firebase تصدیق
```dart
import 'package:firebase_auth/firebase_auth.dart';

// آپ کی لاگ ان اسکرین میں
final auth = FirebaseAuth.instance;
try {
  await auth.signInWithEmailAndPassword(
    email: _emailController.text,
    password: _passwordController.text,
  );
  context.go('/');  // ہوم پر نیویگیٹ کریں
} catch (e) {
  // غلطی دکھائیں
}
```

## 💡 مشورے
1. کسی بھی صارف کے سامنے والے متن کے لیے ہمیشہ `.tr()` استعمال کریں
2. ترجمہ کی کلیدوں کو وضاحتی اور منظم رکھیں
3. ریلیز کرنے سے پہلے دونوں زبانوں کو جانچیں
4. Navigator کی بجائے نیویگیشن کے لیے context.go() استعمال کریں
5. جمع کرانے سے پہلے فارمز کو توثیق کریں
6. تصدیق کے دوران لوڈنگ اشارے دکھائیں

## 🐛 مسائل کا حل

### اگر ترجمے نظر نہیں آتے:
1. یقینی بنائیں کہ ترجمہ فائلیں `assets/translations/` میں ہیں
2. pubspec.yaml میں اثاثہ جات کا راستہ شامل ہے چیک کریں
3. `flutter pub get` چلائیں
4. ایپ کو ہاٹ ری اسٹارٹ کریں (صرف ہاٹ ریلوڈ نہیں)

### اگر نیویگیشن کام نہیں کرتا:
1. یقینی بنائیں کہ go_router انسٹال ہے
2. چیک کریں app_router.dart میں راستہ متعین ہے
3. Navigator کی بجائے `context.go()` یا `context.push()` استعمال کریں

### اگر فارمز توثیق نہیں کرتے:
1. چیک کریں _formKey شروع ہو گیا ہے
2. جمع کرانے سے پہلے `_formKey.currentState!.validate()` کو کال کریں
3. یقینی بنائیں کہ validators کامیابی کے لیے null واپس کرتے ہیں، غلطی کے لیے String
