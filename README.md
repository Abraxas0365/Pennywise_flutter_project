
Pennywise Flutter - Full Project Skeleton
=========================================

This repository is a generated Flutter project skeleton for Pennywise, a personal expense tracker converted from a React application. It includes Firebase Authentication (recommended), Firestore integration, Riverpod state management, charts, and a Clerk-like profile management UI.

What is included:
- Cross-platform Flutter project (Android / iOS / Web)
- Firebase (Auth + Firestore) integration (wiring code)
- Screens: Landing, Auth, Dashboard, Transactions, Budgets, Marketplace, Account Modal
- Transaction drawer (bottom sheet) to add transactions
- Budget sheet to manage budgets
- Charts ready to be implemented with fl_chart
- Assets folder ready for images/icons (copy from your React zip into assets/images/)

Important setup steps:
1. Install Flutter (https://flutter.dev) and ensure it's on your PATH.
2. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
3. Run `flutterfire configure` in project root to generate `lib/firebase_options.dart` and configure Firebase for Android/iOS/Web.
4. Add `google-services.json` to `android/app/` and `GoogleService-Info.plist` to `ios/Runner/` for mobile.
5. Run `flutter pub get`.
6. Run on web: `flutter run -d chrome` or mobile: `flutter run`.

Clerk note:
- This project uses Firebase Auth for native-friendly authentication. It includes a Clerk-like profile modal for updating display name, password (requires reauth), sign-out and delete account actions.
- If you still want Clerk for web-only features, consider embedding Clerk web pages in a WebView, but Firebase Auth is recommended for full native support.

Files & structure:
See lib/ for all code. Copy required assets from your React ZIP into `assets/images/` and list them in `pubspec.yaml` (already included).

If you want, I can:
- Copy image assets directly from your uploaded React zip into this project now.
- Generate a downloadable ZIP of this project (ready to `flutter pub get`).

To get the downloadable ZIP, run the next step: request the ZIP and I'll provide it.
