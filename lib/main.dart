import 'package:flutter/material.dart';
import 'package:to_do_app/views/Startup_screen.dart';
import 'package:to_do_app/views/app_screen.dart';
import 'package:to_do_app/views/laptop/startup_lap.dart';
import 'package:to_do_app/views/sign_up_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: "eup"),
      debugShowCheckedModeBanner: false,
      home: (MediaQuery.of(context).size.width > 1000)
          ? StartupLap()
          : StartupScreen(),
      // home: AppScreen(),
      // home: SignUpScreen(),
    );
  }
}
