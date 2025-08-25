import 'package:flutter/material.dart';
import 'Auth_Screen/Signup_Page.dart';

void main() {
  runApp(const MyApp()); // app start point
}

class MyApp extends StatelessWidget 
{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context)
   {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // remove debug banner
      title: 'Auth UI', // app title
      home: const  SignupPage(), // first page set signup
    );
  }
}


  