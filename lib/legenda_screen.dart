import 'package:app_suarasa/malin_kundang_screen.dart';
import 'package:flutter/material.dart';

class LegendaScreen extends StatelessWidget {
  const LegendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9e8d3),
      body: Column(
        children: [
          // --- CUSTOM APP BAR ---
          Container(
            padding: const EdgeInsets.only(top: 30, left: 10, bottom: 6),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
                const Text(
                  'Legenda',
                  style: TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // --- GREEN HEADER BOX ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: const Color.fromARGB(
              255,
              91,
              140,
              96,
            ), // Hijau sesuai gambar
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  padding: const EdgeInsets.all(12), // Kecilkan padding-nya
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(
                      12,
                    ), // Sesuaikan radius agar proposional
                  ),
                  child: Image.asset(
                    'assets/images/legenda.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 15),
                // Deskripsi
                const Expanded(
                  child: Text(
                    'Legenda merupakan cerita rakyat yang dipercaya mengisahkan asal-usul suatu tempat, benda, dan peristiwa di masa lampau.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontFamily: 'Lora',
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // --- LIST CERITA LEGENDA ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildLegendaCard(
                  context,
                  title: 'Malin Kundang',
                  location: 'Sumatera Barat',
                  imagePath: 'assets/images/legendamalin.png',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MalinKundangScreen(),
                      ),
                    );
                  },
                ),
                _buildLegendaCard(
                  context,
                  title: 'Danau Toba',
                  location: 'Sumatera Utara',
                  imagePath: 'assets/images/legendatoba.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaTobaScreen()));
                  },
                ),
                _buildLegendaCard(
                  context,
                  title: 'Sangkuriang',
                  location: 'Jawa Barat',
                  imagePath: 'assets/images/legendasangkuriang.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaSangkuriangScreen()));
                  },
                ),
                _buildLegendaCard(
                  context,
                  title: 'Roro Jonggrang',
                  location: 'Daerah Istimewa Yogyakarta',
                  imagePath: 'assets/images/legendaroro.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaRoroScreen()));
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET CARD HELPER ---
  Widget _buildLegendaCard(
    BuildContext context, {
    required String title,
    required String location,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Gambar Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              imagePath,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 15),
          // Info Teks & Tombol
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  location,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 10),
                // Tombol Baca Sekarang
                SizedBox(
                  height: 35,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff7fb685),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Baca Sekarang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
