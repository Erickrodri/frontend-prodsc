import 'package:flutter/material.dart';
import 'package:prodsc/core/theme/app_theme.dart';

class CustomInputField extends StatelessWidget {
  final String hintText;
  final String labelText;
  final IconData icon;
  final bool obscureText;
  final void Function(String)? onChange;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool autofocus;

  const CustomInputField({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.icon,
    this.obscureText = false,
    this.onChange,
    this.validator,
    this.keyboardType,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autocorrect: false,
      autofocus: autofocus,
      obscureText: obscureText,
      cursorColor: AppTheme.colorPrimary,
      keyboardType: keyboardType,
      onChanged: onChange,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        labelStyle: const TextStyle(color: AppTheme.colorPrimary),
        prefixIcon: Icon(
          icon,
          color: AppTheme.colorPrimary,
        ),
      ),
    );
  }
}
