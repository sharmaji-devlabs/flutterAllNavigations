import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_all_navigation/tabModel/TabItem.dart';


class TabLayoutScreen extends StatefulWidget {
  const TabLayoutScreen({super.key});

  @override
  State<TabLayoutScreen> createState() => _TabLayoutScreenState();
}

class _TabLayoutScreenState extends State<TabLayoutScreen> {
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

  int _currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabList.length,
      initialIndex: _currentTabIndex,
      animationDuration: Duration(milliseconds: 1200),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Center(child: Text("T A B    L A Y O U T")),
        ),
        body: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                color: Colors.blue,
                child: TabBar(
                  unselectedLabelColor: Colors.black26,
                  indicatorColor: Colors.white,
                  indicatorWeight: 6,
                  automaticIndicatorColorAdjustment: true,
                  labelColor: Colors.white,
                  onTap: (index) {
                    setState(() {
                        _currentTabIndex = index;
                    });
                  },
                  tabs: [
                    Tab(text: tabList[0].title, icon: tabList[0].icon),
                    Tab(text: tabList[1].title, icon: tabList[1].icon),
                    Tab(text: tabList[2].title, icon: tabList[2].icon),
                    Tab(text: tabList[3].title, icon: tabList[3].icon),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(children: [fragments[_currentTabIndex]]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
