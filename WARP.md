# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

Project: Flutter app demonstrating email validation with BLoC (flutter_bloc + equatable).

Commands
- Setup
  - Install dependencies: flutter pub get
- Run (use a specific device ID to avoid interactive prompts)
  - List devices: flutter devices
  - Run on a device: flutter run -d {{DEVICE_ID}}
- Build
  - Android (APK): flutter build apk --release
  - iOS (requires codesigning): flutter build ios --release
  - Web: flutter build web --release
  - macOS: flutter build macos --release
  - Windows: flutter build windows --release
  - Linux: flutter build linux --release
- Lint / Format
  - Static analysis (uses analysis_options.yaml with flutter_lints): flutter analyze
  - Format code in-place: dart format -o write .
- Tests
  - All tests: flutter test
  - Single test file: flutter test test/widget_test.dart
  - Filter by test name: flutter test --plain-name "Counter increments smoke test"

Architecture overview
- Entry point: lib/main.dart
  - MaterialApp with home: EmailPage; Material 3 theme.
- Feature module: lib/email
  - BLoC: lib/email/bloc
    - EmailBloc (Bloc<EmailEvent, EmailState>) coordinates input validation and submission flow.
    - Event transformer ensures sequential handling: events.asyncExpand(mapper) to avoid concurrent processing of rapid events.
    - Validation is local-only: RegExp /^\S+@\S+\.\S+$/.
    - States (Equatable-based):
      - EmailInitial (email: "", isValid: false)
      - EmailEditing (email, isValid) on every EmailChanged
      - EmailSubmitting (email, isValid) during submit
      - EmailSuccess (email, isValid: true) when validation passes
      - EmailFailure (email, isValid: false, message) when validation fails
    - Events:
      - EmailChanged(email: String)
      - EmailSubmitted()
  - UI: lib/email/view
    - EmailPage: Provides EmailBloc via BlocProvider and hosts the screen Scaffold.
    - EmailForm: Stateful widget with TextEditingController and Submit button.
      - Sends EmailChanged on text input; EmailSubmitted on submit.
      - BlocListener reacts to EmailSuccess/EmailFailure to show SnackBars.
      - BlocBuilder reflects validation state (green "Looks good" vs red prompt) and shows loading spinner when EmailSubmitting.

Notes
- No code generation (e.g., build_runner/freezed) is configured in pubspec.yaml.
- Lints are governed by analysis_options.yaml (includes flutter_lints).
- Current tests include the default counter widget test; adjust tests as you add features under lib/email.

