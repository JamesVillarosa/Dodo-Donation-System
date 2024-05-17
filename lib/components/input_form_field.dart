import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final Key? key;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String labelText;
  final String? hintText; // New property for hint text
  final bool obscureText;

  const CustomTextFormField({
    this.key,
    required this.controller,
    required this.validator,
    required this.labelText,
    this.hintText, // Initialize the hintText property
    this.obscureText = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        key: key,
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        decoration: InputDecoration(
          fillColor: const Color.fromARGB(255, 242, 242, 242),
          filled: true,
          labelText: labelText,
          hintText: hintText,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
