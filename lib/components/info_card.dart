import 'package:bulldog_freightway_inc/constants.dart';
import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String text;
  final IconData icon;
  final Function onTap;
  const InfoCard({this.text, this.icon, @required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
        elevation: 5.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: <Widget>[
              Icon(
                icon,
                color: Colors.red.shade900,
              ),
              SizedBox(
                width: 12.0,
              ),
              Expanded(
                child: Text(
                  text,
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
    );
  }
}
