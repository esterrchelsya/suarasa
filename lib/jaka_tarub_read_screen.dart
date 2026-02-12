import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class JakaTarubReadScreen extends StatefulWidget {
  const JakaTarubReadScreen({super.key});

  @override
  State<JakaTarubReadScreen> createState() => _JakaTarubReadScreenState();
}

class _JakaTarubReadScreenState extends State<JakaTarubReadScreen> {
  // --- LOGIKA AUDIO ---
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
      await _audioPlayer.stop();
      setState(() {
        isPlaying = false;
        _position = Duration.zero;
      });
    } else {
      try {
        await _audioPlayer.play(AssetSource('audio/jaka_tarub.mp3'));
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

                // --- ISI CERITA ---
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/jaka_1.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Dahulu kala, di sebuah desa, hiduplah seorang pemuda bernama Jaka Tarub. Ia dikenal berparas tampan, tetapi memiliki sifat yang kurang baik. Jaka Tarub tinggal bersama ibunya yang sudah tua, Mbok Rondo Tarub, dan sehari-hari mereka hidup dengan berburu. Suatu sore, Jaka Tarub pergi ke hutan untuk berburu. Saat ia sedang mengintai buruan, ia mendengar suara riuh dari sebuah telaga. Ia mengendap-endap dan melihat tujuh bidadari cantik sedang mandi di sana. Mereka semua meletakkan selendang yang mereka gunakan untuk terbang di atas bebatuan.',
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
                                'Jaka Tarub melihat kesempatan itu. Ia mengambil salah satu selendang dan menyembunyikannya. Setelah selesai mandi, keenam bidadari lainnya mengambil selendang mereka dan terbang kembali ke kayangan. Namun, satu bidadari tidak dapat menemukan selendangnya. "Di mana selendangku?" tangis bidadari itu. "Aku tidak bisa pulang!"',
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
                          'assets/images/jaka_2.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Jaka Tarub keluar dari persembunyiannya dan berpura-pura iba. "Wahai bidadari cantik, jangan bersedih. Namaku Jaka Tarub. Jika kau tidak bisa kembali, tinggallah di rumahku. Ibuku akan menerimamu”. Bidadari itu, yang bernama Nawang Wulan, tidak punya pilihan lain. Ia menerima tawaran Jaka Tarub dan ikut pulang ke rumah. Nawang Wulan akhirnya menikah dengan Jaka Tarub. Mereka hidup rukun dan dikaruniai seorang putri bernama Nawangsih.',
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
                                'Nawang Wulan adalah istri yang sangat baik. Ia memiliki kesaktian, ia bisa memasak nasi yang cukup untuk sekeluarga hanya dengan sebutir beras. Untuk menjaga kesaktiannya, ia berpesan kepada Jaka Tarub. "Mas, aku mohon, jangan sekali-kali membuka tutup penanak nasi ini saat aku sedang memasak. Jika kau membukanya, kesaktianku akan hilang," pinta Nawang Wulan.',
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
                                'Namun, rasa penasaran Jaka Tarub tidak tertahankan. Suatu hari, saat Nawang Wulan pergi ke ladang, ia diam-diam membuka tutup penanak nasi. Ia terkejut melihat hanya ada sebutir nasi di dalamnya. Sejak saat itu, kesaktian Nawang Wulan hilang. Ia harus menanak nasi seperti orang biasa, yang membuat persediaan beras mereka cepat habis.',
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
                                'Saat mengambil beras dari lumbung, Nawang Wulan menemukan selendangnya yang terselip di antara tumpukan padi. Ia langsung sadar bahwa suaminya yang telah mencurinya. "Kau pembohong, Mas! Ternyata kau yang mencuri selendangku!" teriak Nawang Wulan dengan kecewa. "Kau telah mengkhianati kepercayaanku. Aku tidak bisa lagi tinggal di sini."',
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
                      'Jaka Tarub',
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
