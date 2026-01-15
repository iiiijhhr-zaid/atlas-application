import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'shamel_page.dart';
import 'Muzawala_Page.dart';
import 'competition_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showCodeDialog(BuildContext context, Widget page) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF12153A),
          title: const Text(
            'ادخال الرمز',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            maxLength: 10,
            decoration: const InputDecoration(
              hintText: 'ادخل رمز مكون من 10 أرقام',
              counterText: '',
              hintStyle: TextStyle(color: Colors.white54),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء', style: TextStyle(color: Colors.white)),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.length == 10) {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => page),
                  );
                }
              },
              child: const Text(
                'تأكيد',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ================== UI ==================

  Widget neonSearchBar(bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: isMobile ? 50 : 60,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFF7F00FF), Color(0xFF00E5FF)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.cyanAccent.withOpacity(0.6),
            blurRadius: 20,
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 10),
          Text('Search...', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget neonIcon({required IconData icon, required VoidCallback onTap, required bool isMobile}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        width: isMobile ? 20 : 50,
        height: isMobile ? 20 : 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFF7F00FF), Color(0xFF00E5FF)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.cyanAccent.withOpacity(0.6),
              blurRadius: 15,
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: isMobile ? 20 : 28),
      ),
    );
  }

 // ===== تعريف menuCard مع imageSize و fontSize =====
Widget menuCard({
  required bool isMobile,
  required String title,
  required String image,
  required VoidCallback onTap,
  required Color color,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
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
          // ===== الصورة =====
          Container(
            width: isMobile ? 80 : 150,   // حجم الصورة يتغير حسب الجهاز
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
          
          // ===== النص =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 14 : 24,  // حجم النص يتغير حسب الجهاز
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}



  // ================== BUILD ==================

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 700;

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
                  padding: EdgeInsets.all(isMobile ? 16 : 24),
                  child: Column(
                    children: [
                      // ================= HEADER =================
                      Container(
                        padding: EdgeInsets.all(isMobile ? 16 : 24),
                        decoration: const BoxDecoration(
                          color: Color.fromARGB(120, 1, 6, 54),
                        ),
                        child: Column(
                          children: [
                            neonSearchBar(isMobile),
                            Row(
                              children: [
                                // ===== اللوجو =====
                                Container(
                                  width: isMobile ? 60 : 90,
                                  height: isMobile ? 60 : 90,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.cyanAccent, width: 3),
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/backgrounds/a17.jfif',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // ===== العنوان والنص =====
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Al-Atlas',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: isMobile ? 15 : 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'RN – Majed Abu Shairah',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: isMobile ? 12 : 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    neonIcon(
                                      icon: Icons.camera_alt,
                                      isMobile: isMobile,
                                      onTap: () => _openLink(
                                          'https://www.instagram.com/trn_majed.abushairah'),
                                    ),
                                    neonIcon(
                                      icon: Icons.facebook,
                                      isMobile: isMobile,
                                      onTap: () => _openLink(
                                          'https://www.facebook.com/groups/729100441741746/'),
                                    ),
                                    neonIcon(
                                      icon: Icons.phone,
                                      isMobile: isMobile,
                                      onTap: () => _openLink('tel:+962796072245'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ================= MENUS (2x2) =================
                    GridView(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
   crossAxisCount: 2,          // دائمًا 2 عمود على الموبايل والتابلت
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
    childAspectRatio: isMobile ? 0.9 : 1.1, // أعلى شوي للعمودي
  ),
  children: [
    menuCard(
      isMobile: isMobile,
      title: 'شامل',
      image: 'assets/backgrounds/a2.jfif',
      color: const Color.fromARGB(120, 21, 22, 110),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ShamelPage()),
      ),
    ),
    menuCard(
      isMobile: isMobile,
      title: 'مزاولة المهنة',
      image: 'assets/backgrounds/a3.jfif',
      color: const Color.fromARGB(120, 22, 7, 78),
      onTap: () => _showCodeDialog(context, const MuzawalaPage()),
    ),
    menuCard(
      isMobile: isMobile,
      title: 'تنافس + اعلان مفتوح',
      image: 'assets/backgrounds/a1.jfif',
      color: const Color.fromARGB(120, 20, 8, 67),
      onTap: () => _showCodeDialog(context, const CompetitionPage()),
    ),
    menuCard(
      isMobile: isMobile,
      title: 'شرح تجريبي (مجاني)',
      image: 'assets/backgrounds/a18.jfif',
      color: const Color.fromARGB(120, 22, 7, 78),
      onTap: () => _showCodeDialog(context, const MuzawalaPage()),
    ),
  ],
),


                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
