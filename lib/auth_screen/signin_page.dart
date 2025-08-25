import 'package:flutter/material.dart';
import 'package:signup_signin_app_ui/ui_parts/app_button.dart';
import 'package:signup_signin_app_ui/ui_parts/custom_input_box.dart';
import 'package:signup_signin_app_ui/ui_parts/screen_bg.dart';

// signin page screen
class SignIn extends StatelessWidget 
{
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      // use stack for bg and content
      body: Stack(
        children: [
          const ScreenBg(),
          
          // white box at bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.all(20),
              height: MediaQuery.of(context).size.height * 0.7,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),

              // column for all fields and buttons
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // title text
                  Text(
                    'Welcome',
                    style: TextStyle(fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 100, 35, 111),
                    ),
                    
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  // email input
                  CustomTextField(label: 'Email'),
                  const SizedBox(height: 10),

                  // password input
                  CustomTextField(label: 'Password', obscureText: true),
                  const SizedBox(height: 10),

                  // signin button
                  CustomButton(
                    text: 'Sign In',
                    onPressed: () 
                    {
                      // here will be signin logic
                    },
                  ),

                  const SizedBox(height: 10),

                  // go to signup option
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account? "),
                      GestureDetector(
                        onTap: () 
                        {
                          // back to signup page
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Sign Up',
                          style: TextStyle(color: const Color.fromARGB(255, 123, 38, 137)),
                       
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
