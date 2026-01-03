
import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/screens/user_screens/nutrition_plans.dart';


import '../screens/shared_screens/info_screens.dart';
import '../screens/shared_screens/presonal_info_screen.dart';
import '../screens/user_screens/exercise_plans.dart';
import '../services/auth_services.dart';
import '../statics/static_color.dart';
import 'auth_head.dart';
import 'drawer_tile.dart';

class CustomDrawer extends StatelessWidget {
  final String name;
  CustomDrawer({
    required this.name,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: KprimaryColor,
      child: Column(
        children: [
          AuthHead(name: ""),
          Divider(color: Colors.white70),
          DrawerTile(
            text: 'Profile',
            iconData: Icons.person,
            function: () {
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return ProfileScreen(rule: 'User',);
                }));
              // },
            }
          ),
          DrawerTile(
            text:'Nutrition Plans ',
            iconData: Icons.fitness_center,
            function: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return NutritionPlanPost(edit: false,);
              }));
            },
          ),
          DrawerTile(
            text:'Exercise Plans ',
            iconData: Icons.extension_rounded,
            function: (){
              Navigator.push(context, MaterialPageRoute(builder: (context){
                return ExercisePlanPost(edit:  false,);
              }));
            },
          ),

          Spacer(flex: 3),
          DrawerTile(
            text: 'LogOut',
            iconData: Icons.logout,
            function: (){
              // LogOut from firebase
              Auth.logOut(context);

            },
          ),
          Spacer(flex: 1),
        ],
      ),
    );
  }
}