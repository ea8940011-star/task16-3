import 'package:bookai/core/style/colors.dart';
import 'package:flutter/material.dart';

class PasswordText extends StatefulWidget {
  const PasswordText({super.key, this.hintText, required this.controller});
  final String? hintText;
  final TextEditingController controller;

  @override
  State<PasswordText> createState() => _PasswordText();
}

class _PasswordText extends State<PasswordText> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: obscureText,
      decoration: InputDecoration(hintText: widget.hintText),
      validator: (input) {
        if (input!.isEmpty) {
          return 'Please enter your password';
        } else if (input.length < 6) {
          return 'Password must be at least 6 characters';
        }
        return null;
      },
    );
  }
}
