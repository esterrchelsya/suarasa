import 'package:flutter/material.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6E8), // Warna dasar awal
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Pencapaian",
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Lora',
            fontWeight: FontWeight.bold,
            fontSize: 20, // Ukuran title yang lebih proporsional
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        physics: const BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 5),
          const Center(
            child: Text(
              "Sekarang anda telah mencapai:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'Lora',
                color: Color(0xFF795548), // Cokelat medium agar soft
              ),
            ),
          ),
          const SizedBox(height: 20),

          // --- BADGE UTAMA (VERSI RAMPING & FLAT) ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(
                0xFFFFE0B2,
              ), // Oranye pastel solid (Tanpa Gradasi)
              borderRadius: BorderRadius.circular(
                15,
              ), // Sudut lebih tegas namun halus
              border: Border.all(color: const Color(0xFFFFB74D), width: 1),
            ),
            child: Row(
              // Kembali ke Row agar tidak memakan banyak tempat
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.workspace_premium,
                  size: 32,
                  color: Color(0xFFB86E00),
                ),
                const SizedBox(width: 12),
                const Text(
                  "Pembaca Pemula",
                  style: TextStyle(
                    fontSize: 18, // Ukuran dikecilkan agar proporsional
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Lora',
                    color: Color(0xFF5D4037),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 40, thickness: 1, color: Color(0xFFE0D5C1)),

          // --- LIST PENCAPAIAN ---
          _achievementTile("Penikmat Cerita", 4, 5, Colors.brown),
          _achievementTile("Penjelajah Cerita", 4, 12, Colors.amber.shade700),
          _achievementTile("Penjaga Nusantara", 4, 20, Colors.green.shade600),
          _achievementTile("Sahabat Cerita", 4, 30, Colors.blue.shade600),
          _achievementTile("Pewaris Kisah", 4, 45, Colors.pink.shade400),
          _achievementTile("Legenda Hidup", 4, 60, Colors.cyan.shade600),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _achievementTile(
    String title,
    int current,
    int max,
    Color themeColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Icon Verified Tanpa Background Berlebihan
          Icon(Icons.verified, color: themeColor.withOpacity(0.8), size: 28),
          const SizedBox(width: 14),

          // Judul dan Progress
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Lora',
                      ),
                    ),
                    Text(
                      "$current/$max",
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: current / max,
                    minHeight: 5,
                    backgroundColor: Color(0xFFEEEEEE),
                    color: themeColor.withOpacity(0.5),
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
