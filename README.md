# QPSG Job Portal App

Flutter + Firebase Android/iOS job portal for QPlus Staffing Globe.

## Features
- Candidate registration/login
- Candidate profile + resume upload
- Job listing, search, filters, featured jobs
- Apply to jobs with candidate snapshot
- My applications and saved jobs
- Admin dashboard
- Post/edit/close jobs
- View applications, candidate details, resume link
- Role-based access: candidate/admin
- Premium QPSG purple-white glassmorphism UI with 3D-style motion cards

## Firebase setup
1. Create Firebase project.
2. Enable Authentication: Email/Password and Google.
3. Enable Firestore Database.
4. Enable Firebase Storage.
5. Run: `dart pub global activate flutterfire_cli`
6. Run: `flutterfire configure`
7. Replace generated `firebase_options.dart` in `lib/`.
8. Run: `flutter pub get`
9. Run Android: `flutter run`
10. Build APK: `flutter build apk --release`
11. Build App Bundle: `flutter build appbundle --release`
12. Build iOS on Mac: `flutter build ios --release`

## Firestore Collections
- users
- jobs
- applications
- saved_jobs
- notifications

## Admin access
Set user document role to `admin` in Firestore:
`users/{uid}.role = admin`
