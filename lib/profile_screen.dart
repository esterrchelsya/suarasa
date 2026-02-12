import 'package:flutter/material.dart';
import 'user_state.dart'; // IMPORT WAJIB: Jembatan data ke Home
import 'history_screen.dart';
import 'achievement_screen.dart';
import 'collection_screen.dart';
import 'home_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Daftar pilihan gambar profil (URL)
  final List<String> availableProfiles = [
    "https://i.ibb.co.com/xtfRkRxN/Timun-Mas.jpg",
    "https://i.ibb.co.com/LXkrb9x1/Malin-Kundang.jpg",
    "https://i.ibb.co.com/C3vfPtpb/Gatot-Kaca.jpg",
    "https://i.ibb.co.com/vvsFXDkc/Bawang-Merah.jpg",
    "https://i.ibb.co.com/tpLNt00K/Sangkuriang.jpg",
    "https://i.ibb.co.com/v47sKXQT/Dewi-Sri.jpg",
  ];

  // --- FUNGSI EDIT NAMA ---
  void _showEditNameDialog() {
    TextEditingController nameController = TextEditingController(
      text: UserState.userName.value,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFF6E8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Ubah Nama",
          style: TextStyle(fontFamily: 'Lora', fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: nameController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "Masukkan nama lengkap",
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.trim().isNotEmpty) {
                UserState.userName.value = nameController.text; // Update Global
              }
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB86E00),
            ),
            child: const Text("Simpan", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // FUNGSI PEMILIH FOTO (MODAL)
  void _showProfilePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 75, left: 20, right: 20),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFF6E8),
              borderRadius: BorderRadius.circular(25),
            ),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Pilih Foto Profil",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Lora',
                    color: Color(0xFF5D4037),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 200,
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                    itemCount: availableProfiles.length,
                    itemBuilder: (context, index) {
                      return ValueListenableBuilder<String?>(
                        valueListenable: UserState.profileImage,
                        builder: (context, currentImg, child) {
                          bool isSelected =
                              currentImg == availableProfiles[index];
                          return GestureDetector(
                            onTap: () {
                              UserState.profileImage.value =
                                  availableProfiles[index];
                              Navigator.pop(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xffe09126)
                                      : Colors.transparent,
                                  width: 3,
                                ),
                              ),
                              child: CircleAvatar(
                                backgroundImage: NetworkImage(
                                  availableProfiles[index],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9e8d3),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Profil",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Lora',
                ),
              ),
              const SizedBox(height: 30),

              // --- AVATAR SECTION ---
              Center(
                child: Stack(
                  children: [
                    ValueListenableBuilder<String?>(
                      valueListenable: UserState.profileImage,
                      builder: (context, currentImg, child) {
                        return CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage: currentImg != null
                                ? NetworkImage(currentImg)
                                : const AssetImage('assets/images/profile.png')
                                      as ImageProvider,
                          ),
                        );
                      },
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => _showProfilePicker(context),
                        child: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: const Color(0xFFB86E00),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // --- NAMA USER (KLIK UNTUK EDIT) ---
              GestureDetector(
                onTap: _showEditNameDialog, // Menampilkan Dialog Edit
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.emoji_events, color: Colors.brown),
                    const SizedBox(width: 6),
                    ValueListenableBuilder<String>(
                      valueListenable: UserState.userName,
                      builder: (context, name, child) {
                        return Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Lora',
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.edit,
                      size: 16,
                      color: Colors.grey,
                    ), // Indikator bisa di-edit
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // --- MENU CARD ---
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    _menuItem(
                      context,
                      Icons.history,
                      "Riwayat Bacaan",
                      const HistoryScreen(),
                    ),
                    const SizedBox(height: 12),
                    _menuItem(
                      context,
                      Icons.workspace_premium,
                      "Pencapaian",
                      const AchievementScreen(),
                    ),
                    const SizedBox(height: 12),
                    _logoutButton(context),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // --- WIDGET HELPERS (MENU) ---
  Widget _menuItem(
    BuildContext context,
    IconData icon,
    String title,
    Widget target,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => target),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFF2EAE4),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(icon, size: 26, color: const Color(0xFF5D4037)),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Lora',
                ),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFE26D6D),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: const [
              SizedBox(width: 16),
              Icon(Icons.logout, color: Colors.white),
              SizedBox(width: 16),
              Text(
                "Keluar Akun",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Lora',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- BOTTOM NAV (SUDAH DISAMAKAN) ---
  Widget _buildBottomNav(BuildContext context) {
    return Container(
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
          _navItem(Icons.book_outlined, false, () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const CollectionScreen()),
            );
          }),
          _navItem(
            Icons.person_outline_rounded,
            true,
            () {},
          ), // Aktif di Profil
        ],
      ),
    );
  }

  // --- NAV ITEM (SUDAH DISAMAKAN) ---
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
}
