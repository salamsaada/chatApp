import 'package:chatapp/constants.dart';
import 'package:chatapp/models/message_model.dart';
import 'package:chatapp/widgets/chat_buble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatPage extends StatelessWidget {
   ChatPage({super.key});

  static String id = 'ChatPage';

  CollectionReference messages = FirebaseFirestore.instance.collection(kMessagesCollection);

  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<QuerySnapshot>(
      future: messages.get(), 
      builder: (context , snapshot){
        if(snapshot.hasData){
          List <Message> messagesList = [];
          for(int i=0 ; i< snapshot.data!.docs.length;i++){
             messagesList.add(Message.fromJson(snapshot.data!.docs[i]));
          }
          return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              kLogo,
              height: 50,
            ),
            Text('Chat'),
          ],
        ),
      ),
      body: Column( // 1. العمود هو الأب الرئيسي هنا
  children: [
    Expanded( // 2. الـ ListView هي التي تأخذ المساحة المتاحة بالكامل
      child: ListView.builder(
        itemCount: messagesList.length,
        itemBuilder: (context, index) {
          return ChatBuble(message: messagesList[index],); // 3. نرجع الفقاعة مباشرة
        },
      ),
    ),
    Padding( // 4. حقل الإدخال سيبقى ثابتاً في الأسفل
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: controller,
        onSubmitted: (data) {
          messages.add({
            'messages': data,
          });
          controller.clear();
        },
        decoration: InputDecoration(
          hintText: 'Send message',
          suffixIcon: Icon(Icons.send, color: kPrimaryColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: kPrimaryColor),
          ),
        ),
      ),
    ),
  ],
),
      
    );
        }else{
          return Text('Loading...');
        }
       }
      );
  }
} 

