import 'package:get/get.dart';
import 'package:prayer_time_app/presentation/registration/getx/register_event.dart';
import 'package:prayer_time_app/presentation/registration/getx/register_state.dart';


class RegistrationViewModel extends GetxController {
  final state = const RegistrationFormState().obs;

  void onEvent(RegistrationEvent event) {
    if (event is EmailChanged) {
      state.value = state.value.copyWith(email: event.email);
    } else if (event is PasswordChanged) {
      state.value =
          state.value.copyWith(password: event.password);
    } else if (event is RepeatPasswordChanged) {
      state.value = state.value.copyWith(
          repeatPassword: event.repeatPassword);
    } else if (event is AcceptTerms) {
      state.value = state.value.copyWith(
          acceptedTerms: event.isAccepted);
    } else if (event is Submit) {
      _submitForm();
    }
  }

  void _submitForm() {
    final current = state.value;

    final emailReg = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');
    String? emailError;
    String? passwordError;
    String? repeatPasswordError;
    String? termsError;

    // Email validation
    if (current.email.isEmpty) {
      emailError = "Email can't be empty";
    } else if (!emailReg.hasMatch(current.email)) {
      emailError = "Invalid email address";
    }

    // Password validation
    if (current.password.length < 8) {
      passwordError = "Password must be at least 8 characters";
    }

    // Repeat password validation
    if (current.password != current.repeatPassword) {
      repeatPasswordError = "Passwords do not match";
    }

    // Terms validation
    if (!current.acceptedTerms) {
      termsError = "Please accept the terms";
    }

    final hasError = [
      emailError,
      passwordError,
      repeatPasswordError,
      termsError
    ].any((e) => e != null);

    if (hasError) {
      state.value = current.copyWith(
        emailError: emailError,
        passwordError: passwordError,
        repeatPasswordError: repeatPasswordError,
        termsError: termsError,
      );
      return;
    }

    print("login successfull");
    //  Success
    ///Get.snackbar('Success', 'Registration Successful!');
  }
}
