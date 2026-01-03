// import 'package:flutter/material.dart';
// import 'package:power_pals/statics/static_color.dart';
// import 'package:power_pals/widgets/avalilable_card.dart';
//
// import '../../functions/get_size.dart';
//
// class ManageExperts extends StatelessWidget {
//   const ManageExperts({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           backgroundColor: KsecondColor,
//           elevation: 0,
//           centerTitle: true,
//           title: Text("Manage Experts",
//             style: TextStyle(
//                 fontFamily: "Pacifico",
//                 color: KprimaryColor
//             ),
//           ),
//         ),
//         body: ListView.builder(
//           itemBuilder: (ctx,i){
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 7,vertical: 3),
//               child: Container(
//                 width: GetSize.getWidth(context),
//                 height: GetSize.getHight(context)*.2,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(0),
//                   border:Border.all(color: KsecondColor,width: 1),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     CircleAvatar(radius: 45,backgroundImage: AssetImage("assets/images/expert.jpg"),backgroundColor: Colors.transparent,),
//                     VerticalDivider(thickness: 3,color: KsecondColor,),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text("Name : Expert Name ",style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 17
//                         ),),
//                         Text("Phone : +123456789 ",style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 17
//                         ),),
//                         Text("Email : expert@gmail.com ",style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 17
//                         ),),
//                         Text("Rate : ⭐⭐⭐⭐✩",style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 17
//                         ),),
//
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//
//                               },
//                               child: Container(width: 60,height: 20,child: Text("Block",style: TextStyle(
//                                   color: KprimaryColor
//                               ),),alignment: Alignment(0, 0),decoration: BoxDecoration(
//                                   color: Colors.red,
//                                   borderRadius: BorderRadius.circular(10)
//                               ),),
//                             ),
//                             SizedBox(width: 30),
//                             GestureDetector(
//                               onTap: (){
//
//                               },
//                               child: Container(width: 60,height: 20,child: Text("Chat",style: TextStyle(
//                                   color: KprimaryColor
//                               ),),alignment: Alignment(0, 0),decoration: BoxDecoration(
//                                   color: KsecondColor,
//                                   borderRadius: BorderRadius.circular(10)
//                               ),),
//                             )
//                           ],
//                         )
//
//                       ],
//                     ),
//
//                   ],
//                 ),
//               ),
//             );
//           },
//         )
//     );
//   }
// }
//
//
