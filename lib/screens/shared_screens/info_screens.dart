
import 'package:flutter/material.dart';

import '../../statics/static_color.dart';


class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: KsecondColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          " Application Info",
          style: TextStyle(
              fontSize: 22, fontFamily: "Pacifico", color: Colors.white),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
             SizedBox(height: 10),
             Text('''
In an era of increasing sedentary lifestyles among children, innovative solutions to promote 
physical activity are urgently needed. The rise of digital technologies has led to decreased 
outdoor play, contributing to health issues like obesity and diabetes. Existing fitness 
applications often provide generic recommendations that overlook children's unique 
developmental needs. PowerPals addresses this gap by using advanced machine learning 
to deliver tailored exercise routines based on individual factors such as age, weight, health 
conditions, and fitness levels. This personalized approach ensures safe, engaging, and 
effective physical activity, helping children build confidence and a positive attitude toward 
exercise.
             ''' ,style: TextStyle(
                fontSize: 16,
                wordSpacing: 2,
              ),
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 10),

          ],
        ),
      ),
    );
  }
}
