import 'package:app_suarasa/register_screen.dart';
import 'package:app_suarasa/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SuaRasaApp());
}

class SuaRasaApp extends StatelessWidget {
  const SuaRasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background
      backgroundColor: const Color(0xfffdf8f3),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Judul Utama
                Text(
                  'Selamat Datang di\nSuaRasa!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff4c3d13),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 12),

                // Tagline
                Text(
                  'Menyatu lewat kisah,\nmengenal lewat rasa',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 16,
                    color: const Color(0xFF8B7355),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),

                // --- BAGIAN LOGO ---
                Column(
                  children: [
                    Image.asset(
                      'assets/images/logosuarasa.png',
                      width: 250,
                      height: 250,
                      fit: BoxFit.contain, // Memastikan gambar proporsional
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
                const SizedBox(height: 20),

                // Tombol Mulai
                SizedBox(
                  width: 200,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffbb6b00),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'MULAI',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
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
