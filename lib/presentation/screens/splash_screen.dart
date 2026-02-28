import 'dart:async';
import 'package:flutter/material.dart';
import 'package:rick_morty_app/helper/app_color.dart';
import 'package:rick_morty_app/helper/const.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 1. إعداد الـ Controller (مدة الحركة ثانية ونصف)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // 2. إعداد نوع الحركة (Curved Animation عشان تبان ناعمة)
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutBack, // حركة فيها "سنة" ارتداد بتدي شكل صايع
    );

    _controller.forward(); // ابدأ الحركة

    // 3. الانتقال للصفحة اللي بعدها بعد 3 ثواني
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, allCharactersScreens);
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const CharacterScreen()));
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // مهم جداً عشان ميسحبش من الرام
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.myGrey, // استخدمنا الرمادي اللي حددناه
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: FadeTransition(
            opacity: _animation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // الصورة اللي إنت اخترتها
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset(
                    'assets/images/icon.jpg',
                    width: 300,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                // اسم التطبيق بالأصفر بتاعك
                Text(
                  'RICK AND MORTY',
                  style: TextStyle(
                    color: AppColor.myyellow,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
