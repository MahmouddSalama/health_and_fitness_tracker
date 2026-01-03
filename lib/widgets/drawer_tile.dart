import 'package:flutter/material.dart';

import '../statics/static_color.dart';


class DrawerTile extends StatelessWidget {
  DrawerTile({
    required this.text,
    required this.iconData,
    required this.function,
    super.key,
  });
  String text;
  IconData iconData;
  VoidCallback function;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: function,
          leading: Icon(iconData,color: KsecondColor,),
          title: Text("$text",style: const TextStyle(
              fontSize: 18,
              color: Colors.black
          ),),
          trailing: Icon(Icons.arrow_forward_ios_outlined,color: Colors.black,),
        ),
        Divider(color: KsecondColor),
      ],
    );
  }
}