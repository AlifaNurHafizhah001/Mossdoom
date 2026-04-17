import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi palet warna premium
    const Color navyColor = Color(0xFF1A234E);
    const Color accentColor = Color(0xFFDCC9C0);

    return Scaffold(
      // Menggunakan extendBodyBehindAppBar agar gambar masuk ke area status bar
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. BACKGROUND IMAGE (Full Screen Background)
          Positioned.fill(
            child: Image.asset('assets/images/tas_hero.jpg', fit: BoxFit.cover),
          ),

          // 2. GRADIENT OVERLAY (Untuk memastikan teks terbaca & transisi mulus)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.3, 0.7, 1.0],
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.5),
                    navyColor, // Menutup rapat ke warna kartu di bawah
                  ],
                ),
              ),
            ),
          ),

          // 3. CONTENT AREA
          SafeArea(
            child: Column(
              children: [
                const Spacer(
                  flex: 3,
                ), // Memberi ruang agar gambar terlihat di atas
                // KARTU BAGIAN BAWAH
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 40,
                  ),
                  decoration: BoxDecoration(
                    color: navyColor.withOpacity(
                      0.95,
                    ), // Sedikit transparan agar 'deep'
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 30,
                        offset: const Offset(0, -10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Handle bar kecil di atas (Aesthetic touch)
                      Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Mini Subtitle
                      Text(
                        'PREMIUM COLLECTIONS',
                        style: TextStyle(
                          color: accentColor.withOpacity(0.8),
                          fontSize: 12,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Judul Utama
                      const Text(
                        'Welcome to Mossdoom',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Deskripsi dengan font yang lebih bersih
                      const Text(
                        'Elegance is not an option, it\'s a statement. Mossdoom is how you carry it—refined, confident, and unforgettable.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          height: 1.6,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // TOMBOL UTAMA
                      _buildMainButton(context, navyColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainButton(BuildContext context, Color navyColor) {
    return Container(
      width: double.infinity,
      height: 65,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, '/login'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: navyColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'GET STARTED',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
            SizedBox(width: 12),
            Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}
