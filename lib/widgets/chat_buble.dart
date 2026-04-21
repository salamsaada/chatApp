import 'package:chatapp/constants.dart';
import 'package:chatapp/models/message_model.dart';
import 'package:flutter/material.dart';

class ChatBuble extends StatelessWidget {
   ChatBuble({
    super.key,
    required this.message,
  });

  final Message message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 65,
        width: 150,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.only(left: 16, top: 16 , bottom: 16 , right: 16),
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomRight: Radius.circular(32),
          ),
        ),
          child: Text(
            message.message,
            style: TextStyle(
              color: Colors.white,
            ),
            ),
          
      ),
    );
  }
}