import 'package:flutter/widgets.dart';

class ChatContact {
  final String dp;
  final String name;
  final String time;
  final String msg;
  final bool isUnread;
  int? msgCount;

  ChatContact({
    required this.dp,
    required this.name,
    required this.time,
    required this.msg,
    required this.isUnread,
    this.msgCount,
  });
}

List<ChatContact> contacts = [
  ChatContact(
    dp: 'img1.jpg',
    name: 'Alon',
    time: '9:20 AM',
    msg: 'Sugaano!!',
    isUnread: true,
    msgCount: 2,
  ),
  ChatContact(
    dp: 'img2.jpg',
    name: 'JIYON',
    time: '10:15 PM',
    msg: 'Enn verum',
    isUnread: true,
    msgCount: 5,
  ),
  ChatContact(
    dp: 'img3.jpg',
    name: 'HOME',
    time: '1:30 PM',
    msg: 'Kayicho??',
    isUnread: false,
  ),
  ChatContact(dp: "img1.jpg", name: "Abin", time: "2.16PM", msg: "Pinne", isUnread: true,msgCount:2),
  ChatContact(dp: "img3.jpg", name: "Jivin", time: "5.00PM", msg: "hi", isUnread: false),
  ChatContact(dp: "img2.jpg", name: "Mariya" , time: "6.15PM", msg: "I will call you later", isUnread: false),
  ChatContact(dp: "img1.jpg", name: "Sara", time: "10.00 AM", msg: "how are you??", isUnread: true,msgCount: 8),
];

List<String> message =[];

TextEditingController controller=TextEditingController();

class Login{
  final String _username="gil24";
  final String _Password="12345";

  bool logic (String username,String Password){
    if (username==_username && Password==_Password) {
      return true;
      
    }
    else{
      return false;
    }
  }
}

TextEditingController passContoller=TextEditingController();
TextEditingController idContoller=TextEditingController();

