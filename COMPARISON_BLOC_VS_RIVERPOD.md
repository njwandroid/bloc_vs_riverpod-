# BLoC vs Riverpod: Comparison

This document compares the original BLoC implementation and the Riverpod refactor of the email validation demo.

## Summary

- Both implementations provide the same UX: real-time validation and a submit flow with success/failure feedback.
- Riverpod version reduces total lines of code and removes boilerplate associated with events/states wiring.

## Lines of code (LoC)

BLoC (before refactor):
- lib/main.dart: 23
- lib/email/bloc/email_bloc.dart: 47
- lib/email/bloc/email_event.dart: 20
- lib/email/bloc/email_state.dart: 35
- lib/email/view/email_form.dart: 94
- lib/email/view/email_page.dart: 28
- Total: 247

Riverpod (after refactor):
- lib/main.dart: 24
- lib/email/provider/email_controller.dart: 75
- lib/email/view/email_form.dart: 79
- lib/email/view/email_page.dart: 23
- Total: 201

Note: BLoC files remain in the repository under lib/email/bloc for historical comparison on this branch, but the app code paths use Riverpod.

## Readability

- BLoC
  - Pros: Clear separation of events and states; explicit transitions; well-known pattern in Flutter.
  - Cons: Boilerplate across event, state, and bloc files; indirection can make simple flows verbose.

- Riverpod
  - Pros: Direct state reads/writes via providers; fewer layers to navigate; listeners and rebuilds are localized and explicit.
  - Cons: Flexibility can lead to varied patterns (StateNotifier, Notifier, plain providers), requiring team conventions.

## Maintainability

- BLoC
  - Strong conventions for complex flows and side effects; easy to test transitions.
  - Additional maintenance overhead when adding new events/states; more files to touch per change.

- Riverpod
  - Less boilerplate; simpler to extend small features (add a field/method in the StateNotifier and state model).
  - Testing is straightforward with ProviderContainer and direct notifier calls.

## State modeling and side effects

- BLoC
  - Sequential transformer (events.asyncExpand) ensured events were processed in order, preventing concurrent updates during rapid typing.
  - Side effects typically live in the Bloc (mapEventToState/handlers) and are easy to mock.

- Riverpod
  - StateNotifier encapsulates logic with a minimal API (onChanged, submit).
  - Similar sequential behavior (synchronous updates) without an explicit transformer since validation is local.

## Dependencies

- BLoC: flutter_bloc, equatable
- Riverpod: flutter_riverpod (equatable is not required in this refactor)

## Migration notes

- main.dart: wrapped app in ProviderScope; updated title to reflect Riverpod.
- UI: converted EmailForm to ConsumerStatefulWidget; replaced BlocBuilder/BlocListener with ref.watch/ref.listen.
- Logic: replaced EmailBloc with EmailController (StateNotifier<EmailState>) and an enum for status.

## When to choose which

- Choose BLoC for teams heavily invested in the pattern or for complex event-driven workflows where the explicit event/state separation adds clarity.
- Choose Riverpod for leaner code and fast iteration, especially for local/UI state and when you prefer provider-driven composition.

