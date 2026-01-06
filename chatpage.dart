//import 'dart:ui_web';

import 'package:chat_bubbles/bubbles/bubble_special_one.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:whatapp/controller.dart';


class Chatpage extends StatefulWidget {
  final String name;
  final String img;
  const Chatpage({super.key, required this.name, required this.img});

  @override
  State<Chatpage> createState() => _ChatpageState();
}

class _ChatpageState extends State<Chatpage> {
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,

        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: AssetImage(widget.img),
           // SizedBox(height: 10),
            
          ),
        ),
        title: Text(widget.name,style: TextStyle(color: Colors.white),),
        actions: [
          Icon(Icons.video_call, color: Colors.black),
          SizedBox(width: 10),
          
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.more,color: Colors.white,)
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("asset/img1.jpg"),fit: BoxFit.cover
            ),
        ),
        child: Column(
          children: [
            DateChip(
                date: DateTime.now(),
              ),
              
              Expanded(

                child: ListView.builder(
                  itemCount: message.length,
                  itemBuilder: (context,index)

                   {
                    return BubbleSpecialOne(
                      text: message[index],
                      delivered: true,
                      color: Color(0xFFE8E8EE),
                      textStyle: TextStyle(fontSize: 18,color: Colors.black),
                      //seen: true,
                    );
                  }
                ),
              ),

              /*BubbleSpecialOne(
                text: 'hello',
                isSender: false,
                tail: false,
                color: Color(0xFF1B97F3),
                textStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),

              BubbleSpecialOne(
                text: 'how are you',
                tail: true,
                seen: true,
                color: Color(0xFFE8E8EE),
                sent: true,
              ),

              BubbleSpecialOne(
                text: 'I am Fine',
                isSender: false,
                tail: false,
                color: Color(0xFF1B97F3),
                textStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),

              BubbleSpecialOne(
                text: 'What about you??',
                isSender: false,
                tail: false,
                color: Color(0xFF1B97F3),
                textStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
              
              BubbleSpecialOne(
                text: 'Fine',
                tail: false,
                color: Color(0xFFE8E8EE),
                sent: true,
              ),*/


          ],
        ),
        
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(padding:
       const EdgeInsets.symmetric(horizontal: 10
       ),
       child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child:
          TextFormField(
            controller: controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.blueGrey[200],
              hintText: "type the message",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          )),
          SizedBox(width: 5,) ,
        IconButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.teal,
            padding: EdgeInsets.all(15)
          ),
          onPressed: (){
            if (controller.text.isNotEmpty){
                setState(() {
                  message.add(controller.text);
                  controller.clear();
                  //log(message.toString());
                });}
              }, 
              icon: Icon(Icons.send,color: Colors.white,)
          ),

        ],
       ),
       ),
    );
  }
}
