import 'package:flutter/material.dart';
import 'package:to_do_app/constants/Appcolors.dart';
import 'package:to_do_app/views/app_screen.dart';

class StartupScreen extends StatefulWidget {
  const StartupScreen({super.key});

  @override
  State<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupScreen> {
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AppScreen()),
        );
      });
    });
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        color: Appcolors().cyan,
        child: Center(
          child: CircularProgressIndicator.adaptive(
            backgroundColor: Appcolors().white,
          ),
        ),
      ),
    );
  }
}
