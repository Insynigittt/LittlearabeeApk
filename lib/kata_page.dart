import 'package:flutter/material.dart';

class KataPage extends StatefulWidget {
  const KataPage({super.key});

  @override
  _KataPageState createState() => _KataPageState();
}

class _KataPageState extends State<KataPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'gambar': 'assets/images/kucing.png',
      'jawaban': 'قِطٌّ',
      'pilihan': ['قِطٌّ', 'كِتَابٌ', 'كَلْبٌ'],
    },
    {
      'gambar': 'assets/images/bola.png',
      'jawaban': 'كُرَةٌ',
      'pilihan': ['كُرَةٌ', 'سَيَّارَةٌ', 'حِذَاءٌ'],
    },
    {
      'gambar': 'assets/images/roti.png',
      'jawaban': 'خُبْزٌ',
      'pilihan': ['مَاءٌ', 'خُبْزٌ', 'عَصِيرٌ'],
    },
  ];

  int indexSoal = 0;
  String feedback = '';

  void cekJawaban(String dipilih) {
    final benar = soal[indexSoal]['jawaban'];
    setState(() {
      if (dipilih == benar) {
        feedback = 'Bagus! 🎉';
        Future.delayed(const Duration(seconds: 1), () {
          setState(() {
            indexSoal = (indexSoal + 1) % soal.length;
            feedback = '';
          });
        });
      } else {
        feedback = 'Coba lagi ya!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = soal[indexSoal];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: const Text('Tebak Kata'),
        backgroundColor: Colors.orangeAccent,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'Gambar apa ini dalam Bahasa Arab?',
              style: TextStyle(fontSize: 20, fontFamily: 'Baloo'),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Image.asset(
              data['gambar'],
              height: 150,
            ),
            const SizedBox(height: 30),
            ...data['pilihan'].map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => cekJawaban(item),
                  child: Text(
                    item.toString(),
                    style: const TextStyle(fontSize: 22, fontFamily: 'Baloo'),
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 20),
            Text(
              feedback,
              style: TextStyle(
                fontSize: 18,
                color: feedback == 'Bagus! 🎉' ? Colors.green : Colors.red,
                fontFamily: 'Baloo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
