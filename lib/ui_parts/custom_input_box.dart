 import 'package:flutter/material.dart';

// custom textfield widget
class CustomTextField extends StatelessWidget 
{
  final TextEditingController controller;
  final String label;     // textfield label
  final bool obscureText; // for password type field

  const CustomTextField({
    super.key,
    required  this.controller,
    required this.label,
    this.obscureText = false, 
    // default false
  });
  @override
  Widget build(BuildContext context) 
  {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5), // small gap
      child: TextField(
        controller: controller,
        obscureText: obscureText, // hide text if password
        decoration: InputDecoration(



          labelText: label, // show label
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10), // rounded edge
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),        // padding inside field

          
        ),
      ),
    );
  }
}
 