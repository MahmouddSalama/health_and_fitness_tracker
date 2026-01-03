import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/statics/static_color.dart';

import '../../models/user_model.dart';
import '../../widgets/user_card.dart';

class ViewClients extends StatelessWidget {
  final UserModel userModel = UserModel(
    admin: false,
    name: 'John',
    email: 'email.email@gmail.com',
    password: '123',
    id: '1',
    age: '22',
    phone: "0123456789",
    rule: 'User',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: KsecondColor.withOpacity(0.2),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context,i){
            return UserCard(userModel: userModel);
          },
        )
      ),
    );
  }
}