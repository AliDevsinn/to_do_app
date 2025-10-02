import 'package:flutter/material.dart';
import 'package:to_do_app/constants/Appcolors.dart';
import 'package:to_do_app/views/app_screen.dart';
import 'package:to_do_app/views/laptop/app_screen_lap.dart';

class StartupLap extends StatefulWidget {
  const StartupLap({super.key});

  @override
  State<StartupLap> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupLap> {
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AppScreenLap()),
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
