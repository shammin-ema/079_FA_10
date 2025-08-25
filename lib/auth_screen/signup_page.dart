import 'package:flutter/material.dart';
import 'package:signup_signin_app_ui/auth_screen/signin_page.dart';
import 'package:signup_signin_app_ui/ui_parts/app_button.dart';
import 'package:signup_signin_app_ui/ui_parts/custom_input_box.dart';
import 'package:signup_signin_app_ui/ui_parts/screen_bg.dart';

// signup page widget
class SignupPage extends StatelessWidget
 {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      body: Stack(
        children: [
         // Background(), 
         const ScreenBg(),   // show background image
 
          Align(
            alignment: Alignment.bottomCenter, // align container at bottom
            child: Container(
              padding: EdgeInsets.all(20), // add inside space
              height: MediaQuery.of(context).size.height * 0.7, // set height
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30), // round only top side

                ),

              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // title text
                  Text(
                    'Get Started',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,  color: Colors.purple, ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // email field
                  CustomTextField(label: 'Email'),
                  const SizedBox(height: 10),

                  // password field
                  CustomTextField(label: 'Password', obscureText: true),
                  const SizedBox(height: 10),

                  // confirm password field
                  CustomTextField(label: 'Confirm Password', obscureText: true),
                  const SizedBox(height: 20),

                  // signup button
                  CustomButton(text: 'Sign Up', onPressed: () {}),
                  const SizedBox(height: 10),

                  // already account text
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account? "),
                      GestureDetector(
                        onTap: () 
                        {
                          // go to sign in page
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignIn()),
                          );
                        },

                        child: Text(
                          'Sign In',
                          style: TextStyle(color: Colors.purple),
                        ),

                      ),
                      
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
} 