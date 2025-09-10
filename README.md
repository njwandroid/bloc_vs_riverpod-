# bloc_email_demo

A minimal Flutter + BLoC demo that validates an email address with local regex, showing real-time validation and submit flow.

- State management: flutter_bloc + equatable
- Platforms included: Android, iOS, Web, macOS, Windows, Linux

## Quick start

Requirements: Flutter SDK installed and at least one connected emulator/device. See SETUP.md for detailed steps.

- Install dependencies
  - make setup
- List devices
  - make devices
- Run (requires explicit device to avoid prompts)
  - make run DEVICE_ID=<device_id>

## Development commands

- Analyze: make analyze
- Format: make format
- Test (all): make test
- Test single file: make test-file TEST=test/widget_test.dart
- Test by name: make test-name NAME="Counter increments smoke test"

## Build

- Android APK (release): make build-apk
- iOS (release, requires codesigning): make build-ios
- Web (release): make build-web
- macOS (release): make build-macos
- Windows (release): make build-windows
- Linux (release): make build-linux

## Project structure (high-level)

- lib/main.dart: App entry; Material 3 theme; home = EmailPage
- lib/email/bloc: EmailBloc, events, and states (sequential transformer; local regex validation)
- lib/email/view: EmailPage (BlocProvider), EmailForm (TextField + Submit; SnackBars on success/failure)

See ARCHITECTURE.md for the bigger-picture flow and design notes.
