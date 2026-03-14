import 'package:flutter/material.dart';

// ignore: camel_case_types
class customTextForm extends StatelessWidget {
  final String hinttext;
  final TextEditingController mycontroller;
  final IconData? prefixIcon;
  final bool isPassword;

  customTextForm({
    super.key,
    required this.hinttext,
    required this.mycontroller,
    this.prefixIcon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: mycontroller,
      obscureText: isPassword,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey, width: 0.5),
        ),
        labelText: hinttext,
      ),
    );
  }
}