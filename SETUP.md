# Setup

This document walks through installing dependencies, selecting a device, running, testing, linting, and building the app.

## Prerequisites

- Flutter SDK installed (stable channel recommended)
- Platform toolchains as needed:
  - Android: Android SDK + emulator or device
  - iOS: Xcode + a simulator or device (codesigning for release builds)
  - Web: Chrome or another supported browser
  - Desktop: corresponding platform SDK/tooling

Verify your environment:

```
flutter doctor -v
```

## Install dependencies

```
make setup
```

## Devices

List available devices (IDs shown on the left):

```
make devices
```

Pick a specific device ID to avoid interactive prompts when launching.

## Run the app

Run on a specific device (replace <device_id>):

```
make run DEVICE_ID=<device_id>
```

Alternatively, using the helper script:

```
bash scripts/run.sh <device_id>
```

## Testing

Run all tests:

```
make test
```

Run a single test file:

```
make test-file TEST=test/widget_test.dart
```

Filter by test name:

```
make test-name NAME="Counter increments smoke test"
```

Or via helper script:

```
bash scripts/test-name.sh "Counter increments smoke test"
```

## Linting and formatting

- Analyze static code:

```
make analyze
```

- Format code in-place:

```
make format
```

## Build (release)

- Android APK:

```
make build-apk
```

- iOS (requires codesigning):

```
make build-ios
```

- Web:

```
make build-web
```

- Desktop:

```
make build-macos
make build-windows
make build-linux
```

## Troubleshooting

- No devices found: ensure an emulator/simulator is started or a device is connected; rerun `make devices`.
- iOS build issues: open Xcode, select a valid team and provisioning profile for the Runner target.
- Cache/clean:

```
flutter clean && make setup
```
