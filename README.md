# MindArena Android MVP

Requires Flutter stable, Android Studio / Android SDK, JDK and a Windows PowerShell terminal. This source package is not a compiled APK. Flutter is unavailable in the creation environment, so compilation and device testing remain required.

1. Extract the ZIP. Open PowerShell in the MindArena folder. Back up lib and pubspec.yaml before running setup; Flutter create normally preserves existing source files. Run `powershell -ExecutionPolicy Bypass -File setup.ps1`. If Flutter overwrites pubspec.yaml or lib/main.dart, restore them from the ZIP and run `flutter pub get` again. Verify package ID com.mindarena.quiz and the manifest app ID.
2. Run `flutter doctor`, resolve Android toolchain issues, connect an emulator or device, then `flutter run`.
3. Build a test APK: `flutter build apk`. Test all ad formats with Google sample ad unit IDs. Production IDs are opt-in only with `--dart-define=LIVE_ADS=true` in release mode. Never click live ads during testing.
4. Before release, configure Play signing, privacy policy, Data Safety, consent messages in AdMob, developer website/app-ads.txt, age audience and store listing. Check current SDK and target API requirements. Build signed AAB with `flutter build appbundle --dart-define=LIVE_ADS=true` after testing.

Features: 30 sample questions, five categories, daily challenge, local best score/coins/streak, hints, themes. Banner/native on home, interstitial every second completed round subject to a 120-second cooldown, optional rewarded ads and optional rewarded interstitial on results, app-open ad on eligible home-screen resume after first completed round. Ads depend on consent, availability and approval. No forced reward ads, no real money. No backend. Daily questions are randomized, not a fixed daily seed. No online leaderboard or account system. App-open ads should be tested for lifecycle behavior and freshness before production. Review all placements and privacy flows on a physical device.
