import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:bulldog_freightway_inc/components/info_card.dart';
import 'dart:ui';

class ContactScreen extends StatelessWidget {
  static const String id = 'contact_screen';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: SafeArea(
          child: ListView(children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 50.0),
                        child: Image(
                          image: AssetImage('images/logo_main.png'),
                          height: 150,
                          fit: BoxFit.contain,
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
                InfoCard(
                  icon: Icons.phone,
                  text: '+1 559 233 4041',
                  onTap: () {
                    _launchCaller();
                  },
                ),
                InfoCard(
                  icon: Icons.email,
                  text: 'info@bulldogfreightway.com',
                  onTap: () {
                    _launchMail();
                  },
                ),
                InfoCard(
                  icon: Icons.home,
                  text: '4569 East Florence Avenue, Fresno, CA 93725-1102',
                  onTap: () {
                    MapsLauncher.launchQuery(
                        '4569 East Florence Avenue, Fresno, CA 93725-1102, USA');
                  },
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}

_launchCaller() async {
  const url = "tel:+15592334041";
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

_launchMail() async {
  const url = "mailto:info@bulldogfreightway.com";
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

_launchMap() async {
  final String query =
      Uri.encodeComponent("4569 East Florence Avenue, Fresno, CA 93725-1102");
  final String url =
      "comgooglemapsurl://https://www.google.com/maps/search/?api=1&query=$query";
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}
