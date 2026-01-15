import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:rive/rive.dart' hide Image;

import 'components/animated_btn.dart';
import '/screens/home/home_screen.dart'; // استيراد صفحة الهوم

class OnbodingScreen extends StatefulWidget {
  const OnbodingScreen({super.key});

  @override
  State<OnbodingScreen> createState() => _OnbodingScreenState();
}

class _OnbodingScreenState extends State<OnbodingScreen> {
  late RiveAnimationController _btnAnimationController;

  @override
  void initState() {
    _btnAnimationController = OneShotAnimation(
      "active",
      autoplay: false,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 700;
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Scaffold(
          body: Stack(
            children: [
              // ===== Background spline =====
              Positioned(
                width: width * (isMobile ? 2.5 : 1.7),
                left: isMobile ? -width * 0.6 : 100,
                bottom: isMobile ? -height * 0.3 : 100,
                child: Image.asset(
                  "assets/Backgrounds/Spline.png",
                ),
              ),

              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: const SizedBox(),
                ),
              ),

              const RiveAnimation.asset(
                "assets/RiveAssets/shapes.riv",
              ),

              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                  child: const SizedBox(),
                ),
              ),

              // ===== CONTENT =====
              SizedBox(
                width: width,
                height: height,
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 20 : 40,
                        vertical: 30,
                      ),
                      child: Column(
                        crossAxisAlignment: isMobile
                            ? CrossAxisAlignment.center
                            : CrossAxisAlignment.start,
                        children: [
                          // ===== IMAGE =====
                          ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Image.asset(
                              "assets/backgrounds/majed.jpeg",
                              width: isMobile ? width * 0.75 : width * 0.28,
                              height: isMobile ? height * 0.35 : height * 0.45,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 30),

                          // ===== TEXT =====
                          SizedBox(
                            width: isMobile ? width : 420,
                            child: Column(
                              crossAxisAlignment: isMobile
                                  ? CrossAxisAlignment.center
                                  : CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "منصة الاطلس",
                                  textAlign: isMobile
                                      ? TextAlign.center
                                      : TextAlign.start,
                                  style: TextStyle(
                                    fontSize: isMobile ? 34 : 56,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Nunito",
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  "مرحباً بكم في منصة الاطلس لطلاب التمريض المشارك",
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "منصة متخصصة في دعم طلبة التمريض المشارك في الاردن للتحضير لامتحان الشامل و مزاولة المهنة",
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "نرافقك بخطوات ثابتة نحو اجتياز الامتحان الشامل و مزاولة المهنة عبر مواد تعليمية و شروحات مبسطة و نماذج اسئلة",
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "المنصة الاولى في الاردن المتخصصة في التمريض",
                                  textAlign: isMobile
                                      ? TextAlign.center
                                      : TextAlign.start,
                                  style: TextStyle(
                                    fontSize: isMobile ? 20 : 20,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Nunito",
                                    height: 1.2,
                                    color: const Color.fromARGB(255, 123, 9, 9),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 40),

                          // ===== BUTTON مع النص داخل الزر =====
                          Stack(
                            alignment: Alignment.center,
                            children: [
                        GestureDetector(
  onTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  },
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white, // خلفية الزر أبيض
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        width: 2,
        color: const Color.fromARGB(255, 168, 117, 117), // حواف ملونة
      ),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 140, 54, 54).withOpacity(0.3),
          spreadRadius: 1,
          blurRadius: 6,
          offset: const Offset(0, 3), // ظل خفيف
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min, // يقلل عرض الزر حسب المحتوى
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(
          Icons.login, // أيقونة صغيرة
          size: 18,
          color: Colors.black,
        ),
        SizedBox(width: 6), // مسافة بين الأيقونة والنص
        Text(
          'الدخول للمنصة',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),

                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
