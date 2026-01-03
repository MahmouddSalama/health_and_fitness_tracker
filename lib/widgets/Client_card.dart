import 'package:flutter/material.dart';


import '../functions/get_size.dart';
import '../screens/shared_screens/chat_screen.dart';
import '../statics/static_color.dart';

class ClientCard extends StatelessWidget {
  const ClientCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7,vertical: 3),
      child: Container(
        width: GetSize.getWidth(context),
        height: GetSize.getHight(context)*.2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(0),
          border:Border.all(color: KsecondColor,width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircleAvatar(radius: 45,backgroundImage: AssetImage("assets/images/boy.png"),backgroundColor: Colors.transparent,),
               GestureDetector(
                 onTap: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context){
                     return ChatScreen();
                   }));
                 },
                 child: Container(width: 60,height: 20,child: Text("Chat",style: TextStyle(
                   color: KprimaryColor
                 ),),alignment: Alignment(0, 0),decoration: BoxDecoration(
                   color: KsecondColor,
                   borderRadius: BorderRadius.circular(10)
                 ),),
               )
              ],
            ),
            VerticalDivider(thickness: 3,color: KsecondColor,),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Name : Client Name ",style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17
                ),),
                Text("Phone : +123456789 ",style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17
                ),),
                Text("Email : client@gmail.com ",style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17
                ),),


              ],
            ),

          ],
        ),
      ),
    );
  }
}