# Supabase Integration Setup Guide

## ✅ Completed Files

### 1. **Supabase Service** (`lib/core/services/supabase_service.dart`)
- Handles authentication (signup, login, logout)
- Email verification management
- User session handling

### 2. **Email Verification Screen** (`lib/features/auth/view/email_verification_screen.dart`)
- Shows after successful signup
- Displays verification instructions
- Allows resending verification email
- Professional UI with step-by-step guide

### 3. **Updated Login Screen** (`lib/features/auth/view/login_screen.dart`)
- Integrated with Supabase authentication
- Email verification check
- Loading states with spinner
- Error handling

### 4. **Updated Signup Screen** (`lib/features/auth/view/signup_screen.dart`)
- Creates user account in Supabase
- Stores user data (email, password, full name)
- Redirects to email verification screen
- Loading states and error handling

### 5. **Updated Router** (`lib/core/router/app_router.dart`)
- Added email verification route
- Passes email as parameter

### 6. **Updated Main** (`lib/main.dart`)
- Initializes Supabase on app startup

---

## 🔧 Setup Instructions

### Step 1: Get Your Supabase URL

1. Go to your Supabase project dashboard: https://app.supabase.com
2. Click on your project
3. Go to **Settings** > **API**
4. Copy the **Project URL** (looks like: `https://xxxxx.supabase.co`)

### Step 2: Update Supabase Service

Open `lib/core/services/supabase_service.dart` and replace:

```dart
static const String supabaseUrl = 'YOUR_SUPABASE_URL';
```

With your actual URL:

```dart
static const String supabaseUrl = 'https://xxxxx.supabase.co';
```

**Note:** The Supabase publishable key is already configured:
```dart
static const String supabaseAnonKey = 'sb_publishable_jrvkWMo--hkxLdWtDaiQvA_ZCpRVMWu';
```

### Step 3: Enable Email Verification in Supabase

1. Go to **Authentication** > **Settings** in your Supabase dashboard
2. Under **Email Auth**, make sure:
   - ✅ **Enable Email Confirmations** is turned ON
   - Set **Confirmation URL** to match your app's deep link (optional)
3. Customize the email template if needed

### Step 4: Set up Email Templates (Optional)

1. Go to **Authentication** > **Email Templates**
2. Customize the **Confirm signup** template
3. Variables available:
   - `{{ .ConfirmationURL }}` - The verification link
   - `{{ .SiteURL }}` - Your site URL
   - `{{ .Email }}` - User's email

---

## 🚀 How It Works

### Signup Flow:

1. User fills signup form with:
   - Full Name
   - Email
   - Password
   - Confirm Password

2. On clicking "Sign Up":
   - Form validation runs
   - Terms acceptance is checked
   - Supabase creates user account
   - User data stored in `auth.users` table
   - Supabase sends verification email automatically

3. User is redirected to **Email Verification Screen**
   - Shows verification instructions
   - Displays user's email
   - Allows resending verification email
   - Has "Back to Login" button

### Login Flow:

1. User enters email and password

2. On clicking "Login":
   - Credentials are validated
   - Supabase authentication runs
   - Email verification status is checked

3. If email NOT verified:
   - Error message shown
   - Option to resend verification email
   - Can navigate to verification screen

4. If email IS verified:
   - Login successful
   - User redirected to homepage
   - Session token stored

### Email Verification:

1. User receives email from Supabase
2. Clicks verification link in email
3. Supabase confirms email
4. User can now login successfully

---

## 📱 Testing

### Test Signup:

```dart
1. Run the app
2. Navigate to /signup
3. Fill in:
   - Name: Test User
   - Email: test@example.com
   - Password: Test123456
   - Confirm Password: Test123456
4. Accept terms
5. Click "Sign Up"
6. Check verification screen appears
7. Check your email inbox
```

### Test Login (Before Verification):

```dart
1. Try to login with unverified email
2. Should see: "Please verify your email before logging in"
3. Click "Resend" to get new verification email
```

### Test Login (After Verification):

```dart
1. Click verification link in email
2. Return to app
3. Login with email and password
4. Should redirect to homepage
5. Session should persist
```

---

## 🔒 Security Features

✅ **Password Security:**
- Passwords hashed by Supabase
- Minimum 6 characters required
- Never stored in plain text

✅ **Email Verification:**
- Prevents fake accounts
- Ensures valid email addresses
- Required before login access

✅ **Session Management:**
- Secure JWT tokens
- Auto-refresh on expiry
- Stored securely by Supabase SDK

✅ **Data Protection:**
- API key is publishable (safe for client)
- RLS (Row Level Security) enforced
- HTTPS encryption

---

## 🛠️ Customization

### Change Email Verification Template:

Edit in Supabase Dashboard > Authentication > Email Templates

### Add More User Data:

Update `supabase_service.dart`:

```dart
final response = await client.auth.signUp(
  email: email,
  password: password,
  data: {
    'full_name': fullName,
    'phone': phoneNumber,  // Add more fields
    'country': country,
  },
);
```

### Customize Verification Screen:

Edit `email_verification_screen.dart` to match your branding

---

## 📊 Database Tables

Supabase automatically creates:

### `auth.users` table:
- `id` - User UUID
- `email` - User email
- `encrypted_password` - Hashed password
- `email_confirmed_at` - Verification timestamp
- `created_at` - Account creation time
- `user_metadata` - JSON with custom data (full_name, etc.)

---

## 🐛 Troubleshooting

### Issue: "Invalid Supabase URL"
**Solution:** Make sure you replaced `YOUR_SUPABASE_URL` in `supabase_service.dart`

### Issue: "Verification email not received"
**Solution:** 
- Check spam folder
- Verify email settings in Supabase dashboard
- Click "Resend" button on verification screen

### Issue: "Login fails after verification"
**Solution:**
- Clear app data and try again
- Check Supabase logs in dashboard
- Verify email was actually confirmed in Supabase dashboard

### Issue: "NetworkImageLoadException for Google icon"
**Solution:** 
- This is from the Google Sign-in button
- Replace with local asset or different icon
- Or remove social login buttons if not needed

---

## 📝 Next Steps

1. ✅ Replace `YOUR_SUPABASE_URL` in the service file
2. ✅ Run `flutter pub get`
3. ✅ Test signup flow
4. ✅ Test email verification
5. ✅ Test login flow
6. 🔄 Add more features:
   - Password reset
   - Profile management
   - Social authentication
   - Multi-factor authentication

---

## 💡 Additional Features to Add

### Password Reset:
```dart
await client.auth.resetPasswordForEmail(email);
```

### Get Current User:
```dart
final user = SupabaseService().currentUser;
if (user != null) {
  print(user.email);
  print(user.userMetadata?['full_name']);
}
```

### Sign Out:
```dart
await SupabaseService().signOut();
```

---

## ✨ Key Features Implemented

✅ User signup with Supabase
✅ Email verification required
✅ Professional verification screen
✅ Resend verification email
✅ Secure login with email check
✅ Loading states on all actions
✅ Error handling and user feedback
✅ Clean UI with AppColors/AppTextStyles
✅ Responsive design
✅ Bilingual support (English/Urdu ready)

---

**Setup Complete! Your app now has full Supabase authentication with email verification! 🎉**
