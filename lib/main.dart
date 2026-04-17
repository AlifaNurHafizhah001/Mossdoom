import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';
import 'pages/welcome_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/produk_page.dart';
import 'pages/form_produk_page.dart';

void main() {
  runApp(const GronurApp());
}

class GronurApp extends StatelessWidget {
  const GronurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mossdoom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1A234E),
        scaffoldBackgroundColor: const Color(0xFFEDE6E2),
      ),
      // Halaman pertama
      home: const SplashScreen(),

      // Rute navigasi
      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/inventory': (context) => const ProdukPage(),
      },
    );
  }
}
