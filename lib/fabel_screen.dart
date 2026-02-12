import 'package:app_suarasa/kucing_sang_guru_screen.dart';
import 'package:flutter/material.dart';

class FabelScreen extends StatelessWidget {
  const FabelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9e8d3),
      body: Column(
        children: [
          // --- CUSTOM APP BAR ---
          Container(
            padding: const EdgeInsets.only(top: 30, left: 10, bottom: 10),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
                const Text(
                  'Fabel',
                  style: TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // --- HEADER BOX ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: const Color.fromARGB(1000, 186, 121, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
                    'assets/images/fabel.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 15),
                // Deskripsi
                const Expanded(
                  child: Text(
                    'Fabel merupakan cerita rakyat yang menggunakan tokoh binatang yang bisa berbicara dan bertindak layaknya manusia. Alur ceritanya fokus pada perilaku para binatang.',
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

          // --- LIST CERITA ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildFabelCard(
                  context,
                  title: 'Kucing Sang Guru',
                  location: '',
                  imagePath: 'assets/images/fabelkucing.png',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => KucingSangGuruScreen(),
                      ),
                    );
                  },
                ),
                _buildFabelCard(
                  context,
                  title: 'Kancil dan Buaya',
                  location: '',
                  imagePath: 'assets/images/fabelkancilbuaya.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaTobaScreen()));
                  },
                ),
                _buildFabelCard(
                  context,
                  title: 'Kera dan Buaya',
                  location: '',
                  imagePath: 'assets/images/fabelkera.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaSangkuriangScreen()));
                  },
                ),
                _buildFabelCard(
                  context,
                  title: 'Kancil dan Siput',
                  location: '',
                  imagePath: 'assets/images/fabelkancilsiput.png',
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
  Widget _buildFabelCard(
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
                      backgroundColor: const Color(0xffba7900),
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
