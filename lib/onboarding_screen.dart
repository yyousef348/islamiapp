import 'package:flutter/material.dart';

import 'app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = 'onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingModel> _pages = [
    // Screen 1: Calligraphy
    OnboardingModel(
      imagePath: 'assets/images/group.png',
      title: 'Welcome To Islami App',
      description: '',
    ),
    // Screen 2: Kabba
    OnboardingModel(
      imagePath: 'assets/images/kabba.png',
      title: 'Welcome To Islami',
      description: 'We are very excited to have you in our community',
    ),
    // Screen 3: Quran
    OnboardingModel(
      imagePath: 'assets/images/welcome.png',
      title: 'Reading the Quran',
      description: 'Read, and your Lord is the Most Generous',
    ),
    // Screen 4: Bearish (Sebha)
    OnboardingModel(
      imagePath: 'assets/images/bearish.png',
      title: 'Bearish',
      description: 'Praise the name of your Lord the Most High',
    ),
    // Screen 5: Radio
    OnboardingModel(
      imagePath: 'assets/images/radio.png',
      title: 'Holy Quran Radio',
      description: 'You can listen to the holy Quran radio through the application for free and Easley',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyThemeData.blackColor, // خلفية سوداء
      body: Stack(
        children: [
          // 1. الخلفية الثابتة (Mosque-01) في أعلى الشاشة
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              'assets/images/Mosque-01.png',
              fit: BoxFit.cover, // عشان تاخد عرض الشاشة
            ),
          ),

          // 2. محتوى الصفحة
          Column(
            children: [
              const SizedBox(height: 30), // مسافة عشان الـ Status Bar

              // اللوجو الثابت (Islami)
              Image.asset(
                'assets/images/Islami.png',
                height: 60, // تحكم في الحجم حسب رغبتك
              ),

              // الـ PageView اللي بيتغير فيه الصور والنصوص
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // الصورة المتغيرة
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Image.asset(
                              _pages[index].imagePath,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        // العنوان
                        Text(
                          _pages[index].title,
                          style: const TextStyle(
                            color: MyThemeData.primaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        // الوصف
                        if (_pages[index].description.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              _pages[index].description,
                              style: const TextStyle(
                                color: MyThemeData.primaryColor,
                                fontSize: 18,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),

              // 3. منطقة الزراير (Back - Dots - Next)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // زرار Back (يختفي في أول صفحة)
                    TextButton(
                      onPressed: _currentIndex == 0
                          ? null
                          : () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        "Back",
                        style: TextStyle(
                          color: _currentIndex == 0
                              ? Colors.transparent
                              : MyThemeData.primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // الدوائر (Indicators)
                    Row(
                      children: List.generate(
                        _pages.length,
                            (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentIndex == index ? 12 : 8,
                          height: _currentIndex == index ? 12 : 8,
                          decoration: BoxDecoration(
                            color: _currentIndex == index
                                ? MyThemeData.primaryColor
                                : Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),

                    // زرار Next أو Finish
                    TextButton(
                      onPressed: () {
                        if (_currentIndex < _pages.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          // لما يوصل لآخر صفحة ويدوس Finish
                          // Navigator.pushReplacementNamed(context, 'home_screen');
                          print("Go to Home Screen");
                        }
                      },
                      child: Text(
                        _currentIndex == _pages.length - 1 ? "Finish" : "Next",
                        style: const TextStyle(
                          color: MyThemeData.primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class OnboardingModel {
  final String imagePath;
  final String title;
  final String description;

  OnboardingModel({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}