import 'package:flutter/material.dart';
import 'package:app_suarasa/malin_kundang_read_screen.dart';

class MalinKundangScreen extends StatefulWidget {
  const MalinKundangScreen({super.key});

  @override
  State<MalinKundangScreen> createState() => _MalinKundangScreenState();
}

class _MalinKundangScreenState extends State<MalinKundangScreen> {
  bool isBookmarked = false;
  int _selectedRating = 0;

  // --- REVISI POPUP PENILAIAN (Hanya bagian ini yang diupdate strukturnya) ---
  void _showRatingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Penilaian Anda',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Lora',
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(thickness: 1, color: Colors.grey),
                    const SizedBox(height: 15),
                    const Text(
                      'Seberapa suka anda dengan cerita ini?',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return GestureDetector(
                          onTap: () =>
                              setDialogState(() => _selectedRating = index + 1),
                          child: Icon(
                            index < _selectedRating
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            size: 45,
                            color: index < _selectedRating
                                ? const Color(0xffd9912d)
                                : Colors.grey[300],
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Terima kasih atas penilaian Anda!',
                              ),
                              backgroundColor: Color(0xff333333),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff7fb685),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Kirim Penilaian',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xfffdf5eb),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // --- APP BAR (Kembali ke layout awalmu) ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCircleIcon(
                      Icons.arrow_back_ios_new,
                      () => Navigator.pop(context),
                    ),
                    Row(
                      children: [
                        _buildRatingButton(),
                        const SizedBox(width: 12),
                        _buildBookmarkIcon(),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // --- BAGIAN HERO (Kembali ke desain awalmu) ---
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    width: screenWidth * 0.72,
                    height: 340,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xff9c860d).withOpacity(0.15),
                          blurRadius: 25,
                          offset: const Offset(0, 15),
                        ),
                      ],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/malin_awal.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -60,
                    child: Container(
                      width: screenWidth * 0.85,
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 15,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Malin Kundang',
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.location_on_rounded,
                                size: 16,
                                color: Color(0xffd9912d),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Sumatera Barat',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xfff3f3f3),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Legenda',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 100),

              // --- SEKSI SEKILAS CERITA (Kembali ke desain awalmu) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xffd9912d).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.auto_stories_rounded,
                            size: 24,
                            color: Color(0xff9c860d),
                          ),
                        ),
                        const SizedBox(width: 15),
                        const Text(
                          'Sekilas Cerita',
                          style: TextStyle(
                            fontFamily: 'Lora',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff333333),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Di tepian laut, seorang ibu menanti dengan doa yang tak pernah padam. Namun angin membawa pulang seorang anak yang lupa pada pelukan asalnya. Malin Kundang adalah kisah tentang cinta yang abadi, tapi juga luka yang tak terobati.',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.8,
                        color: Color(0xff4a4a4a),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // --- TOMBOL BACA (Kembali ke desain awalmu) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MalinKundangReadScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffe09126),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 8,
                      shadowColor: const Color(0xffe09126).withOpacity(0.4),
                    ),
                    child: const Text(
                      'Mulai Membaca',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // --- HELPER COMPONENTS (Kembali ke style awalmu) ---
  Widget _buildCircleIcon(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, size: 18, color: Colors.black87),
        onPressed: onTap,
      ),
    );
  }

  Widget _buildRatingButton() {
    return GestureDetector(
      onTap: () => _showRatingDialog(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xffd9912d).withOpacity(0.5)),
        ),
        child: const Text(
          'Beri Penilaian',
          style: TextStyle(
            color: Color(0xffd9912d),
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildBookmarkIcon() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: IconButton(
        icon: Icon(
          isBookmarked
              ? Icons.bookmark_rounded
              : Icons.bookmark_outline_rounded,
          color: isBookmarked ? const Color(0xffd9912d) : Colors.black87,
        ),
        onPressed: () {
          setState(() => isBookmarked = !isBookmarked);
          if (isBookmarked) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text(
                  'Ditambah ke Koleksi',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                backgroundColor: const Color(0xff333333),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
