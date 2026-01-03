
import 'package:flutter/material.dart';


import '../screens/shared_screens/info_screens.dart';
import '../screens/shared_screens/presonal_info_screen.dart';
import '../services/auth_services.dart';
import '../statics/static_color.dart';
import 'auth_head.dart';
import 'drawer_tile.dart';

class AdminDrawer extends StatelessWidget {
  final String name;
  AdminDrawer({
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
                  return ProfileScreen(rule: 'Admin',);
                }));
                // },
              }
          ),
          DrawerTile(
            text:'Manage Users',
            iconData: Icons.settings,
            function: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context){
              //   return ManageUser();
              // }));
            },
          ),

          DrawerTile(
            text:'Manage Experts',
            iconData: Icons.settings,
            function: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context){
              //   return ManageExperts();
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