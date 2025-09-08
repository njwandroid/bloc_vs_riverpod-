import 'package:equatable/equatable.dart';

sealed class EmailState extends Equatable {
  final String email;
  final bool isValid;

  const EmailState({required this.email, required this.isValid});

  @override
  List<Object?> get props => [email, isValid];
}

final class EmailInitial extends EmailState {
  const EmailInitial() : super(email: '', isValid: false);
}

final class EmailEditing extends EmailState {
  const EmailEditing({required super.email, required super.isValid});
}

final class EmailSubmitting extends EmailState {
  const EmailSubmitting({required super.email, required super.isValid});
}

final class EmailSuccess extends EmailState {
  const EmailSuccess({required super.email}) : super(isValid: true);
}

final class EmailFailure extends EmailState {
  final String message;
  const EmailFailure({required super.email, required this.message, required super.isValid});

  @override
  List<Object?> get props => [email, isValid, message];
}
