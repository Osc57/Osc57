import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final String userLabel;
  final String passwdLabel;
  final Map<String, String> formValues; // <--- AÑADIDO

  const CustomInputField({
    super.key,
    required this.userLabel,
    required this.passwdLabel,
    required this.formValues, // <--- AÑADIDO
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          onChanged: (value) => formValues['username'] = value,
          decoration: InputDecoration(
            labelText: userLabel,
            border: const OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Introduce tu usuario';
            }
            return null;
          },
        ),
        const SizedBox(height: 15),
        TextFormField(
          obscureText: true,
          onChanged: (value) => formValues['password'] = value,
          decoration: InputDecoration(
            labelText: passwdLabel,
            border: const OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Introduce tu contraseña';
            }
            return null;
          },
        ),
      ],
    );
  }
}
