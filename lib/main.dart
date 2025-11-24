import 'package:flutter/material.dart';
import 'ListViewDemo.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Mood Tracker',
      debugShowCheckedModeBanner: false,
      home: ListViewDemo(),
    );
  }
}
