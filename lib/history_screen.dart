import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  // Logika transisi warna yang kaya (6 tahap)
  Color _getDetailedProgressColor(double progress) {
    if (progress >= 1.0) return const Color(0xFF2E7D32); // Hijau Tua
    if (progress >= 0.8) return const Color(0xFF4CAF50); // Hijau
    if (progress >= 0.6) return const Color(0xFFCDDC39); // Hijau Lime
    if (progress >= 0.4) return const Color(0xFFFFB300); // Oranye Kuning
    if (progress >= 0.2) return const Color(0xFFFB8C00); // Oranye
    return const Color(0xFFD32F2F); // Merah (Baru Mulai)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6E8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Riwayat Bacaan",
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Lora',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        physics: const BouncingScrollPhysics(),
        children: [
          _buildHistoryItem(
            "Si Pitung",
            "DKI Jakarta",
            0.75,
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMRceSGQDUAfQyPxNc3HlkJQVwB_4M-s6Y4g&s",
          ),
          _buildHistoryItem(
            "Malin Kundang",
            "Sumatera Barat",
            0.45,
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzI-qgUmZvZolTk5SxyWFPfJ0lxP5UFoakFw&s",
          ),
          _buildHistoryItem(
            "Sangkuriang",
            "Jawa Barat",
            1.0,
            "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1b/Sangkuriang.jpg/800px-Sangkuriang.jpg",
          ),
          _buildHistoryItem(
            "Bawang Merah \n& Bawang Putih",
            "Riau",
            0.15,
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6-N3_zXU6u-n5C8IeE-A_7BvL-u-qW9pW-A&s",
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(
    String title,
    String region,
    double progress,
    String imageUrl,
  ) {
    Color dynamicColor = _getDetailedProgressColor(progress);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Gambar Format Portrait
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              imageUrl,
              width: 85,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 85,
                height: 120,
                color: Colors.grey.shade200,
                child: const Icon(Icons.book, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Informasi Konten
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Lora',
                    color: Color(0xFF3E2723),
                  ),
                ),
                Text(
                  region,
                  style: const TextStyle(
                    fontSize: 13,
                    fontFamily: 'Lora',
                    color: Colors.grey,
                  ),
                ),

                // Jarak proporsional ke area progress
                const SizedBox(height: 18),

                // Baris Label Progres & Angka Persentase (Sejajar)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Progres Baca",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.black45,
                        fontFamily: 'Lora',
                      ),
                    ),
                    Text(
                      "${(progress * 100).toInt()}%",
                      style: TextStyle(
                        fontSize: 13,
                        color: dynamicColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Lora',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // Progress Bar Ramping
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: const Color(0xFFF2EAE4),
                    color: dynamicColor,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
