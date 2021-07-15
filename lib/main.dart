import 'package:bulldog_freightway_inc/screens/contact_screen.dart';
import 'package:flutter/material.dart';
import 'package:bulldog_freightway_inc/screens/welcome_screen.dart';
import 'package:bulldog_freightway_inc/screens/login_screen.dart';
import 'package:bulldog_freightway_inc/screens/registration_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: WelcomeScreen.id,
      routes: {
        WelcomeScreen.id: (context) => WelcomeScreen(),
        // LoginScreen.id: (context) => LoginScreen(),
        // RegistrationScreen.id: (context) => RegistrationScreen(),
        ContactScreen.id: (context) => ContactScreen(),
      },
    );
  }
}
