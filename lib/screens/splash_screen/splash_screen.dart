import 'package:animated_text_kit/animated_text_kit.dart';

import 'package:flutter/material.dart';


import '../auth_screens/login.dart';
import '../../functions/get_size.dart';
import '../../statics/static_color.dart';
import '../../widgets/custome_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(width: GetSize.getWidth(context)),
          Container(
            width: 350,
            height:  350,
            child: Image.asset(logo,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height: 20),
           Text("Health and Fitness Tracker",
            style: TextStyle(
                fontFamily: "Pacifico",
                color:KsecondColor,
                fontSize: 23,
                fontWeight: FontWeight.w600
            ),
          ),
          SizedBox(height: 20),
          DefaultTextStyle(
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            child: AnimatedTextKit(

              animatedTexts: [
                WavyAnimatedText('Health and Fitness Tracker',textStyle: TextStyle(color: KsecondColor)),
                WavyAnimatedText('Health and Fitness Tracker',textStyle: TextStyle(color: KsecondColor)),
              ],
              isRepeatingAnimation: true,
              onTap: () {
                print("Tap Event");
              },
            ),
          ),
          SizedBox(height: 30),
          CircularProgressIndicator(
            color: KsecondColor,
          ),
          SizedBox(height: 50),
          CustomeButton(
            color: KsecondColor,
            text: "Get Start",
            ontab: (){
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context){
                return LoginPage();
              }));
            },
          ),
        ],
      ),
    );
  }
}
