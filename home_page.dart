import 'package:flutter/material.dart';
import 'package:whatapp/chatpage.dart';
import 'package:whatapp/controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('WhatsApp', style: TextStyle(color: Colors.teal)),
        actions: [
          Icon(Icons.camera_alt, color: Colors.black),
          SizedBox(width: 10),
          
          Icon(Icons.more_vert, color: Colors.black),
        ],
      ),
      body: Column(
        children: [Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.circle_outlined,color: Colors.purple,),
                  filled: true,
                  fillColor: Color(0xFFF0F0FE), // Background color
                  hintText: 'Enter name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30), // Border radius
                    borderSide: BorderSide.none, // No visible border line
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 25,
                  ),
                ),
              ),
        ),

          //TextField(),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('All'),
                ),

                SizedBox(width: 10,),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('Unread'),
                ),

                SizedBox(width: 10,),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('Group'),
                ),

              ],
            ),
          ),

          
          SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 7,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Chatpage(name: contacts[index].name,img: "asset/${contacts[index].dp}",)),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('asset/${contacts[index].dp}'),
                  ),
                  title: Text(
                    contacts[index].name,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(contacts[index].msg),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        contacts[index].time,
                        style: TextStyle(
                          color: (contacts[index].isUnread)
                              ? Colors.green
                              : Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Visibility(
                        visible: contacts[index].isUnread,
                        child: CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.green,
                          child: Text(
                            '${contacts[index].msgCount}',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {},
        child: Icon(Icons.add_comment, color: Colors.white),
      ),
     
  bottomNavigationBar: Container(
  color: Colors.white,
  padding: EdgeInsets.symmetric(vertical: 10),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.chat, color: Colors.teal),
          Text("Chats", style: TextStyle(color: Colors.teal)),
        ],
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.update, color: Colors.grey),
          Text("Updates", style: TextStyle(color: Colors.grey)),
        ],
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.groups, color: Colors.grey),
          Text("Communities", style: TextStyle(color: Colors.grey)),
        ],
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.call, color: Colors.grey),
          Text("Calls", style: TextStyle(color: Colors.grey)),
        ],
      ),
    ],
  ),
),
    );
  }
}

