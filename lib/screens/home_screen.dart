import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyHomePage extends StatelessWidget{
  // dummy data for list view builder
  List<Map<String, dynamic>> chatList = [
    {
      "name": "Martin Randolph",
      "msg": "Yes, 2pm is awesome.",
      "time": "11/19/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg",
      "seen": true,
    },
    {
      "name": "Andrew Parker",
      "msg": "What kind of strategy is better?",
      "time": "11/16/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg",
      "seen": true,
    },
    {
      "name": "Karen Castillo",
      "msg": "0:14",
      "time": "11/15/19",
      "isAudio": true,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
      "seen": false,
    },
    {
      "name": "Maximilian Jacobson",
      "msg": "Bro, I have a good idea!",
      "time": "10/30/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg",
      "seen": true,
    },
    {
      "name": "Martha Craig",
      "msg": "Photo",
      "time": "10/28/19",
      "isAudio": false,
      "isImage": true,
      "profilePicUrl": "https://images.pexels.com/photos/733872/pexels-photo-733872.jpeg",
      "seen": false,
    },
    {
      "name": "Tabitha Potter",
      "msg": "Actually I wanted to check with you...",
      "time": "8/25/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
      "seen": true,
    },
    {
      "name": "Maisy Humphrey",
      "msg": "Welcome, to make design process faster...",
      "time": "8/20/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/937481/pexels-photo-937481.jpeg",
      "seen": true,
    },
    {
      "name": "Kieron Dotson",
      "msg": "OK, have a good trip!",
      "time": "7/29/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg",
      "seen": true,
    },
    {
      "name": "Sophia Green",
      "msg": "Let's catch up tomorrow.",
      "time": "7/15/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
      "seen": false,
    },
    {
      "name": "Daniel Wilson",
      "msg": "😂😂😂",
      "time": "7/10/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg",
      "seen": true,
    },
    {
      "name": "Emma Watson",
      "msg": "Can you review my design?",
      "time": "6/28/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
      "seen": false,
    },
    {
      "name": "Noah Anderson",
      "msg": "Meeting starts in 10 minutes.",
      "time": "6/18/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg",
      "seen": true,
    },
    {
      "name": "Olivia Brown",
      "msg": "1:05",
      "time": "6/10/19",
      "isAudio": true,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/733872/pexels-photo-733872.jpeg",
      "seen": false,
    },
    {
      "name": "James Cooper",
      "msg": "Photo",
      "time": "5/25/19",
      "isAudio": false,
      "isImage": true,
      "profilePicUrl": "https://images.pexels.com/photos/937481/pexels-photo-937481.jpeg",
      "seen": true,
    },
    {
      "name": "Charlotte Lee",
      "msg": "Thank you so much!",
      "time": "5/18/19",
      "isAudio": false,
      "isImage": false,
      "profilePicUrl": "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
      "seen": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(context),
      drawer: MyDrawer(context),
      body: Body(),
    );
  }

  //app bar start here
  AppBar MyAppBar(BuildContext context){
    return AppBar(
      backgroundColor: Colors.grey.shade200,
      leading: Builder(builder: (context) {
        return IconButton(onPressed: () {
          Scaffold.of(context).openDrawer();
        }, icon: const Icon(Icons.menu_rounded, color: Colors.blue,)
        );
      },),
      centerTitle: true,
      title: const Text("Chats", style: TextStyle(
          fontSize: 20
      ),),
      actions: [
        InkWell(
            onTap: (){},
            child: const Icon(Icons.edit_note_outlined, color: Colors.blue, size: 26, weight: 300,)
        )
      ],
    );
  }

  //drawe part starts here
  Widget MyDrawer(BuildContext context){
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        // to remove the top padding, make it full screen
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: .center,
                mainAxisAlignment: .center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Image.asset("lib/assets/images/google_logo.png"),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text("hasib@gmail.com", style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight(600),
                      fontSize: 17
                  ),
                  )
                ],
              )
          ),
          ListTile(
            onTap: () => Navigator.pop(context),
            leading: Icon(Icons.person, color: Colors.black, size: 30,),
            title: Text("Profile",),
            titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight(600)
            ),
          ),
          ListTile(
            onTap: () => Navigator.pop(context),
            leading: Icon(Icons.search_rounded, color: Colors.black, size: 30,),
            title: Text("Explore",),
            titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight(600)
            ),
          ),
          ListTile(
            onTap: () => Navigator.pop(context),
            leading: Icon(Icons.insert_invitation, color: Colors.black, size: 30,),
            title: Text("Invite Friends",),
            titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight(600)
            ),
          ),
          ListTile(
            onTap: () {
              context.pushNamed("setting");
              Navigator.pop(context);
            },
            leading: Icon(Icons.settings, color: Colors.black, size: 30,),
            title: Text("Settings",),
            titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight(600)
            ),
          ),
          ListTile(
            onTap: () => Navigator.pop(context),
            leading: Icon(Icons.info_outlined, color: Colors.black, size: 30,),
            title: Text("About",),
            titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight(600)
            ),
          ),
          ListTile(
            onTap: () {
              context.goNamed("login");
            },
            leading: Icon(Icons.logout_outlined, color: Colors.black, size: 30,),
            title: Text("Log Out",),
            titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight(600)
            ),
          ),
        ],
      ),
    );
  }

  //body part start here
  Widget Body(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: (){}, child: Text("Broadcast Lists",
                  style: TextStyle(
                      color: Colors.blue,
                      fontSize: 15
                  ),)
                ),
                TextButton(onPressed: (){}, child: Text("New Group",
                  style: TextStyle(
                      color: Colors.blue,
                      fontSize: 15
                  ),
                ))
              ],
            ),
          ),
          Expanded(child: ListView.builder(
              itemCount: chatList.length,
              itemBuilder: (_, index){
                return Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 3),
                  child: InkWell(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(chatList[index]["profilePicUrl"],),
                          minRadius: 25,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Text(chatList[index]["name"], style: TextStyle(fontSize: 16, fontWeight: FontWeight(600)),),
                                    Spacer(flex: 7,),
                                    Text(chatList[index]["time"], style: TextStyle(color: Colors.grey.shade600, fontSize: 14),),
                                    Spacer(flex: 1,)
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    chatList[index]["seen"] ? Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.done_all, color: Colors.blue, size: 17,),
                                        SizedBox(width: 4,),
                                        Text(chatList[index]["msg"], style: TextStyle(color: Colors.grey.shade600),)
                                      ],
                                    ) : chatList[index]["isAudio"] ? Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.mic, color: Colors.green, size: 17,),
                                        SizedBox(width: 4,),
                                        Text(chatList[index]["msg"], style: TextStyle(color: Colors.grey.shade600),)
                                      ],
                                    ) : Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.camera_alt, color: Colors.grey.shade700, size: 17,),
                                        SizedBox(width: 4,),
                                        Text(chatList[index]["msg"], style: TextStyle(color: Colors.grey.shade600),)
                                      ],
                                    ),
                                    Spacer(flex: 1,),
                                    Icon(CupertinoIcons.right_chevron, color: Colors.grey.shade700, size: 15,),
                                  ],
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                                Divider(
                                  color: Colors.grey.shade200,
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
          ),
        ],
      ),
    );
  }

}