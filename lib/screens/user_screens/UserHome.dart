import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/screens/shared_screens/chat_screen.dart';
import 'package:health_and_fitness_tracker/screens/shared_screens/presonal_info_screen.dart';
import 'package:health_and_fitness_tracker/screens/user_screens/exercise_plans.dart';
import 'package:health_and_fitness_tracker/screens/user_screens/nutrition_plans.dart';

import '../../statics/static_color.dart';
import '../../widgets/custom_drawer.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  int _selectedIndex = 2;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> screens=[
   ProfileScreen(rule: 'user',),
    NutritionPlanPost(edit: false,),
    ExercisePlanPost(edit: false,),
  ];
  List<String> titels=[
    'Profile',
    'Nutrition Plans',
    'Exercise Plans',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person,color: KsecondColor,),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center,color: KsecondColor,),
            label: "Nutrition Plans",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.extension_rounded,color: KsecondColor,),
            label: "Exercise Plans",
          ),
        ],
      ),
      appBar: AppBar(
        backgroundColor: KprimaryColor,
        elevation: 0,
        centerTitle: true,
        title: Text(titels[_selectedIndex],
          style: TextStyle(
              fontFamily: "Pacifico",
              color: KsecondColor
          ),
        ),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return ChatScreen();
            }));
          }, icon: Icon(Icons.message))
        ],
      ),
      body: screens[_selectedIndex],
      drawer: CustomDrawer(name: ""),
    );
  }
}
