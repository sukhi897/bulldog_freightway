import 'package:flutter/material.dart';
import 'dart:ui';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: AspectRatio(
                          aspectRatio: 3 / 2,
                          child: Image(
                            image: AssetImage('images/logo_main.png'),
                            // height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ]),
              // Text(
              //   'BULLDOG FREIGHTWAY INC',
              //   style: TextStyle(
              //     fontFamily: 'Redressed', fontSize: 30, color: Colors.white,
              //     //fontWeight: FontWeight.bold,
              //   ),
              // ),
              Text(
                'FRESNO, CALIFORNIA',
                style: TextStyle(
                  fontFamily: 'SourceSansPro',
                  fontSize: 20,
                  color: Color(0xFF500000),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.5,
                ),
              ),
              SizedBox(
                height: 20.0,
                width: 200,
                child: Divider(
                  color: Colors.blueGrey.shade900,
                ),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        Icons.phone,
                        color: Colors.red.shade900,
                      ),
                      SizedBox(
                        width: 12.0,
                      ),
                      Text(
                        '+1 559 233 4041',
                        style: TextStyle(
                          fontSize: 20,
                          color: Color(0xFF500000),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        Icons.email,
                        color: Colors.red.shade900,
                      ),
                      SizedBox(
                        width: 12.0,
                      ),
                      Text(
                        'info@bulldogfreightway.com',
                        style: TextStyle(
                          fontSize: 20,
                          color: Color(0xFF500000),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        Icons.home,
                        color: Colors.red.shade900,
                      ),
                      SizedBox(
                        width: 12.0,
                      ),
                      Expanded(
                        child: Text(
                          '4569 East Florence Avenue, Fresno, CA 93725-1102',
                          style: TextStyle(
                            fontSize: 20,
                            color: Color(0xFF500000),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
