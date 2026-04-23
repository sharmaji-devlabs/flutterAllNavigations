import 'package:flutter/material.dart';
import 'package:flutter_all_navigation/screens/HomeScreen.dart';
import 'package:flutter_all_navigation/screens/TabLayoutScreen.dart';
import 'package:flutter_all_navigation/screens/TabLayoutWithTabController.dart';

class DrawerLayoutScreen extends StatefulWidget {
  const DrawerLayoutScreen({super.key});

  @override
  State<DrawerLayoutScreen> createState() => _DrawerLayoutScreenState();
}

class _DrawerLayoutScreenState extends State<DrawerLayoutScreen> {
  void moveToScreen(BuildContext context, Widget fragment) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => fragment));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // endDrawer: Drawer(),
      drawer: Drawer(
        backgroundColor: Colors.lightGreenAccent.shade100,
        child: Expanded(
          child: ListView(
            children: [
              DrawerHeader(
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: CircleAvatar(
                          backgroundColor: Colors.blue.shade100,
                          child: Icon(Icons.person_2, size: 40),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Center(
                          child: Text(
                            "Profile Name",
                            style: TextStyle(fontSize: 25),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  spacing: 25,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ListTile(
                      leading: Icon(Icons.home),
                      title: Text("Home Screen"),
                      onTap: () {
                        moveToScreen(context, HomeScreen());
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.call),
                      title: Text("Call Screen"),
                      onTap: (){
                        moveToScreen(context, TabLayoutScreen());
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text("Settings Screen"),
                      onTap: (){
                        moveToScreen(context, TabLayoutWithTabController());
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.chat),
                      title: Text("Chats Screen"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Center(child: Text("Home screen")),
      ),
    );
  }
}
