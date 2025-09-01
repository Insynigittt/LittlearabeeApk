import 'package:flutter/material.dart';

class LatihanPage extends StatefulWidget {
  const LatihanPage({super.key});

  @override
  _LatihanPageState createState() => _LatihanPageState();
}

class _LatihanPageState extends State<LatihanPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'pertanyaan': 'Huruf apa setelah ب ?',
      'pilihan': ['ت', 'ح', 'ث'],
      'jawaban': 'ت',
    },
    {
      'pertanyaan': 'Huruf apa sebelum ك ?',
      'pilihan': ['ق', 'ل', 'ف'],
      'jawaban': 'ق',
    },
    {
      'pertanyaan': 'Mana huruf ج ?',
      'pilihan': ['ج', 'ح', 'خ'],
      'jawaban': 'ج',
    },
  ];

  int indeksSoal = 0;
  String feedback = '';

  void cekJawaban(String dipilih) {
    final jawabanBenar = soal[indeksSoal]['jawaban'];
    setState(() {
      if (dipilih == jawabanBenar) {
        feedback = 'Benar 🎉';
        Future.delayed(const Duration(seconds: 1), () {
          setState(() {
            indeksSoal = (indeksSoal + 1) % soal.length;
            feedback = '';
          });
        });
      } else {
        feedback = 'Coba lagi 😅';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = soal[indeksSoal];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          data['pertanyaan'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Baloo',
                            color: Colors.brown,
                          ),
                        ),
                        const SizedBox(height: 30),
                        ...data['pilihan'].map<Widget>((pilihan) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 32,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 3,
                              ),
                              onPressed: () => cekJawaban(pilihan),
                              child: Text(
                                pilihan,
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Baloo',
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                        const SizedBox(height: 24),
                        Text(
                          feedback,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Baloo',
                            color: feedback == 'Benar 🎉'
                                ? Colors.green
                                : Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
