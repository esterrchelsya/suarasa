import 'home_screen.dart';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F2),
      body: SingleChildScrollView(
        // Agar bisa di-scroll jika layar kecil
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // --- LOGO ---
              Image.asset(
                'assets/images/logosuarasa.png',
                width: 180,
                height: 180,
              ),
              const SizedBox(height: 20),

              // --- TAB DAFTAR / MASUK ---
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'DAFTAR',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffbb6b00),
                          ),
                        ),
                        Container(
                          height: 3,
                          color: const Color(0xffbb6b00),
                          margin: const EdgeInsets.only(top: 5),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          const Text(
                            'MASUK',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffbb6b00),
                            ),
                          ),
                          Container(
                            height: 1,
                            color: Colors.grey.shade400,
                            margin: const EdgeInsets.only(top: 5),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // --- INPUT FIELDS ---
              customTextField(Icons.person, "Nama Pengguna"),
              const SizedBox(height: 15),
              customTextField(Icons.email, "Email"),
              const SizedBox(height: 15),
              customTextField(Icons.lock, "Kata Sandi", isPassword: true),

              const SizedBox(height: 30),

              // --- TOMBOL DAFTAR ---
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffbb6b00),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    },
                    child: const Text(
                      'DAFTAR',
                      style: TextStyle(
                        fontFamily: 'poppins',
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- DIVIDER "ATAU" ---
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "atau",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 20),

              // --- SOSIAL MEDIA ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Tombol Google
                  _socialButton('assets/images/googlelogo.png'),
                  const SizedBox(width: 20),
                  // Tombol Facebook
                  _socialButton('assets/images/facebooklogo.png'),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi pembantu agar tidak ngetik ulang
  Widget _socialButton(String assetPath) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Image.asset(assetPath, width: 30, height: 30),
      ),
    );
  }

  // Widget tambahan untuk merapikan input field
  Widget customTextField(
    IconData icon,
    String hint, {
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: Icon(icon, color: const Color(0xFF4B3920)),
        suffixIcon: isPassword
            ? const Icon(Icons.visibility, color: Colors.grey)
            : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
