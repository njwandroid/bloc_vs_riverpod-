import 'package:equatable/equatable.dart';

sealed class EmailEvent extends Equatable {
  const EmailEvent();

  @override
  List<Object?> get props => [];
}

final class EmailChanged extends EmailEvent {
  final String email;
  const EmailChanged(this.email);

  @override
  List<Object?> get props => [email];
}

final class EmailSubmitted extends EmailEvent {
  const EmailSubmitted();
}
