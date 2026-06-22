# Campus Times — Setup Guide

## Project Structure

```
campus_times/
├── index.html              ← Responsive website (open directly in browser)
└── flutter/                ← Android & iOS app
    ├── pubspec.yaml
    └── lib/
        ├── main.dart                      ← App entry point + bottom nav shell
        ├── theme.dart                     ← Colors, typography, theme
        ├── models/
        │   ├── article.dart               ← Article data model
        │   └── data.dart                  ← Sample articles + events
        ├── screens/
        │   ├── home_screen.dart           ← Main feed (lead + rows + events)
        │   ├── article_screen.dart        ← Full article view with drop-cap
        │   └── other_screens.dart         ← Search, Saved, Profile
        └── widgets/
            └/widgets.dart                ← Shared UI components
```

---

## Website

Open `index.html` directly in any browser — no build step needed.

**To deploy:**
- Upload `index.html` to any static hosting: Netlify, Vercel, GitHub Pages, or Firebase Hosting.
- For Firebase: `firebase init hosting` → place `index.html` in the `public/` folder → `firebase deploy`

---

## Flutter App (Android & iOS)

### Prerequisites
- Flutter SDK 3.x — https://flutter.dev/docs/get-started/install
- Android Studio with Android SDK (for Android builds)
- Xcode 15+ (for iOS builds, macOS only)

### First-time setup

```bash
cd flutter/
flutter pub get
```

### Run on Android emulator or device

```bash
flutter run
```

### Build a release APK (Android)

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Build App Bundle for Google Play Store

```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### Build for iOS

```bash
flutter build ios --release
# Then open ios/Runner.xcworkspace in Xcode to archive & distribute
```

---

## Firebase Integration (Recommended next step)

Replace sample data in `lib/models/data.dart` with live Firestore data:

1. Create a Firebase project at https://console.firebase.google.com
2. Add an Android app (package: `com.umma.campus_times`)
3. Add an iOS app (bundle ID: `com.umma.campusTimes`)
4. Download `google-services.json` → place in `android/app/`
5. Download `GoogleService-Info.plist` → place in `ios/Runner/`
6. Add to `pubspec.yaml`:
   ```yaml
   firebase_core: ^2.24.0
   cloud_firestore: ^4.14.0
   firebase_auth: ^4.16.0
   firebase_messaging: ^14.7.9
   ```
7. Replace `sampleArticles` list with a Firestore stream

---

## App ID & Name

- Android package: `com.umma.campus_times`
  - Set in `android/app/build.gradle` → `applicationId`
- iOS bundle ID: `com.umma.campusTimes`
  - Set in Xcode → Runner → Signing & Capabilities

---

## Customisation

| What to change | Where |
|---|---|
| App colours | `lib/theme.dart` → `AppColors` |
| Fonts | `lib/theme.dart` → `buildAppTheme()` (uses Google Fonts) |
| Articles / content | `lib/models/data.dart` → `sampleArticles` |
| Navigation sections | `lib/models/data.dart` → `navSections` |
| Breaking banner text | `lib/screens/home_screen.dart` → `_buildBreakingBanner()` |

---

## Design System

The app follows the New York Times visual language:
- **Masthead**: Playfair Display serif, centered, clean
- **Body text**: Lora serif for readability
- **UI chrome**: Inter sans-serif
- **Accent**: `#8B0000` (dark red) for eyebrow labels and breaking tags
- **Black rule lines**: section dividers mirror the NYT broadsheet aesthetic
- **Drop caps**: first letter of each article body is enlarged (Playfair Display 64px)
