import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:first_flutter_project/quiz_app/provider/navigator_provider.dart';
import 'package:first_flutter_project/quiz_app/screens/navigation_screen.dart';
/*
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => NavigationProvider(),
      child: const YourApp(),
    ),
  );
}

class YourApp extends StatelessWidget {
  const YourApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigationScreen(),
    );
  }
}*/
void main(){
  runApp(const YourApp());
}
class YourApp extends StatelessWidget {
const YourApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
home: NavigationScreen(),
);
}}
