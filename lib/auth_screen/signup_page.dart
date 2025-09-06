
import 'package:flutter/material.dart';
import 'package:signup_signin_app_ui/auth_screen/signin_page.dart';
import 'package:signup_signin_app_ui/auth_sir/auth_service.dart';
import 'package:signup_signin_app_ui/ui_parts/app_button.dart';
import 'package:signup_signin_app_ui/ui_parts/custom_input_box.dart';
import 'package:signup_signin_app_ui/ui_parts/screen_bg.dart';

// signup page widget
class SignupPage extends StatefulWidget
 {
     const  SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}
class _SignupPageState extends State<SignupPage> {

final _emailController = TextEditingController();
final _passwordController = TextEditingController();
final _confirmPassController = TextEditingController();
final authService = AuthService();

void signUp()async{
  final email = _emailController.text;
  final password = _passwordController.text;
  final confirmPassword= _confirmPassController.text;

  if(password!=confirmPassword)
  {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Password Don't Match!!")));
    return ;    //blank return
  }
  try{
     await authService.signUpWithEmailPassword(email, password);  
    // reg successfull
    if(mounted)
    {
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration Successful!!")));
    }
  }
  catch(e){

    if(mounted){
     ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"))); 
    }
  }
}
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
                  CustomTextField(
                    controller: _emailController,
                    label: 'Email'),
                  const SizedBox(height: 10),

                  // password field
                  CustomTextField(
                    controller: _passwordController,
                    label: 'Password', obscureText: true),
                  const SizedBox(height: 10),

                  // confirm password field
                  CustomTextField(
                    controller: _confirmPassController,
                    label: 'Confirm Password', obscureText: true),
                  const SizedBox(height: 20),

                  // signup button
                  CustomButton(text: 'Sign Up', onPressed: signUp),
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

