import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _bottomIndex = 0;

  var fragments = [
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("First screen", style: TextStyle(fontSize: 60),),
      ),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("Second screen", style: TextStyle(fontSize: 60),),
      ),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("Third screen", style: TextStyle(fontSize: 60),),
      ),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("Fourth screen", style: TextStyle(fontSize: 60),),
      ),
    ),
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: SizedBox(
          width: double.infinity,
          height: 60,
          child: Center(child: Text("H O M E      S C R E E N")),
        ),
      ),

      body: SizedBox(child: fragments[_bottomIndex]),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.values[1],
        fixedColor: Colors.white,
        // backgroundColor: Colors.pinkAccent,
        unselectedItemColor: Colors.yellow,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home),
              label: "Home",
              backgroundColor: Colors.pinkAccent),
          BottomNavigationBarItem(icon: Icon(Icons.call),
              label: "Calls",
              backgroundColor: Colors.pinkAccent),
          BottomNavigationBarItem(
              icon: Icon(Icons.tips_and_updates),
              label: "Updates",
              backgroundColor: Colors.pinkAccent,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_repair_service),
            backgroundColor: Colors.pinkAccent,
            label: "Tools",
          ),
        ],
        currentIndex: _bottomIndex,
        onTap: (index) {
          setState(() {
            _bottomIndex = index;
          });
        },

      ),
    );
  }
}
