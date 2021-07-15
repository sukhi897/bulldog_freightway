import 'package:bulldog_freightway_inc/components/rounded_button.dart';
import 'package:flutter/material.dart';

import 'contact_screen.dart';

class WelcomeScreen extends StatelessWidget {
  static const String id = 'welcome_screen';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: SafeArea(
          child: ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 50.0),
                    child: Image(
                      image: AssetImage('images/logo_main.png'),
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Text(
                    '"PUT THE BULLDOG ON THE ROAD FOR YOU"',
                    style: TextStyle(
                      fontFamily: 'SourceSansPro',
                      fontSize: 18,
                      color: Color(0xFF500000),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(
                    height: 50.0,
                    width: 200,
                    child: Divider(
                      color: Colors.red.shade900,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Founded in 1999 we specialize in helping our customers with difficult logistics we understand today’s difficult and challenging freight and transport requirements. Let us handle the headaches and get your goods where they need to be, reasonably and most importantly on-time.',
                        style: TextStyle(
                          fontFamily: 'SourceSansPro',
                          fontSize: 18,
                          color: Color(0xFF500000),
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  RoundedButton(
                    text: "Contact Us",
                    color: Color(0xFF500000),
                    onPressed: () {
                      Navigator.pushNamed(context, ContactScreen.id);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:bulldog_freightway_inc/screens/login_screen.dart';
// import 'package:bulldog_freightway_inc/screens/registration_screen.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:animated_text_kit/animated_text_kit.dart';
// import 'package:bulldog_freightway_inc/components/rounded_button.dart';
// // import 'package:firebase_core/firebase_core.dart';
//
// class WelcomeScreen extends StatefulWidget {
//   static const String id = 'welcome_screen';
//   @override
//   _WelcomeScreenState createState() => _WelcomeScreenState();
// }
//
// class _WelcomeScreenState extends State<WelcomeScreen>
//     with SingleTickerProviderStateMixin {
//   AnimationController controller;
//   Animation animation;
//
//   void setupAnimations() {
//     controller = AnimationController(
//         vsync: this, duration: Duration(seconds: 1), upperBound: 1);
//
//     animation =
//         ColorTween(begin: Colors.grey, end: Colors.white).animate(controller);
//
//     controller.forward();
//
//     controller.addStatusListener((status) {
//       print(status);
//     });
//     controller.addListener(() {
//       setState(() {
//         print(animation.value);
//       });
//     });
//   }
//
//   void initFirebase() async {
//     // await Firebase.initializeApp();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     setupAnimations();
//     initFirebase();
//   }
//
//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: animation.value,
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: <Widget>[
//             Row(
//               children: <Widget>[
//                 Hero(
//                   tag: 'logo',
//                   child: Container(
//                     child: Image.asset('images/logo.png'),
//                     height: 60.0, //60.0,
//                   ),
//                 ),
//                 AnimatedTextKit(
//                   repeatForever: true,
//                   animatedTexts: [
//                     TypewriterAnimatedText(
//                       'Flash Chat',
//                       textStyle: TextStyle(
//                         fontSize: 43.0,
//                         fontWeight: FontWeight.w900,
//                       ),
//                     ),
//                   ],
//                   onTap: () {
//                     print('TapEvent');
//                   },
//                 ),
//               ],
//             ),
//             SizedBox(
//               height: 48.0,
//             ),
//             RoundedButton(
//               text: 'Log In',
//               color: Colors.lightBlueAccent,
//               onPressed: () {
//                 Navigator.pushNamed(context, LoginScreen.id);
//               },
//             ),
//             RoundedButton(
//               text: 'Register',
//               color: Colors.blueAccent,
//               onPressed: () {
//                 Navigator.pushNamed(context, RegistrationScreen.id);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
