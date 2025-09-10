import 'package:flutter_riverpod/flutter_riverpod.dart';

enum EmailStatus { initial, editing, submitting, success, failure }

class EmailState {
  final String email;
  final bool isValid;
  final EmailStatus status;
  final String? message;

  const EmailState({
    required this.email,
    required this.isValid,
    required this.status,
    this.message,
  });

  factory EmailState.initial() => const EmailState(
        email: '',
        isValid: false,
        status: EmailStatus.initial,
      );

  EmailState copyWith({
    String? email,
    bool? isValid,
    EmailStatus? status,
    String? message,
  }) {
    return EmailState(
      email: email ?? this.email,
      isValid: isValid ?? this.isValid,
      status: status ?? this.status,
      message: message,
    );
  }
}

class EmailController extends StateNotifier<EmailState> {
  EmailController() : super(EmailState.initial());

  bool _validate(String email) {
    final emailRegex = RegExp(r'^\S+@\S+\.\S+$');
    return emailRegex.hasMatch(email);
  }

  void onChanged(String value) {
    final valid = _validate(value);
    state = state.copyWith(
      email: value,
      isValid: valid,
      status: EmailStatus.editing,
      message: null,
    );
  }

  void submit() {
    final valid = _validate(state.email);
    state = state.copyWith(isValid: valid, status: EmailStatus.submitting);
    if (valid) {
      state = state.copyWith(status: EmailStatus.success, message: null);
    } else {
      state = state.copyWith(
        status: EmailStatus.failure,
        message: 'Invalid email address',
      );
    }
  }
}

final emailControllerProvider =
    StateNotifierProvider<EmailController, EmailState>((ref) {
  return EmailController();
});

