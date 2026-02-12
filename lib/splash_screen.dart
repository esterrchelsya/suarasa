import 'package:flutter/material.dart';
import 'dart:async';
import 'package:app_suarasa/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;
  late Animation<Offset> _topCircleAnimation;
  late Animation<Offset> _bottomCircleAnimation;

  @override
  void initState() {
    super.initState();

    // Setup Animasi (Durasi 2 detik)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Animasi Logo: Muncul membesar dengan efek memantul (Elastic)
    _logoScaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    // Animasi Logo: Fade In
    _logoOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    // Animasi Background: Lingkaran masuk dari pojok
    _topCircleAnimation = Tween<Offset>(
      begin: const Offset(-1.5, -1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _bottomCircleAnimation = Tween<Offset>(
      begin: const Offset(1.5, 1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    // Mulai Animasi
    _controller.forward();

    // Timer Navigasi (3 Detik)
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => WelcomeScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Pastikan background putih agar bersih
      body: Stack(
        children: [
          // Lingkaran Atas Kiri (Dianimasikan)
          SlideTransition(
            position: _topCircleAnimation,
            child: Stack(
              children: [
                Positioned(
                  top: -50,
                  left: -50,
                  child: CircleAvatar(
                    radius: 100,
                    backgroundColor: const Color(0xFFB86E00).withOpacity(0.9),
                  ),
                ),
                Positioned(
                  top: -20,
                  left: -80,
                  child: CircleAvatar(
                    radius: 120,
                    backgroundColor: const Color(0xFFFFE0B2).withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),

          // Lingkaran Bawah Kanan (Dianimasikan)
          SlideTransition(
            position: _bottomCircleAnimation,
            child: Stack(
              children: [
                Positioned(
                  bottom: -80,
                  right: -50,
                  child: CircleAvatar(
                    radius: 120,
                    backgroundColor: const Color(0xFFB86E00).withOpacity(0.9),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  right: -100,
                  child: CircleAvatar(
                    radius: 140,
                    backgroundColor: const Color(0xFFFFE0B2).withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),

          // Logo Tengah (Scale & Fade)
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _logoOpacityAnimation.value,
                  child: Transform.scale(
                    scale: _logoScaleAnimation.value,
                    child: child,
                  ),
                );
              },
              child: Image.asset('assets/images/logosuarasa.png', width: 250),
            ),
          ),
        ],
      ),
    );
  }
}
