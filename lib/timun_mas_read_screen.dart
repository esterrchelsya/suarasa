import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class TimunMasReadScreen extends StatefulWidget {
  const TimunMasReadScreen({super.key});

  @override
  State<TimunMasReadScreen> createState() => _TimunMasReadScreenState();
}

class _TimunMasReadScreenState extends State<TimunMasReadScreen> {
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
        await _audioPlayer.play(AssetSource('audio/timun_mas.mp3'));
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

                // --- SCROLL CERITA ---
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/timun_1.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Di sebuah desa yang subur, hiduplah seorang janda tua bernama Mbok Srini. Setiap hari, ia bekerja di ladang, namun hidupnya terasa hampa karena ia tidak memiliki anak. Rasa kesepian membuatnya sering menangis dan berdoa, berharap keajaiban datang menghampirinya. Suatu hari, datanglah raksasa mengerikan bernama Buto Ijo ke ladangnya. Buto Ijo memiliki niat jahat, ia tahu keinginan Mbok Srini. Dengan suara menggelegar, ia berkata, "Aku tahu apa yang kau inginkan. Aku bisa memberimu seorang anak, tapi dengan satu syarat. Saat anak itu berusia enam belas tahun, aku akan datang untuk menjadikannya santapan."',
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
                                'Meskipun takut, Mbok Srini yang sudah sangat putus asa menyetujuinya. Ia berpikir akan ada cara untuk menyelamatkan anaknya kelak. Buto Ijo memberinya biji mentimun. "Tanamlah ini," katanya, lalu pergi meninggalkan Mbok Srini. Mbok Srini segera menanam biji itu. Tidak lama kemudian, sebuah tanaman mentimun tumbuh dengan sangat cepat. Dari semua buahnya, hanya ada satu buah yang sangat besar, berkilauan seperti emas. Saat Mbok Srini membelah mentimun itu, ia menemukan seorang bayi perempuan di dalamnya. Dengan penuh kebahagiaan, ia menamai anak itu Timun Mas.',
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
                          'assets/images/timun_2.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: const [
                              Text(
                                'Tahun demi tahun berlalu, Timun Mas tumbuh menjadi gadis yang cantik, cerdas, dan penuh kasih sayang. Namun, kebahagiaan Mbok Srini selalu diiringi rasa cemas karena perjanjiannya dengan Buto Ijo. Ia tidak sanggup membayangkan harus menyerahkan putri yang dicintainya.',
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
                                'Menjelang ulang tahun Timun Mas yang keenam belas, Mbok Srini memutuskan untuk mencari cara agar Timun Mas selamat. Ia pergi ke gunung dan bertemu seorang pertapa sakti. Mbok Srini menceritakan semua kisahnya. Pertapa itu merasa iba dan memberinya empat kantong kecil berisi biji mentimun, jarum, garam, dan terasi. "Berikan ini pada Timun Mas," kata pertapa itu. "Jika Buto Ijo mengejarnya, suruh ia melemparkan satu per satu."',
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
                                'Pada hari ulang tahun Timun Mas, Buto Ijo datang dengan raut wajah menyeramkan. "Sudah waktunya, Mbok Srini! Serahkan anak itu!" teriaknya. Mbok Srini mendorong Timun Mas untuk lari. "Larilah, Nak! Larilah sejauh mungkin!" serunya sambil memberikan bungkusan dari pertapa. ',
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
                                'Timun Mas berlari sekuat tenaga. Buto Ijo mengejarnya dengan langkah lebar. Saat jarak mereka semakin dekat, Timun Mas teringat pesan ibunya. Ia melemparkan kantong pertama berisi biji mentimun. Ajaib, biji-biji itu langsung tumbuh menjadi ladang mentimun yang sangat lebat dan menjerat Buto Ijo. Namun, raksasa itu berhasil merobek-robek tanaman itu dan kembali mengejar. Saat Buto Ijo semakin dekat, Timun Mas melemparkan kantong kedua berisi jarum. Ribuan jarum itu seketika berubah menjadi hutan bambu yang tajam dan lebat. Kaki Buto Ijo terluka, tapi ia berhasil melewatinya.',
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
                                'Timun Mas terus berlari hingga mencapai sungai. Ia melemparkan kantong ketiga berisi garam. Seketika, air sungai berubah menjadi lautan lumpur panas. Buto Ijo berteriak kesakitan, namun ia berhasil melewati lautan lumpur itu.',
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
                                'Kini, Timun Mas sudah kelelahan dan hanya memiliki satu kantong terakhir. Saat Buto Ijo tepat di belakangnya, Timun Mas melemparkan kantong berisi terasi. Ajaib, terasi itu berubah menjadi lautan lahar yang mendidih. Buto Ijo yang tidak menyadarinya, terperosok dan tenggelam ke dalam lahar panas itu. Ia berteriak kesakitan hingga akhirnya lenyap selamanya.',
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
                          'assets/images/timun_3.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: const Text(
                            'Timun Mas akhirnya selamat. Ia kembali ke rumah dan memeluk ibunya. "Ibu, aku berhasil!" ucapnya. Mereka pun hidup bahagia, tanpa lagi dihantui ketakutan dan ancaman dari Buto Ijo.',
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 16,
                              height: 1.6,
                              color: Color(0xff4a4a4a),
                            ),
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
                      'Timus Mas',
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
