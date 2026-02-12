import 'package:flutter/material.dart';

class SiPitungReadScreen extends StatelessWidget {
  const SiPitungReadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // --- APP BAR ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              width: double.infinity,
              color: const Color(0xfff9e8d3),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // --- SCROLL CERITA ---
            Expanded(
              // Memenuhi sisa layar agar bisa di-scroll
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // --- GAMBAR PEMBUKA ---
                    Image.asset(
                      'assets/images/pitung_1.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    // --- ISI CERITA ---
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: const [
                          Text(
                            'Di sebuah kampung bernama Rawa Belong, hiduplah seorang pemuda bernama Pitung. Ia adalah anak dari pasangan Bapak Pinang dan Ibu Pinah. Sejak kecil, Pitung dikenal sebagai pemuda yang rajin mengaji dan memiliki hati yang mulia. Ia belajar ilmu bela diri atau silat kepada Haji Naipin, seorang guru silat terkenal di kampungnya. Berkat ketekunan dan kesabarannya, Pitung tumbuh menjadi pemuda yang sangat jago silat.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Suatu hari, Pitung menyaksikan banyak ketidakadilan di sekitarnya. Penjajah Belanda dan para centengnya (antek-antek Belanda) bertindak sewenang-wenang. Mereka sering merampas hasil panen petani dan memalak para saudagar kecil. Pitung merasa muak dengan kondisi tersebut. Dengan bekal ilmu silatnya, ia mulai melawan.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Awalnya, Pitung merampok para saudagar kaya yang menjadi kaki tangan Belanda. Namun, hasil rampokan itu tidak ia nikmati sendiri. Uang, emas, dan harta benda lainnya ia bagikan kepada rakyat miskin, anak yatim, dan orang-orang yang tertindas. Aksi-aksinya ini membuat nama Pitung terkenal. Bagi rakyat kecil, ia adalah pahlawan yang melindungi mereka. Sebaliknya, bagi Belanda dan centeng-centengnya, Pitung adalah penjahat yang harus segera ditangkap.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // --- GAMBAR DI TENGAH CERITA ---
                    Image.asset(
                      'assets/images/pitung_2.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    // --- LANJUTAN PARAGRAF ---
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: const [
                          Text(
                            'Pihak Belanda, yang dipimpin oleh seorang Schout (sebutan untuk kepala polisi) bernama Hinne, berusaha keras menangkap Pitung. Namun, mereka selalu gagal. Pitung memiliki ilmu yang tinggi, ia sangat lihai dalam bersembunyi dan bergerak cepat. Setiap kali disergap, Pitung selalu berhasil lolos. Hal ini membuat Belanda frustrasi.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Karena tidak kunjung berhasil, Schout Hinne mencari cara licik untuk mengalahkan Pitung. Ia menyadari bahwa Pitung tidak akan pernah bisa ditangkap jika masih memiliki kesaktian. Hinne lalu mencari tahu rahasia kelemahan Pitung. Ia menyuap teman dekat Pitung untuk mengorek informasi. Akhirnya, diketahui bahwa kesaktian Pitung berasal dari lisan (doa) yang ia panjatkan dan air wudu yang selalu membasahi tubuhnya. Selain itu, ada versi yang menyebutkan bahwa kekebalan Pitung hilang jika ia tidak sholat dan ada juga yang mengatakan ia kebal kecuali jika dilumpuhkan dengan telur busuk.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Dengan informasi tersebut, Belanda menyusun rencana. Mereka menculik dan menyandera orang tua Pitung, Bapak Pinang dan Ibu Pinah, serta guru silatnya, Haji Naipin. Mendengar kabar itu, Pitung merasa sedih dan marah. Ia tidak bisa tinggal diam. Pitung datang untuk menyelamatkan mereka. Namun, kali ini ia tidak berhati-hati.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),

                    // --- GAMBAR DI TENGAH CERITA ---
                    Image.asset(
                      'assets/images/pitung_3.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    // --- LANJUTAN PARAGRAF ---
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: const [
                          Text(
                            'Dalam pertempuran sengit, Pitung berhasil membebaskan orang-orang terkasihnya. Namun, ia disergap dan dilumpuhkan oleh telur busuk. Ada juga versi lain yang mengatakan ia ditembak dengan peluru emas. Pitung yang sudah tidak berdaya akhirnya tertangkap. Tubuhnya diseret ke hadapan Schout Hinne dan tewas.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Kematian Pitung membuat rakyat sedih, namun kisah kepahlawanannya tetap hidup dan menjadi inspirasi. Pitung dikenang sebagai sosok Robin Hood dari Betawi yang membela kaum lemah dan melawan penindasan.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // --- BAGIAN TAMAT ---
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                        top: 35,
                        bottom: 20,
                        left: 30,
                        right: 30,
                      ),
                      color: const Color(0xfff9e8d3),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Tamat',
                            style: TextStyle(
                              fontSize: 24,
                              fontFamily: 'Lora',
                              fontWeight: FontWeight.w600,
                              color: Color(0xff4a4a4a),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            children: [
                              Transform.translate(
                                offset: const Offset(20, 0),
                                child: Image.asset(
                                  'assets/images/logosuarasa.png',
                                  width: 112,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
