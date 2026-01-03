
import 'package:flutter/material.dart';



import '../screens/shared_screens/presonal_info_screen.dart';
import '../services/auth_services.dart';
import '../statics/static_color.dart';
import 'auth_head.dart';
import 'drawer_tile.dart';

class ExpertDrawer extends StatelessWidget {
  final String name;
  ExpertDrawer({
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
                // Navigator.push(context, MaterialPageRoute(builder: (context){
                //   return ProfileScreen();
                // }));
              // },
            }
          ),
          DrawerTile(
            text:'view Client',
            iconData: Icons.work_history_outlined,
            function: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context){
              //   return ViewClints();
              // }));
            },
          ),
          DrawerTile(
            text:'Upload Exercises',
            iconData: Icons.video_camera_back_outlined,
            function: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context){
              //   return UploadExercises();
              // }));
            },
          ),
          DrawerTile(
            text:"My Videos",
            iconData: Icons.settings,
            function: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context){
              //   return ManagementExersices();
              // }));
            },
          ),
          DrawerTile(
            text:'View Experts',
            iconData: Icons.fitness_center,
            function: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context){
              //   return ViewExperts();
              // }));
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