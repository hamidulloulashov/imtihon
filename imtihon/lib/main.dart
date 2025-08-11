import 'package:flutter/material.dart';
import 'package:imtihon/features/launch/pages/launch_page.dart';

void main(List<String> args) {
  runApp(MyHome());
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LaunchPage());
  }
}
