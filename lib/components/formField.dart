import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final TextEditingController controller; // access what the user typed in
  final String? Function(String?)? validator;
  final String hintText;
  final bool obscureText; // hide the password

  const CustomFormField({
    Key? key,
    required this.controller,
    required this.validator,
    required this.hintText,
    required this.obscureText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40, // width of the form field
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: TextFormField(
          //textAlign: TextAlign.center,
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xFFC7C8CC)), // border pag di pinindot
              borderRadius: BorderRadius.circular(10.0), //for rounded corners
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xFFB4B4B8)), //border pag pindot
              borderRadius: BorderRadius.circular(10.0), // for rounded corners
            ),
            fillColor: const Color(0xFFF5F5F5),
            filled: true,
            contentPadding: const EdgeInsets.fromLTRB(15.0, 0, 0, 0),
            hintText: hintText,
            hintStyle: const TextStyle(color: Color(0xFFB4B4B8)),
            labelStyle: const TextStyle(color: Color(0xFF44CD7B)),
            alignLabelWithHint: true,
          ),
        ),
      ),
    );
  }
}
