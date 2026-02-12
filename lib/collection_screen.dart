import 'package:app_suarasa/pitung_read_screen.dart';
import 'package:app_suarasa/profile_screen.dart';
import 'package:app_suarasa/timun_mas_read_screen.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'malin_kundang_read_screen.dart';
import 'jaka_tarub_read_screen.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9e8d3),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // --- TAB HEADER DENGAN SHADOW ---
            Padding(
              padding: const EdgeInsets.only(left: 0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Text(
                  'Koleksi',
                  style: TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // --- GARIS PUTIH DENGAN SHADOW ---
            Container(
              height: 5,
              width: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- LIST KOLEKSI ---
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildCollectionCard(
                    context,
                    'Timun Mas',
                    'assets/images/timun_full.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TimunMasReadScreen(),
                        ),
                      );
                    },
                  ),
                  _buildCollectionCard(
                    context,
                    'Jaka Tarub',
                    'assets/images/jakatarub_full.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const JakaTarubReadScreen(),
                        ),
                      );
                    },
                  ),
                  _buildCollectionCard(
                    context,
                    'Si Pitung',
                    'assets/images/pitung_full.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SiPitungReadScreen(),
                        ),
                      );
                    },
                  ),
                  _buildCollectionCard(
                    context,
                    'Malin Kundang',
                    'assets/images/malin_full.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MalinKundangReadScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // --- BOTTOM NAVIGATION BAR (DISAMAKAN DENGAN HOMESCREEN) ---
      bottomNavigationBar: Container(
        height: 65, // Disamakan menjadi 65
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_rounded, false, () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
              );
            }),
            _navItem(Icons.book_outlined, true, () {}), // Aktif di Koleksi
            _navItem(Icons.person_outline_rounded, false, () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            }),
          ],
        ),
      ),
    );
  }

  // --- WIDGET NAV ITEM (DISAMAKAN DENGAN HOMESCREEN) ---
  Widget _navItem(IconData icon, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: active
            ? const BoxDecoration(
                color: Color(0xffe09126), // Oranye khas SuaRasa
                shape: BoxShape.circle,
              )
            : null,
        child: Icon(
          icon,
          color: active ? Colors.white : Colors.grey.shade400,
          size: 24, // Disamakan menjadi 24
        ),
      ),
    );
  }

  // --- WIDGET CARD KOLEKSI ---
  Widget _buildCollectionCard(
    BuildContext context,
    String title,
    String imagePath, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        height: 163,
        width: double.infinity,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                height: 163,
                fit: BoxFit.cover,
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: Container(
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.2)),
              ),
            ),
            Positioned(
              top: 20,
              left: 25,
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Lora',
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
