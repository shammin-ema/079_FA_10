import 'package:flutter/material.dart';

// custom button widget
class CustomButton extends StatelessWidget
 {
  final String text; // button text
  final VoidCallback onPressed; // action when pressed

  const CustomButton(
    {
    super.key,
    required this.text, 
    required this.onPressed,
  }
  );

  @override
  Widget build(BuildContext context) 
  {
    return SizedBox(
      width: double.infinity, // button full width
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple, // button color
          padding: const EdgeInsets.symmetric(vertical: 15), // height of button
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // rounded edge
          ),

        ),

        onPressed: onPressed, // button click
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white, // text color
            fontSize: 16, // text size
            fontWeight: FontWeight.bold,    //bold
          ),
          
        ),
      ),
    );
  }
}
 