import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/quran_tab.dart';
import 'package:islamiapp/splash_screen.dart';
import 'package:islamiapp/onboarding_screen.dart';
import 'package:islamiapp/sura_details.dart'; // اتأكد إن مفيش كلمة hide هنا

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      theme: MyThemeData.lig
      darkTheme: MyThemeData.darkTheme,
      routes: {
        SplashScreen.routeName: (context) => SplashScreen(),
        OnboardingScreen.routeName: (context) => OnboardingScreen(),
        SuraDetails.routeName: (context) => SuraDetails(),
        '/quran': (context) => QuranTab(),
      },
    );
  }
}