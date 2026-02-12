import 'package:app_suarasa/jaka_tarub_screen.dart';
import 'package:flutter/material.dart';

class MiteScreen extends StatelessWidget {
  const MiteScreen({super.key});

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
                  'Sage',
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
            color: const Color.fromARGB(1000, 75, 19, 110),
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
                    'assets/images/mite.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 15),
                // Deskripsi
                const Expanded(
                  child: Text(
                    'Mite adalah cerita rakyat yang berhubungan erat dengan kepercayaan, roh, dewa, atau fenomena supernatural.',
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
                _buildMiteCard(
                  context,
                  title: 'Jaka Tarub',
                  location: 'Jawa Tengah',
                  imagePath: 'assets/images/mitejakatarub.png',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => JakaTarubScreen(),
                      ),
                    );
                  },
                ),
                _buildMiteCard(
                  context,
                  title: 'Nyi Roro Kidul',
                  location: 'Pulau Jawa',
                  imagePath: 'assets/images/mitenyirorokidul.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaTobaScreen()));
                  },
                ),
                _buildMiteCard(
                  context,
                  title: 'Dewi Sri',
                  location: 'Jawa dan Bali',
                  imagePath: 'assets/images/mitedewisri.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaSangkuriangScreen()));
                  },
                ),
                _buildMiteCard(
                  context,
                  title: 'Batu Menangis',
                  location: 'Kalimantan Barat',
                  imagePath: 'assets/images/mitebatu.png',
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
  Widget _buildMiteCard(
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
                      backgroundColor: const Color(0xff8e5eb6),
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
