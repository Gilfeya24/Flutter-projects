import 'package:flutter/material.dart';
//import 'package:whatapp/chatpage.dart';
//import 'package:whatapp/home_page.dart';
import 'package:whatapp/login_page.dart';


//import 'home_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  LoginPage()
    )
  );
}

/*class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("WhatApp",style: TextStyle(color: Colors.white),),
        actions: [
            Icon(Icons.camera_alt,color: Colors.white),
            SizedBox(width: 10,),
            Icon(Icons.search,color: Colors.white),
            SizedBox(width: 10,),
            Icon(Icons.more_vert,color: Colors.white),
            SizedBox(width: 10,),
            


        ],
        ),
        body: Column(
          children: [
            SizedBox(height: 15,),
          Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 40,
                itemBuilder: (context,index) {
                  return ListTile(
                    leading: CircleAvatar(backgroundImage: AssetImage("asset/img1.jpg"),),
                    title: Text("Alon",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                    subtitle: Text("Where are you"),
                    
                   trailing: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("11.26 AM"),
                SizedBox(height: 5,),
                 SizedBox(height: 5),
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.green,
                        child: Text(
                          '7',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),

              ],),);}
              ),
              
          ),

                             

               


          ],
        ),
      );
  }
}*/
