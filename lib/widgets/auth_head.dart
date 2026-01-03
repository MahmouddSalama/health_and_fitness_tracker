

import 'package:flutter/material.dart';

import '../statics/static_color.dart';


class AuthHead extends StatelessWidget {
  AuthHead({super.key,required this.name});
  String name;
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [

        Image.asset(
          logo,
          height: 150,
        ),
         Align(
          alignment: Alignment.center,
          child: Text(
            "Health and Fitness Tracker",
            style: TextStyle(
                fontSize: 20, fontFamily: "Pacifico", color:KsecondColor),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            name,
            style:  TextStyle(fontSize: 18, color: KsecondColor),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}