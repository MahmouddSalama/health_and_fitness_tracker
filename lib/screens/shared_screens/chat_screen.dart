

import 'package:flutter/material.dart';

import '../../../models/message_model.dart';
import '../../../statics/static_color.dart';
import '../../../widgets/chat_buble.dart';

class ChatScreen extends StatefulWidget {

  ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controlerjf = ScrollController();

  TextEditingController controller = TextEditingController();

  List<MessageModel> messageslist=[
    MessageModel(uid: "uid", time: DateTime.now(), messgae: 'messgae1'),
    MessageModel(uid: "uid1", time: DateTime.now(), messgae: 'messgae2'),
    MessageModel(uid: "uid", time: DateTime.now(), messgae: 'messgae3'),
    MessageModel(uid: "uid1", time: DateTime.now(), messgae: 'messgae4'),
  ];
  String? text;
  bool loading=false;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: KsecondColor,
        elevation: 0,
        centerTitle: true,
        title: Text("Chat ",
          style: TextStyle(
              fontFamily: "Pacifico",
              color: KprimaryColor
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                   controller: controlerjf,
                   physics: const BouncingScrollPhysics(),
                   reverse: true,
                   itemCount: messageslist.length,
                   itemBuilder: (context,i){
                     return ChatBuble(
                       message: messageslist[i],
                     );
                   },
                 ),



          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller:controller ,
              onChanged: (data) {

                setState(() {});
              },
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "Send Message",
                suffixIcon:loading? CircularProgressIndicator(color: KprimaryColor,) :  IconButton(
                  onPressed: ()async {
                  // await  messages.add({
                  //     'messgae': controller.text,
                  //     'time': DateTime.now(),
                  //     'uid':auth!.uid
                  //   });
                    controlerjf.animateTo(
                      controlerjf.position.minScrollExtent,
                      duration: Duration(seconds: 1),
                      curve: Curves.fastOutSlowIn,
                    );

                    controller.clear();
                  },
                  icon: const Icon(
                    Icons.send,
                    color: Color(0xff314F6A),
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xff314F6A),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xff314F6A),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
