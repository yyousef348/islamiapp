import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = 'splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // هينتظر 3 ثواني وبعدين ينقل للشاشة اللي بعدها
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, 'onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الخلفية السوداء
          Container(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset(
              'assets/images/Rectangle 2.png',
              fit: BoxFit.cover,
            ),
          ),
          // اللوجو اللي في النص
          Center(
            child: Image.asset(
              'assets/images/OBJECTS.png',
              width: MediaQuery.of(context).size.width * 0.5,
            ),
          ),
          // شعار روت اللي تحت
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Image.asset(
                'assets/images/routegold.png',
                width: 150,
              ),
            ),
          ),
        ],
      ),
    );
  }
}