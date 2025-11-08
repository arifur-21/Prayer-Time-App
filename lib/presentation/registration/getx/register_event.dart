sealed class RegistrationEvent {}

class EmailChanged extends RegistrationEvent {
  final String email;
  EmailChanged(this.email);
}

class PasswordChanged extends RegistrationEvent {
  final String password;
  PasswordChanged(this.password);
}

class RepeatPasswordChanged extends RegistrationEvent {
  final String repeatPassword;
  RepeatPasswordChanged(this.repeatPassword);
}

class AcceptTerms extends RegistrationEvent {
  final bool isAccepted;
  AcceptTerms(this.isAccepted);
}

class Submit extends RegistrationEvent {}
