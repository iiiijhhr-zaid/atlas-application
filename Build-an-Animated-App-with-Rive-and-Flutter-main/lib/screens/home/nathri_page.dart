import 'package:flutter/material.dart';

class NathriPage extends StatelessWidget {
  const NathriPage({super.key});

  // ===== Widget عنصر القائمة =====
  Widget menuItem({
    required String title,
    required String image,
    required Color color,
    required double width,
    required double height,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(40),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 30, offset: Offset(0, 8)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 20,
            bottom: 20,
            child: Container(
              width: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 8)),
                ],
              ),
              padding: const EdgeInsets.all(6),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(left: 180, right: 20),
              child: Center(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 700;
    final double cardHeight = isMobile ? 220 : 300;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // ===== الخلفية =====
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/backgrounds/a16.jfif'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'نظري',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // ===== عناصر القائمة =====
                    menuItem(
                      title: 'أساسيات تمريض',
                      image: 'assets/backgrounds/a10.jfif',
                      color: const Color.fromARGB(120, 21, 22, 110),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'تمريض صحة البالغين',
                      image: 'assets/backgrounds/a12.jfif',
                      color: const Color.fromARGB(120, 22, 7, 78),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'تمريض نسائية',
                      image: 'assets/backgrounds/a8.jfif',
                      color: const Color.fromARGB(120, 20, 8, 67),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'تمريض الصحة النفسية',
                      image: 'assets/backgrounds/a9.jfif',
                      color: const Color.fromARGB(120, 10, 10, 60),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'التغذية',
                      image: 'assets/backgrounds/a13.jfif',
                      color: const Color.fromARGB(120, 15, 20, 90),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'الأطفال',
                      image: 'assets/backgrounds/a11.jfif',
                      color: const Color.fromARGB(120, 8, 8, 60),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'التنشئة',
                      image: 'assets/backgrounds/a14.jfif',
                      color: const Color.fromARGB(120, 18, 10, 70),
                      width: double.infinity,
                      height: cardHeight,
                    ),
                    menuItem(
                      title: 'صحة المجتمع',
                      image: 'assets/backgrounds/a15.jfif',
                      color: const Color.fromARGB(120, 20, 15, 80),
                      width: double.infinity,
                      height: cardHeight,
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
