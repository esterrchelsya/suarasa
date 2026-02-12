import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class MalinKundangReadScreen extends StatefulWidget {
  const MalinKundangReadScreen({super.key});

  @override
  State<MalinKundangReadScreen> createState() => _MalinKundangReadScreenState();
}

class _MalinKundangReadScreenState extends State<MalinKundangReadScreen> {
  // --- LOGIKA AUDIO (Sama dengan Jaka Tarub) ---
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _audioPlayer.onDurationChanged.listen((d) => setState(() => _duration = d));
    _audioPlayer.onPositionChanged.listen((p) => setState(() => _position = p));
    _audioPlayer.onPlayerComplete.listen((event) {
      setState(() {
        isPlaying = false;
        _position = Duration.zero;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _toggleAudio() async {
    if (isPlaying) {
      await _audioPlayer.stop(); // Reset ke awal saat dimatikan
      setState(() {
        isPlaying = false;
        _position = Duration.zero;
      });
    } else {
      try {
        // Pastikan file malin_kundang.mp3 ada di folder assets/audio/
        await _audioPlayer.play(AssetSource('audio/malin_kundang.mp3'));
        setState(() => isPlaying = true);
      } catch (e) {
        debugPrint("Error: $e");
      }
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    return "${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // --- APP BAR ---
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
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

                // --- ISI CERITA LENGKAP ---
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/malin_1.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Dahulu kala, disebuah desa nelayan, lebih tepatnya di Air Manis, Sumatra Barat, hiduplah seorang anak laki-laki yang bernama Malin bersama dengan ibunya yang bernama Mande Rubayah. Sang ayah telah lama pergi dan meninggalkan mereka berdua hidup hanya berdua saja. Malin tumbuh menjadi anak yang cerdas dan pemberani, meskipun sedikit nakal, Malin sering mengejar ayam dan memukul mereka dengan sapu. Suatu hari, ketika sedang mengejar ayam, Malin terjatuh, tangannya terbentur batu, dan hal ini membuat tangannya terluka dan meninggalkan sebuah bekas luka.',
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
                                'Selain itu, oleh sang ibu, Malin sering “dikundang-kundang” atau dibawa kemana saja, dari situlah Malin mendapatkan panggilan baru yaitu Malin Kundang. Setelah mulai beranjak dewasa, Malin Kundang berpikir untuk mencari keberuntungan dengan pergi ke negeri seberang dengan harapan nantinya bisa kembali ke kampung halaman dengan menjadi seorang saudagar kaya raya.',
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
                                'Tekad Malin Kundang semakin kuat karena tertarik dengan ajakan seorang nakhoda kapal dagang yang dulunya miskin, namun kini sudah menjadi kaya raya. Malin Kundang pun menceritakan niatnya kepada sang ibu, namun pada awalnya sang ibu tidak mengizinkannya untuk pergi. Keputusan Mande Rubayah tersebut bukan tanpa alasan, hal tersebut karena dirinya takut Malin Kundang akan menjadi seperti ayahnya yang telah pergi dan tidak pernah kembali lagi. Namun karena kegigihan Malin Kundang, Mande Rubayah akhirnya mengizinkan.',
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
                                'Mande Rubayah juga berpesan kepada Malin Kundang, “Anakku, jika engkau sudah berhasil dan menjadi orang yang hidup berkucupan, jangan lupa dengan ibumu dan kampung halamanmu ini nak” pesan Mande Rubayah kepada Malin Kundang. Meski dengan berat hati, Mande Rubayah akhirnya mengizinkan anaknya untuk pergi berlayar dan meninggalkan dirinya di desa tersebut.',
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

                        Image.asset(
                          'assets/images/malin_2.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Malin Kundang pun berangkat berlayar. Di kapal tersebut dirinya dikenal sangat rajin dan pekerja keras. Ketika sedang berlayar, ternyata terjadi sebuah kejadian buruk menimpa kapal sehingga ia terdampar di sebuah pantai. Warga desa di pantai tersebut menyambut dan membantu Malin Kundang untuk tinggal dan bekerja di sana.',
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
                                'Malin Kundang adalah pribadi yang sangat rajin, dia mengolah tanah desa dengan subur dan membuatnya dirinya menjadi pria yang sukses. Kesuksesan Malin Kundang juga bisa dilihat ketika dirinya memiliki 100 orang pekerja dan sejumlah kapal dagang miliknya sendiri. Setelah berhasil menjadi orang sukses, Malin Kundang kemudian menikahi seorang putri cantik yang merupakan anak dari seorang saudagar kaya raya.',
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
                                'Seiring berjalannya waktu, Malin Kundang bersama sang istri dan beberapa orang anak buah kapal berlayar menggunakan kapal besar mereka. Setelah berlayar, tanpa disadari kapal mereka berlabuh di suatu pulau yang merupakan kampung halaman Malin Kundang. Melihat ada kapal besar yang berlabuh, banyak warga desa yang menghampiri dan berkumpul di tepi pantai karena ingin menyambut kapal yang dikira dimiliki seorang sultan atau pangeran itu.',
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

                        Image.asset(
                          'assets/images/malin_3.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Dari kejauhan, terlihat sepasang pemuda dan pemudi yang berada di anjungan kapal tersebut. Setibanya kapal tersebut berlabuh di pulau yang merupakan kampung halaman Malin, Mande Rubayah yang menyadari pemuda tersebut adalah Malin Kundang segera berlari ke kapal tersebut. Setelah berhasil melihat putranya dari dekat, Mande Rubayah semakin yakin bahwa pemuda tersebut adalah Malin Kundang ketika melihat bekas luka di lengan pemuda itu dan seketika itu juga dia memeluknya. Mande Rubayah kemudian berkata, “Malin Kundang, anakku, mengapa kau pergi begitu lama tanpa mengirimkan kabar?” kata Mande Rubayah sambil memeluk Malin Kundang.',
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
                                'Namun ternyata, Malin Kundang malah segera melepaskan pelukan tersebut dan mendorong ibunya hingga terjatuh sambil berkata “Wanita tidak tahu diri, sembarangan saja mengaku sebagai ibuku”. Malin Kundang berpura-pura tidak mengenal ibunya, karena malu melihat ibunya yang sudah tua dan hanya memakai baju yang compang-camping.',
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
                                'Istri Malin Kundang juga terkejut melihat seorang wanita tua berpakaian compang-camping memeluk suaminya sambil mengatakan dirinya adalah ibu Malin Kundang, karena selama ini Malin Kundang mengatakan bahwa kedua orang tuanya adalah bangsawan dan sudah lama meninggal. “Wanita itu ibumu?,” tanya istrinya kepada Malin Kundang. “Tidak, dia hanya seorang pengemis yang pura-pura mengaku sebagai ibuku agar mendapatkan hartaku,” sahut Malin Kundang.',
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
                                'Malin Kundang tidak mengakui Mande Rubayah sebagai ibunya dan mengatakan bahwa ibunya tidak seperti Mande Rubayah yang kotor dan miskin. Setelah kejadian itu, Malin Kundang memerintahkan istri dan anak buahnya untuk bergegas segera kembali ke kapal dan bersiap untuk kembali berlayar.',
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
                                'Akibat didorong oleh Malin Kundang, sang ibu yang sudah tua renta terkapar di pasir pantai sambil menangis dan sakit hati hingga pingsan. Setelah dirinya sadar, dia hanya tertinggal seorang diri di pantai dan para warga desa yang tadinya berkumpul sudah meninggalkannya. Mande Rubayah juga melihat dari kejauhan kapal Malin Kundang bersama istri dan anak buahnya sudah pergi berlayar jauh dari pantai. Sambil menangis Mande Rubayah berlutut dan berdoa mengangkat tangannya untuk berdoa kepada Tuhan. Mande Rubayah berdoa jika pemuda tersebut bukanlah Malin Kundang, maka dirinya akan memaafkannya, namun jika pemuda tersebut adalah Malin Kundang, maka dirinya ingin mengutuknya menjadi batu.',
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

                        Image.asset(
                          'assets/images/malin_4.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Seketika langit diatas kapal Malin Kundang dan rombongannya yang tadinya cerah berubah menjadi gelap. Hujan juga turun dengan deras disertai dengan badai. Kapal Malin Kundang dan rombongannya pun hancur berkeping-keping karena tersambar petir. Setelah kapal tersebut hancur, keesokan harinya puing-puing kapal tersapu ombak, dan diantara puing-puing tersebut terdapat sebuah batu yang berbentuk seperti seorang manusia yang menunduk bersimpuh. Masyarakat sekitar mempercayai bahwa batu tersebut adalah tubuh Malin Kundang.',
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

                        // --- TAMAT ---
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(30, 40, 30, 30),
                          color: const Color(0xfff9e8d3),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Tamat',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontFamily: 'Lora',
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff4a4a4a),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Transform.translate(
                                offset: const Offset(15, 0),
                                child: Image.asset(
                                  'assets/images/logosuarasa.png',
                                  width: 112,
                                ),
                              ),
                              const SizedBox(height: 60),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // --- PLAYER UI ---
            isPlaying ? _buildStickyPlayer() : _buildPlayButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayButton() {
    return Positioned(
      bottom: 25,
      right: 25,
      child: FloatingActionButton.extended(
        onPressed: _toggleAudio,
        backgroundColor: const Color(0xFFD9912D),
        icon: const Icon(
          Icons.play_arrow_rounded,
          color: Colors.white,
          size: 30,
        ),
        label: const Text(
          'Dengarkan',
          style: TextStyle(
            fontFamily: 'Lora',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildStickyPlayer() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: 85,
        decoration: BoxDecoration(
          color: const Color(0xFFD9912D),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: _toggleAudio,
              icon: const Icon(
                Icons.stop_circle,
                color: Colors.white,
                size: 45,
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: Text(
                      'Malin Kundang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Lora',
                      ),
                    ),
                  ),
                  Slider(
                    min: 0,
                    max: _duration.inSeconds.toDouble() > 0
                        ? _duration.inSeconds.toDouble()
                        : 1.0,
                    value: _position.inSeconds.toDouble(),
                    activeColor: Colors.white,
                    inactiveColor: Colors.white30,
                    onChanged: (value) async {
                      await _audioPlayer.seek(Duration(seconds: value.toInt()));
                    },
                  ),
                ],
              ),
            ),
            Text(
              _formatDuration(_position),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
