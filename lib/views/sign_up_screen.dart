import 'package:flutter/material.dart';
import 'package:to_do_app/constants/Appcolors.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors().bg,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Appcolors().white, size: 25),
        ),
      ),
      backgroundColor: Appcolors().bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.4),
          Center(
            child: Text(
              "Welcome to To.do!",
              style: TextStyle(
                color: Appcolors().white,
                fontWeight: FontWeight.w700,
                fontSize: 30,
              ),
            ),
          ),
          Spacer(),
          Container(
            height: 60,
            width: MediaQuery.of(context).size.width * 0.92,
            decoration: BoxDecoration(
              color: Appcolors().cyan,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/g.png", height: 30),
                SizedBox(width: 20),
                Text(
                  "Continue with Google",
                  style: TextStyle(
                    color: Appcolors().white,
                    fontSize: 18,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),
          Container(
            height: 60,
            width: MediaQuery.of(context).size.width * 0.92,
            decoration: BoxDecoration(
              color: Appcolors().blue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.facebook, color: Appcolors().white, size: 30),
                SizedBox(width: 20),
                Text(
                  "Continue with Facebook",
                  style: TextStyle(
                    color: Appcolors().white,
                    fontSize: 18,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
