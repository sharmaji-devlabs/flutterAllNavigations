import 'package:flutter/material.dart';
import 'screens/HomeScreen.dart';
import 'screens/TabLayoutScreen.dart';
import 'screens/TabLayoutWithTabController.dart';
import 'screens/DrawerLayoutScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
      // home: TabLayoutScreen(),
      // home: TabLayoutWithTabController(),
      // home: DrawerLayoutScreen(),
    );
  }
}
