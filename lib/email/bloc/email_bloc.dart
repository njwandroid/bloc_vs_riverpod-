import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'email_event.dart';
import 'email_state.dart';

class EmailBloc extends Bloc<EmailEvent, EmailState> {
  EmailBloc() : super(const EmailInitial()) {
    on<EmailChanged>(_onEmailChanged, transformer: _sequential());
    on<EmailSubmitted>(_onEmailSubmitted, transformer: _sequential());
  }

  static EventTransformer<E> _sequential<E>() {
    return (events, mapper) => events.asyncExpand(mapper);
  }

  bool _validate(String email) {
    final emailRegex = RegExp(r'^\S+@\S+\.\S+$');
    return emailRegex.hasMatch(email);
  }

  FutureOr<void> _onEmailChanged(EmailChanged event, Emitter<EmailState> emit) {
    final isValid = _validate(event.email);
    emit(EmailEditing(email: event.email, isValid: isValid));
  }

  FutureOr<void> _onEmailSubmitted(
    EmailSubmitted event,
    Emitter<EmailState> emit,
  ) {
    final current = state;
    final isValid = _validate(current.email);
    emit(EmailSubmitting(email: current.email, isValid: isValid));
    if (isValid) {
      emit(EmailSuccess(email: current.email));
    } else {
      emit(
        EmailFailure(
          email: current.email,
          message: 'Invalid email address',
          isValid: false,
        ),
      );
    }
  }
}
