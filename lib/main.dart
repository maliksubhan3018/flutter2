import 'package:flutter/material.dart';
import 'package:project2/firstcard.dart';
//import 'package:project2/mylistview.dart';
import 'package:project2/practicefilelist.dart';
//import 'package:project2/mylistview.dart';
//import 'package:project2/practicefilelist.dart';
//import 'mylist.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Card1(),
    );
  }
}
