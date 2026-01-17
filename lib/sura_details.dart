import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SuraDetails extends StatefulWidget {
  static const String routeName = 'sura_details';

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    // استقبال البيانات (Arguments)
    var args = ModalRoute.of(context)?.settings.arguments as Map;
    int index = args['index'];
    String name = args['name'];

    if (verses.isEmpty) {
      loadFile(index);
    }

    return Scaffold(
      body: Stack(
        children: [
          // خلفية التطبيق
          Image.asset('assets/images/Rectangle 2.png',
              fit: BoxFit.cover, width: double.infinity, height: double.infinity),

          Column(
            children: [
              const SizedBox(height: 50),
              // البرواز واسم السورة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/leftcorner.png'),
                  Text(name, style: TextStyle(color: Color(0xFFB7935F), fontSize: 28, fontWeight: FontWeight.bold)),
                  Image.asset('assets/images/rightcorner.png'),
                ],
              ),

              Expanded(
                child: verses.isEmpty
                    ? Center(child: CircularProgressIndicator(color: Color(0xFFB7935F)))
                    : ListView.builder(
                  itemCount: verses.length,
                  itemBuilder: (context, i) {
                    return Text(
                      "${verses[i]} {${i + 1}}",
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(color: Color(0xFFB7935F), fontSize: 22),
                    );
                  },
                ),
              ),
              Image.asset('assets/images/Mosque-02.png', width: double.infinity),
            ],
          ),
        ],
      ),
    );
  }

  void loadFile(int index) async {
    String content = await rootBundle.loadString('assets/quran_data/${index + 1}.txt');
    setState(() {
      verses = content.trim().split('\n');
    });
  }
}