class RegistrationFormState {
  final String email;
  final String? emailError;
  final String password;
  final String? passwordError;
  final String repeatPassword;
  final String? repeatPasswordError;
  final bool acceptedTerms;
  final String? termsError;
  final bool isSubmitting;

  const RegistrationFormState({
    this.email = '',
    this.emailError,
    this.password = '',
    this.passwordError,
    this.repeatPassword = '',
    this.repeatPasswordError,
    this.acceptedTerms = false,
    this.termsError,
    this.isSubmitting = false,
  });

  RegistrationFormState copyWith({
    String? email,
    String? emailError,
    String? password,
    String? passwordError,
    String? repeatPassword,
    String? repeatPasswordError,
    bool? acceptedTerms,
    String? termsError,
    bool? isSubmitting,
  }) {
    return RegistrationFormState(
      email: email ?? this.email,
      emailError: emailError,
      password: password ?? this.password,
      passwordError: passwordError,
      repeatPassword: repeatPassword ?? this.repeatPassword,
      repeatPasswordError: repeatPasswordError,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      termsError: termsError,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}
