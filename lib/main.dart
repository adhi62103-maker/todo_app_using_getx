import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:todo_app_using_getx/view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false,home: Screen(),);
  }
}
