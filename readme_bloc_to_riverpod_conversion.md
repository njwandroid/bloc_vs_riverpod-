# BLoC → Riverpod Conversion (Exact Steps + Generic Guide)

This document describes exactly how the email validation feature in this repo was converted from flutter_bloc to flutter_riverpod, followed by a generic, reusable checklist for future conversions.

---

## Part 1 — Exact steps performed in this repository

Context:
- Original branch: main (BLoC)
- New branch: riverpod-version (Riverpod)
- Feature: Email validation form with real-time feedback and submit flow

1) Confirm Git status and commit docs/tooling
- Checked repo status and committed WARP.md, README.md, ARCHITECTURE.md, SETUP.md, Makefile, and scripts.
```
git --no-pager status --porcelain
git add -A
git --no-pager commit -m "docs: add WARP.md, ARCHITECTURE.md, SETUP.md; update README; add Makefile and helper scripts"
```

2) Measured LoC for the BLoC version
```
wc -l lib/main.dart lib/email/bloc/*.dart lib/email/view/*.dart
```
Result (BLoC): total 247 lines.

3) Created a Riverpod branch
```
git checkout -b riverpod-version
```

4) Updated dependencies (pubspec.yaml)
- Removed flutter_bloc and equatable; added flutter_riverpod.
```
# pubspec.yaml (dependencies)
# - flutter_bloc: ^9.1.1 (removed)
# - equatable: ^2.0.7 (removed)
flutter_riverpod: ^2.5.1
```
- Fetched packages:
```
flutter pub get
```

5) Wrapped the app in ProviderScope (lib/main.dart)
- Import flutter_riverpod.
- Wrap MyApp with ProviderScope.
- Updated app title to reflect Riverpod (not required, just clarity).

6) Replaced BLoC UI plumbing with Riverpod
- lib/email/view/email_page.dart
  - Removed BlocProvider usage; page now directly renders the form inside Scaffold.
  - Updated title to “(Riverpod)”.
- lib/email/view/email_form.dart
  - Converted to ConsumerStatefulWidget.
  - Replaced context.read<EmailBloc>().add(...) with Riverpod notifier methods.
  - Replaced BlocListener with ref.listen(provider, ...).
  - Replaced BlocBuilder with ref.watch(provider) for reactive UI.

7) Introduced a StateNotifier and provider
- Added lib/email/provider/email_controller.dart with:
  - EmailStatus enum (initial, editing, submitting, success, failure)
  - EmailState class (email, isValid, status, message)
  - EmailController extends StateNotifier<EmailState> with methods onChanged and submit
  - emailControllerProvider = StateNotifierProvider<EmailController, EmailState>

8) Fixed analyzer findings and verified
```
flutter analyze
# Fixed a const-with-non-const issue in EmailPage by adjusting const placements.
flutter analyze  # re-run: No issues found
```

9) Measured LoC for the Riverpod version
```
wc -l lib/main.dart lib/email/provider/*.dart lib/email/view/*.dart
```
Result (Riverpod): total 201 lines.

10) Added a comparison doc and committed
- Created COMPARISON_BLOC_VS_RIVERPOD.md with LoC and qualitative analysis.
```
git add -A
git --no-pager commit -m "refactor(riverpod): migrate email feature to flutter_riverpod; add provider/controller; update UI; add comparison doc"
```

Notes
- Legacy BLoC files (lib/email/bloc/*.dart) remain in the riverpod-version branch for reference. They are unused by the app.
- To run the Riverpod version non-interactively, pick a specific device ID:
```
make devices
make run DEVICE_ID=chrome
```

---

## Part 2 — Generic step-by-step conversion guide

This checklist helps convert a small/medium feature from flutter_bloc to flutter_riverpod.

1) Branching strategy
- Create a new branch (e.g., feature/riverpod-migration) to keep BLoC available on main.

2) Dependencies
- Remove flutter_bloc and equatable if your Riverpod state uses primitives or custom equality you control.
- Add flutter_riverpod ^2.x.
- Run flutter pub get and fix any version constraints.

3) Map BLoC concepts to Riverpod
- Events → Notifier methods (e.g., onChanged, submit)
- States → Single state object with fields + optional status enum
- Bloc → StateNotifier<State>
- BlocProvider → ProviderScope (app) + StateNotifierProvider (feature)
- BlocListener → ref.listen(provider, …)
- BlocBuilder/BlocSelector → ref.watch(provider) / ref.watch(provider.select(...))

4) Create your Riverpod state and controller
- Define an enum for coarse-grained phases (e.g., initial/editing/submitting/success/failure).
- Define an immutable state class with all fields needed by the UI.
- Implement a StateNotifier that updates the state via copyWith.

Example (skeleton)
```dart path=null start=null
enum Status { initial, loading, success, failure }

class FeatureState {
  final String value;
  final bool isValid;
  final Status status;
  const FeatureState({required this.value, required this.isValid, required this.status});
  FeatureState copyWith({String? value, bool? isValid, Status? status}) =>
      FeatureState(value: value ?? this.value, isValid: isValid ?? this.isValid, status: status ?? this.status);
}

class FeatureController extends StateNotifier<FeatureState> {
  FeatureController() : super(const FeatureState(value: '', isValid: false, status: Status.initial));
  void onChanged(String v) {/* validate and set state */}
  Future<void> submit() async {/* transition to loading, then success/failure */}
}

final featureProvider = StateNotifierProvider<FeatureController, FeatureState>((ref) {
  return FeatureController();
});
```

5) Wire up the app
- Wrap the app root in ProviderScope (usually in main.dart).
- Replace BlocProvider with Riverpod providers.

6) Update widgets
- Convert BLoC widgets using BlocBuilder/BlocListener into ConsumerWidget/ConsumerStatefulWidget.
- Read reactive state with:
  - ref.watch(provider) for full state
  - ref.watch(provider.select((s) => s.someField)) for granular rebuilds
- Side effects: use ref.listen(provider, (prev, curr) { ... }) instead of doing side effects in build.

7) Remove BLoC-specific code (optional)
- If you plan to fully migrate, delete bloc, event, and state files.
- If you want history/comparison, leave them in a dedicated branch or folder.

8) Tests
- Unit tests: replace Bloc tests with StateNotifier tests (call controller methods and assert state).
- Widget tests: replace BlocProvider with ProviderScope and read providers with Consumer/ProviderContainer.

9) Performance tips
- Prefer ref.watch(...).select(...) for hot paths and fast-changing fields.
- Split large widgets into smaller ConsumerWidgets so each watches only what it needs.
- Similar in BLoC land: BlocSelector/buildWhen and splitting widgets achieve the same ends.

10) Verification checklist
- flutter analyze → zero issues
- flutter test → passing
- Manual run on a device → expected behavior (messages, validation, submit)
- Optional: profile with Flutter DevTools for rebuild counts and frame times.

11) Rollback/Compare
- Keep a BLoC branch (or tag) to compare code size and complexity.
- Consider a COMPARISON.md for team discussion (LoC, ergonomics, testing, DI, performance perceptions).

---

## Commands summary (generic)
```
# Create migration branch
git checkout -b feature/riverpod-migration

# Update deps
# - pubspec.yaml: add flutter_riverpod, remove flutter_bloc/equatable if not needed
flutter pub get

# Wrap app
# - main.dart: runApp(const ProviderScope(child: MyApp()));

# Implement provider/controller
# - Add StateNotifier + State model + StateNotifierProvider

# Update UI files
# - Replace BlocProvider/BlocBuilder/BlocListener with Riverpod equivalents

# Verify
flutter analyze
flutter test

# Commit
git add -A
git commit -m "refactor: migrate <feature> to flutter_riverpod"
```

---

## Notes and pitfalls
- Equality: If you select non-primitive slices (e.g., lists), consider deriving primitives (length) or ensure value equality to avoid spurious rebuilds.
- Side effects: Use ref.listen for SnackBars/navigation; avoid side effects in build.
- Mixed approaches: You can incrementally migrate screen-by-screen. Riverpod and BLoC can coexist during transition.

---

## Further reading
- Riverpod official docs: https://riverpod.dev/
- StateNotifier (patterns and testing): https://riverpod.dev/docs/concepts/providers/#statenotifierprovider
- BLoC official docs: https://bloclibrary.dev/
- Flutter performance best practices: https://docs.flutter.dev/perf/best-practices
- Flutter testing: https://docs.flutter.dev/testing

