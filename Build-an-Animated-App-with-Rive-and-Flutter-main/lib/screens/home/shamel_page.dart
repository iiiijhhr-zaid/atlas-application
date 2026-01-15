import 'package:flutter/material.dart';
import 'nathri_page.dart';
import 'quiz_page.dart';

class ShamelPage extends StatelessWidget {
  const ShamelPage({super.key});

  // menuCard الجديدة
  Widget menuCard({
    required bool isMobile,
    required String title,
    required String image,
    required Color color,
    required BuildContext context,
    required Widget nextPage,
  }) {
    return GestureDetector(
      onTap: () => _showCodeDialog(context, nextPage),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isMobile ? 80 : 150,
              height: isMobile ? 80 : 150,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(4),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 14 : 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCodeDialog(BuildContext context, Widget page) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF12153A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        title: const Text(
          'ادخال الرمز',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          maxLength: 10,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'ادخل رمز مكون من 10 أرقام',
            hintStyle: TextStyle(color: Color.fromARGB(179, 0, 15, 113)),
            counterText: '',
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white54),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.blueAccent),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'إلغاء',
              style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black87,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              if (controller.text.length == 10) {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => page),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('الرمز يجب أن يكون 10 أرقام'),
                  ),
                );
              }
            },
            child: const Text(
              'تأكيد',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 700;

    final List<Map<String, dynamic>> menuItems = [
      {'title': 'نظري', 'image': 'assets/backgrounds/a7.jfif', 'color': const Color.fromARGB(120, 21, 22, 110), 'page': const NathriPage()},
      {'title': 'عملي', 'image': 'assets/backgrounds/a4.jfif', 'color': const Color.fromARGB(120, 22, 7, 78), 'page': const ShamelPage()},
      {'title': 'متوقع أسئلة شامل\nمع شرح', 'image': 'assets/backgrounds/a6.jfif', 'color': const Color.fromARGB(120, 20, 8, 67), 'page': const ShamelPage()},
      {'title': 'اختبار أسئلة', 'image': 'assets/backgrounds/a5.jfif', 'color': const Color.fromARGB(120, 10, 10, 60), 'page': const QuizPage()},
    ];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/backgrounds/a16.jfif'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      'شامل',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ===== Grid 2x2 =====
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: menuItems.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: isMobile ? 0.9 : 1.1,
                    ),
                    itemBuilder: (context, index) {
                      final item = menuItems[index];
                      return menuCard(
                        isMobile: isMobile,
                        title: item['title'],
                        image: item['image'],
                        color: item['color'],
                        context: context,
                        nextPage: item['page'],
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
