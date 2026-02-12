import 'package:flutter/material.dart';

class KucingSangGuruReadScreen extends StatelessWidget {
  const KucingSangGuruReadScreen({super.key});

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
                      'assets/images/kucing_1.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    // --- ISI CERITA ---
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: const [
                          Text(
                            'Suatu ketika di tanah mistis Lampung, hewan-hewan memiliki anugerah luar biasa berupa kemampuan untuk berbicara dan berpikir, yang memungkinkan mereka berinteraksi dengan pemikiran yang sama seperti manusia. Di antara mereka, kucing dihormati sebagai mentor bagi makhluk lainnya. Reputasinya yang cerdas, bijaksana, dan adil membuatnya menjadi sosok yang sangat dihormati dan dikagumi. Dengan sikapnya yang tenang dan kecerdasan yang tajam, kucing menjadi sosok yang membimbing, memberikan wawasan bagi mereka yang mencari pengetahuan dan petunjuk.',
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
                            'Kucing memiliki tiga murid: harimau yang perkasa, singa yang agung, dan anjing yang setia. Di antara makhluk perkasa ini, harimau menonjol sebagai yang paling cerdas. Penuh rasa ingin tahu, harimau selalu ingin tahu, menggali lebih dalam dari sekadar pelajaran dan mencari kebijaksanaan di setiap sudut.',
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
                      'assets/images/kucing_2.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    // --- LANJUTAN PARAGRAF ---
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: const [
                          Text(
                            'Suatu hari yang tak terlupakan, harimau mendekati kucing dan meminta pelajaran dalam memanjat pohon. Namun, kucing, yang tahu bahwa dirinya harus lebih bijaksana daripada harimau, enggan mengajarkan keterampilan ini. Untuk mengalihkan perhatian harimau, kucing menyarankan petualangan yang menyenangkan. Namun, harimau tetap gigih, terus mendesak kucing untuk mengajarkannya seni memanjat pohon.',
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
                            '"Mengapa kau ingin mempelajari ini?" tanya kucing itu. "Apakah akan digunakan untuk kebaikan atau keburukan?". "Untuk apa saja!" jawab harimau. "Pengetahuan seharusnya digunakan untuk tujuan yang mulia," ujar kucing dengan tegas. "Kau akan mengajarkannya atau tidak?" tantang harimau dengan nada mengancam.',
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
                            'Kucing itu, merasa terpojok oleh desakan harimau, tahu bahwa ia bukan tandingan bagi makhluk buas yang kuat itu. Jika ia dipaksa untuk mengajarkan keahlian tersebut, ia khawatir harimau akan menggunakannya secara tidak bijaksana. "Aku tidak akan mengajarimu," tegas kucing itu.',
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
                            'Kesabaran harimau pun habis. Dengan amarah yang meluap, ia mengejar kucing yang segera melarikan diri. Kejar-kejaran pun berlangsung dengan cepat dan sengit. Ketika mereka mendekati sebuah pohon besar yang menjulang tinggi, kucing itu melompat dengan anggun ke batangnya, mencakar permukaannya, dan memanjat hingga bertengger di dahan tinggi yang tak terjangkau. Harimau, yang terpesona oleh kelincahan kucing, hanya bisa menatap dengan takjub. Keterampilan yang sangat diinginkan harimau kini terpampang jelas di hadapannya.',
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
                            '"Itulah keahlian yang kucari!" raung harimau. "Ajarkan aku, atau aku akan membuatmu menyesal!". Namun kucing hanya mengibaskan ekornya dan berkata,"Sudah terlambat, karena kau telah menunjukkan niat aslimu. Pengetahuan yang diberikan kepada hati yang keliru hanya akan membawa keburukan."',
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
                            'Menyadari bahwa dirinya telah dikelabui, rasa malu memenuhi hati harimau. Amarahnya semakin membara, dan ia bersumpah dengan suara lantang: "Kalau aku tak bisa mengalahkan kucing itu, maka aku akan melakukan apa saja untuk menunjukkan bahwa aku lebih unggul darinya!". Telinga kucing itu berkedut saat mendengar ancaman harimau. Memahami betapa seriusnya situasi tersebut, kucing pun bertekad untuk tetap waspada sepanjang hidupnya. Sejak saat itu, setiap kali kucing membuang kotorannya, ia akan menguburnya di bawah lapisan tanah atau dedaunan, memastikan jejaknya tetap tersembunyi dari pandangan harimau.',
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
