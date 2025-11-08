import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../getx/register_event.dart';
import '../getx/register_view_model.dart';


class RegistrationPage extends StatelessWidget {
  final controller = Get.put(RegistrationViewModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          final state = controller.state.value;
          return Column(
            children: [
              TextField(
                onChanged: (v) => controller.onEvent(EmailChanged(v)),
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: state.emailError,
                ),
              ),
              TextField(
                onChanged: (v) => controller.onEvent(PasswordChanged(v)),
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  errorText: state.passwordError,
                ),
              ),
              TextField(
                onChanged: (v) => controller.onEvent(RepeatPasswordChanged(v)),
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Repeat Password',
                  errorText: state.repeatPasswordError,
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    value: state.acceptedTerms,
                    onChanged: (v) =>
                        controller.onEvent(AcceptTerms(v ?? false)),
                  ),
                  const Text('Accept terms'),
                ],
              ),
              if (state.termsError != null)
                Text(state.termsError!,
                    style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => controller.onEvent(Submit()),
                child: const Text('Register'),
              ),
            ],
          );
        }),
      ),
    );
  }
}
