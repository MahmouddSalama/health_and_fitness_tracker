import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/screens/admin_sccrens/manage_user.dart';
import 'package:health_and_fitness_tracker/screens/shared_screens/chat_screen.dart';
import 'package:health_and_fitness_tracker/screens/shared_screens/presonal_info_screen.dart';
import 'package:health_and_fitness_tracker/screens/user_screens/exercise_plans.dart';
import 'package:health_and_fitness_tracker/screens/user_screens/nutrition_plans.dart';

import '../../statics/static_color.dart';
import '../../widgets/custom_drawer.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _selectedIndex = 2;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget> screens=[
    ProfileScreen(rule: 'Admin',),
    NutritionPlanPost(edit: true,),
    ExercisePlanPost(edit: true,),
    ViewClients(),
  ];
  List<String> titels=[
    'Profile',
    'Manage Nutrition Plans',
    'Manage Exercise Plans',
    'View Clints'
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
          BottomNavigationBarItem(
            icon: Icon(Icons.settings,color: KsecondColor,),
            label: "Manage Clients",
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
      ),
      body: screens[_selectedIndex],

    );
  }
}
