import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_all_navigation/tabModel/TabItem.dart';

class TabLayoutWithTabController extends StatefulWidget {
  const TabLayoutWithTabController({super.key});

  @override
  State<TabLayoutWithTabController> createState() =>
      _TabLayoutWithTabControllerState();
}

class _TabLayoutWithTabControllerState
    extends State<TabLayoutWithTabController>  with SingleTickerProviderStateMixin{
  var tabList = [
    TabItem("Home", Icon(Icons.home)),
    TabItem("Calls", Icon(Icons.call)),
    TabItem("Chats", Icon(Icons.chat)),
    TabItem("Camera", Icon(Icons.camera)),
  ];

  var fragments = [
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("First screen", style: TextStyle(fontSize: 60)),
      ),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("Second screen", style: TextStyle(fontSize: 60)),
      ),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("Third screen", style: TextStyle(fontSize: 60)),
      ),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Text("Fourth screen", style: TextStyle(fontSize: 60)),
      ),
    ),
  ];

  // late final _tabController = TabController(length: tabList.length, vsync: );
  late TabController _tabController;
  int _currentTabIndex = 0;



  @override
  void initState() {
    _tabController = TabController(length: tabList.length, vsync: this);
    _tabController.addListener((){
      // screen initialization
    });

    super.initState();
  }





  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text("T A B    L A Y O U T")),
        bottom: TabBar(
          controller: _tabController,
          unselectedLabelColor: Colors.black26,
          indicatorColor: Colors.white,
          indicatorWeight: 6,
          automaticIndicatorColorAdjustment: true,
          labelColor: Colors.white,
          onTap: (index) {
            // setState(() {
            //   _currentTabIndex = index;
            // });
          },
          tabs: [
            Tab(text: tabList[0].title, icon: tabList[0].icon),
            Tab(text: tabList[1].title, icon: tabList[1].icon),
            Tab(text: tabList[2].title, icon: tabList[2].icon),
            Tab(text: tabList[3].title, icon: tabList[3].icon),
          ],
        ),
      ),

      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            Expanded(
              child: TabBarView(
                  controller: _tabController,
                  children: [fragments[_currentTabIndex]]),
            ),
          ],
        ),
      ),
    );
  }
}
