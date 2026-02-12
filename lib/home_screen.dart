import 'package:flutter/material.dart';
import 'user_state.dart';
import 'profile_screen.dart';
import 'collection_screen.dart';
import 'legenda_screen.dart';
import 'dongeng_screen.dart';
import 'fabel_screen.dart';
import 'sage_screen.dart';
import 'mite_screen.dart';
import 'malin_kundang_screen.dart';
import 'timun_mas_screen.dart';
import 'pitung_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9e8d3),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),

              // --- HEADER ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ValueListenableBuilder<String>(
                    valueListenable: UserState.userName,
                    builder: (context, fullName, child) {
                      String firstName = fullName.trim().split(' ').first;
                      return Text(
                        'Halo, $firstName!',
                        style: const TextStyle(
                          fontFamily: 'Lora',
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      );
                    },
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    ),
                    child: ValueListenableBuilder<String?>(
                      valueListenable: UserState.profileImage,
                      builder: (context, imagePath, child) {
                        return CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(
                            imagePath ??
                                "https://i.ibb.co.com/xtfRkRxN/Timun-Mas.jpg",
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              _buildSearchBar(),
              const SizedBox(height: 30),

              const Text(
                'Kategori',
                style: TextStyle(
                  fontFamily: 'Lora',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              _buildCategoryList(context),

              const SizedBox(height: 15),

              const Text(
                'Cerita Terpopuler',
                style: TextStyle(
                  fontFamily: 'Lora',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              _buildStoryCard(
                context,
                title: 'Malin Kundang',
                loc: 'Sumatera Barat',
                imgPath: 'assets/images/malin.png',
                rating: 4,
                views: '1.2rb',
                screen: const MalinKundangScreen(),
              ),
              _buildStoryCard(
                context,
                title: 'Timun Mas',
                loc: 'Jawa Tengah',
                imgPath: 'assets/images/timun.png',
                rating: 4,
                views: '972',
                screen: const TimunMasScreen(),
              ),
              _buildStoryCard(
                context,
                title: 'Si Pitung',
                loc: 'DKI Jakarta',
                imgPath: 'assets/images/pitung.png',
                rating: 3,
                views: '837',
                screen: const SiPitungScreen(),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // --- SEARCH BAR (REVISI FINAL: PRESISI TENGAH) ---
  Widget _buildSearchBar() {
    return Container(
      height: 50,
      padding: const EdgeInsets.only(left: 20, right: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(
                fontFamily: 'Lora',
                fontSize: 15,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                hintText: 'Telusuri',
                hintStyle: const TextStyle(
                  fontFamily: 'Lora',
                  color: Colors.grey,
                  fontSize: 18,
                ),
                border: InputBorder.none,
                isDense: true, // Membuat field lebih ringkas
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                ), // Memberikan ruang vertikal yang sama atas-bawah
              ),
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Color(0xFFD9912D),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.search, color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }

  // --- CATEGORY LIST ---
  Widget _buildCategoryList(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _categoryItem(
            context,
            'assets/images/legenda.png',
            'Legenda',
            const LegendaScreen(),
          ),
          _categoryItem(
            context,
            'assets/images/dongeng.png',
            'Dongeng',
            const DongengScreen(),
          ),
          _categoryItem(
            context,
            'assets/images/fabel.png',
            'Fabel',
            const FabelScreen(),
          ),
          _categoryItem(
            context,
            'assets/images/sage.png',
            'Sage',
            const SageScreen(),
          ),
          _categoryItem(
            context,
            'assets/images/mite.png',
            'Mite',
            const MiteScreen(),
          ),
        ],
      ),
    );
  }

  Widget _categoryItem(
    BuildContext context,
    String img,
    String label,
    Widget target,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => target),
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 70,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Image.asset(img, fit: BoxFit.contain),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Lora',
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- STORY CARD ---
  Widget _buildStoryCard(
    BuildContext context, {
    required String title,
    required String loc,
    required String imgPath,
    required int rating,
    required String views,
    required Widget screen,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imgPath,
              width: 70,
              height: 95,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  loc,
                  style: const TextStyle(
                    fontFamily: 'Lora',
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    ...List.generate(
                      5,
                      (index) => Icon(
                        Icons.star,
                        size: 14,
                        color: index < rating
                            ? Colors.orange
                            : Colors.grey.shade300,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.visibility_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      views,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 115,
                  height: 28,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => screen),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffa3b18a),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Baca Sekarang',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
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

  // --- BOTTOM NAV ---
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 65,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_rounded, true, () {}),
          _navItem(
            Icons.book_outlined,
            false,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CollectionScreen()),
            ),
          ),
          _navItem(
            Icons.person_outline_rounded,
            false,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: active
            ? const BoxDecoration(
                color: Color(0xffe09126),
                shape: BoxShape.circle,
              )
            : null,
        child: Icon(
          icon,
          color: active ? Colors.white : Colors.grey.shade400,
          size: 24,
        ),
      ),
    );
  }
}
