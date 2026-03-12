import 'package:bookai/core/style/colors.dart';
import 'package:flutter/material.dart';

class PasswordTextFormFeild extends StatefulWidget {
  const PasswordTextFormFeild({
    super.key,
    this.hintText,
    required this.controller,
    this.validator,
  });
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  State<PasswordTextFormFeild> createState() => _PasswordTextFormFeildState();
}

class _PasswordTextFormFeildState extends State<PasswordTextFormFeild> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: widget.hintText,
        suffixIcon: IconButton(
          color: AppColors.greyColor,
          onPressed: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
          icon: Icon(obscureText ? Icons.visibility_off : Icons.remove_red_eye),
        ),
      ),
      validator: widget.validator,
    );
  }
}
