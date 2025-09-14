# SoftTouch Bamboo E‑bike MVP

A Flutter + Node.js demo app for a bamboo e‑bike rental service on a Ghana university campus. The UI follows the Figma design in `figma_design/` with an eco‑green Material 3 theme, accessibility emphasis, and a minimal local backend.

## Features
- Onboarding and registration (email-only demo) with accessibility preferences
- Home dashboard with station status and map stub
- Bike booking flow with pricing estimate and unlock code dialog
- Ride in progress screen, end ride, and feedback
- Wallet top-up (Flutterwave MoMo UI stub; simulated success)
- Ride history, leaderboard (gamification), profile/settings, static account screens
- Accessibility: text scaling, high contrast, wheelchair-friendly bike option

## Tech Stack
- Mobile: Flutter 3 (Dart), Riverpod, Dio (+ retry), Freezed/json_serializable, Hive/SharedPreferences, Material 3
- Backend: Node.js + Express with JSON storage (LowDB-style stub)
- Mapping: current release uses a placeholder map (no Google/Mapbox key required)

## Repo Layout
```
softtouch/
├─ app/                     # Flutter app
│  ├─ lib/src/core/         # providers, networking (Dio)
│  ├─ lib/src/features/     # feature modules (auth, home, booking, ride, etc.)
│  └─ pubspec.yaml
├─ backend/                 # Minimal Express server (JSON/LowDB style)
├─ figma_design/            # Exported Figma assets/reference
└─ docs/status.md           # Work log / progress notes
```

## Prerequisites
- Flutter SDK 3.22+ (Dart 3.3+)
- Node.js 18+
- Android toolchain
  - Running on Windows+WSL2: Android Studio for Windows (emulator) + Flutter in WSL2.

## Backend: Run Locally (port 4000)
Terminal A:
```bash
cd ~/softtouch/backend
npm install
npm run start
# server: http://localhost:4000
```
Notes
- Android emulator (from Android Studio) accesses host via `http://10.0.2.2:4000` (already configured in app Dio client).
- Cleartext HTTP is enabled for local dev.

## Mobile App: Run on Android
### Option 1: Windows (Android Studio) + WSL2 (Flutter)
1) Start an emulator in Android Studio (Windows)
- Welcome screen → More Actions → Virtual Device Manager → Create Device (e.g., Pixel) → choose a system image → Finish → Start.
- If `Virtual Device Manager` is missing, open `SDK Manager` and install Android Emulator + Platform‑Tools.

2) In your WSL2 shell (Ubuntu), point Flutter to the Windows ADB server and SDK:
```bash
# Tell WSL to use the ADB server started by Android Studio on Windows
export ADB_SERVER_SOCKET=tcp:127.0.0.1:5037

# Point to Windows SDK (adjust path to your Windows username)
export ANDROID_SDK_ROOT="/mnt/c/Users/<YourWindowsUser>/AppData/Local/Android/Sdk"
export PATH="$PATH:$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/emulator:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin"

flutter devices   # should list the running emulator
```

3) Run the Flutter app
```bash
cd /home/sam/Projects/softtouch/app
flutter pub get
flutter run           # or: flutter run -d <DEVICE_ID>
```

### Option 2: Native Linux host
```bash
cd /home/sam/Projects/softtouch/app
flutter pub get
flutter emulators --launch <EMULATOR_ID>
flutter run -d <EMULATOR_ID>
```

## Quick Start (two terminals)
Terminal A – backend:
```bash
cd /home/sam/Projects/softtouch/backend && npm install && npm run start
```
Terminal B – app:
```bash
cd /home/sam/Projects/softtouch/app
flutter pub get
flutter run
```

## Demo Walkthrough
1) Onboarding → enter name/email → set preferences → “Get Started” (saves demo token)
2) Home → “Book a Ride” → select station + bike → see pricing
3) “Generate Unlock Code” → code appears in a dialog → Continue to ride
4) End ride → submit feedback (optional)
5) Check History, Leaderboard, Wallet, Profile

## Configuration Notes
- Dio base URL auto‑resolves: Android emulator (`10.0.2.2:4000`), others (`localhost:4000`).
- Map is a styled placeholder per Figma (no API key required for now).
- Storage: SharedPreferences for token and basic profile; models wired for future Freezed/Hive use.

## Troubleshooting
- Emulator not detected in WSL2
  ```bash
  export ADB_SERVER_SOCKET=tcp:127.0.0.1:5037 && flutter devices
  ```
- Backend unreachable from Android emulator
  - Ensure backend is running on host port 4000.
  - App uses `http://10.0.2.2:4000` on Android; verify your emulator is running.
- Hot reload doesn’t reflect changes
  - Use hot restart (capital `R`) or full `flutter clean && flutter run`.
- Port already in use
  - Stop any previous backend instance using 4000, or change the port and update the Dio client.

## Scripts / Commands Cheat‑sheet
```bash
# Backend
cd ~/softtouch/backend && npm install && npm run start

# App (format + analyze)
cd ~/softtouch/app
dart format . && flutter analyze
```



