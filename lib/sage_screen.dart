import 'package:app_suarasa/pitung_screen.dart';
import 'package:flutter/material.dart';

class SageScreen extends StatelessWidget {
  const SageScreen({super.key});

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
            color: const Color.fromARGB(1000, 92, 64, 51),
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
                    'assets/images/sage.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 15),
                // Deskripsi
                const Expanded(
                  child: Text(
                    'Sage merupakan cerita yang memadukan unsur sejarah dengan unsur-unsur fantastis. Kisah ini berfokus pada tokoh pahlawan atau figur bersejarah yang diceritakan memiliki kekuatan luar biasa.',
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
                _buildSageCard(
                  context,
                  title: 'Si Pitung',
                  location: 'DKI Jakarta',
                  imagePath: 'assets/images/sagepitung.png',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SiPitungScreen()),
                    );
                  },
                ),
                _buildSageCard(
                  context,
                  title: 'Joko Tingkir',
                  location: 'Jawa Tengah',
                  imagePath: 'assets/images/sagejokotingkir.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaTobaScreen()));
                  },
                ),
                _buildSageCard(
                  context,
                  title: 'Ciung Wanara',
                  location: 'Jawa Barat',
                  imagePath: 'assets/images/sageciung.png',
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => const BacaSangkuriangScreen()));
                  },
                ),
                _buildSageCard(
                  context,
                  title: 'Airlangga',
                  location: 'Jawa Timur',
                  imagePath: 'assets/images/sageairlangga.png',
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
  Widget _buildSageCard(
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
                      backgroundColor: const Color(0xff5c4033),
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
