# Architecture

This document explains the high-level structure and runtime flow of the BLoC-based email validation demo.

## Big picture

- Entry point (lib/main.dart) creates a MaterialApp (Material 3) with home set to EmailPage.
- EmailPage provides an EmailBloc to its subtree.
- EmailForm is the core UI that:
  - dispatches EmailChanged on every keystroke,
  - dispatches EmailSubmitted when pressing Submit,
  - listens for EmailSuccess / EmailFailure to show SnackBars,
  - reflects validation state ("Looks good" in green vs. red prompt).

## Domain and state management

- Pattern: BLoC via flutter_bloc; value equality with equatable.
- EmailBloc handles two events with a sequential transformer (events.asyncExpand(mapper)) to ensure events are processed in order, avoiding concurrent state updates for rapid inputs.
- Validation is purely local (no I/O) via the regex: ^\S+@\S+\.\S+$

States
- EmailInitial: email="", isValid=false
- EmailEditing: email, isValid (on keystroke)
- EmailSubmitting: email, isValid (shows loading on submit button)
- EmailSuccess: email, isValid=true (triggers success SnackBar)
- EmailFailure: email, isValid=false, message (triggers error SnackBar)

Events
- EmailChanged(email: String)
- EmailSubmitted()

## Runtime flow

1) User types into TextField
   - UI dispatches EmailChanged(email)
   - BLoC validates via regex and emits EmailEditing(email, isValid)
   - UI shows green "Looks good" if valid, otherwise red guidance

2) User taps Submit
   - UI dispatches EmailSubmitted()
   - BLoC emits EmailSubmitting(email, isValid)
   - If isValid: emit EmailSuccess(email)
     - Listener shows success SnackBar
   - Else: emit EmailFailure(email, message, isValid=false)
     - Listener shows error SnackBar

## Files of interest

- lib/email/bloc/email_event.dart: Declares events (EmailChanged, EmailSubmitted)
- lib/email/bloc/email_state.dart: Declares states with Equatable
- lib/email/bloc/email_bloc.dart: Core business logic, regex validation, sequential transformer
- lib/email/view/email_page.dart: Provides EmailBloc
- lib/email/view/email_form.dart: UI, dispatches events, builds based on state and listens for outcomes

## Extensibility

- Replace regex with more robust validation or server-side check by making _validate async and handling loading/error accordingly.
- Add persistence (e.g., saving email) by introducing a repository interface and injecting it into EmailBloc.
- Add unit/widget tests for BLoC transitions and UI reactions under test/.

