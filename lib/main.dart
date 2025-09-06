import 'package:flutter/material.dart';
import 'package:signup_signin_app_ui/auth_screen/signin_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
/* 
CRUD operation 
c-- create / insert 
r--  retrieve/display/ fetch/ -read / view
u-- update / edit
d-- delete / remove
*/
void main() async {
//Supabase Initialization
  await Supabase.initialize(
    url:"https://ylrywquqsorzgyvintfn.supabase.co",
  anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlscnl3cXVxc29yemd5dmludGZuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYzNjAzNTcsImV4cCI6MjA3MTkzNjM1N30.zxlHt-aVzbNhCws2c2hqQrcoEtrJJC8LwsrYrwBbRe4");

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
      home: SignIn( ) , // first page set signup
    );
  }
}


  