import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Inisialisasi Kontroler Animasi (Durasi 2 detik)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Animasi Memudar (0.0 ke 1.0)
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // Animasi Skala (Membesar perlahan dari 0.8 ke 1.0)
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    // Jalankan Animasi
    _controller.forward();

    // Berpindah ke Welcome Page setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/welcome');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Jangan lupa hapus controller biar gak memori leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE6E2), // Nude Cream Mossdoom
      body: Stack(
        children: [
          // Background Variasi (Opsional: kasih gradasi halus di pojok)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.5),
                    const Color(0xFFEDE6E2),
                  ],
                  center: Alignment.center,
                  radius: 1.0,
                ),
              ),
            ),
          ),

          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // LOGO UTAMA
                    Image.asset(
                      'assets/images/logo_mossdoom.png',
                      width: 180,
                      height: 180,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20),
                    // TEKS BRAND DENGAN SPACING LEBAR (Luxury Style)
                    const Text(
                      "M O S S D O O M",
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: 6,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFF1A234E), // Navy Blue Mossdoom
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Loading Indicator tipis di bawah (Biar user tau aplikasi gak nge-freeze)
          const Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1A234E)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
