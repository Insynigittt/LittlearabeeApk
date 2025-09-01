import 'package:flutter/material.dart';

class BermainPage extends StatefulWidget {
  const BermainPage({super.key});

  @override
  _BermainPageState createState() => _BermainPageState();
}

class _BermainPageState extends State<BermainPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'huruf': 'ب',
      'jawaban': 'baju',
      'pilihan': ['apel', 'baju', 'kuda'],
    },
    {
      'huruf': 'ت',
      'jawaban': 'tas',
      'pilihan': ['mobil', 'tas', 'pisang'],
    },
    {
      'huruf': 'ح',
      'jawaban': 'harimau',
      'pilihan': ['ikan', 'harimau', 'apel'],
    },
  ];

  int indexSoal = 0;
  String feedback = '';

  void cekJawaban(String dipilih) {
    final benar = soal[indexSoal]['jawaban'];
    setState(() {
      if (dipilih == benar) {
        feedback = 'Hebat! 🎉';
        Future.delayed(const Duration(seconds: 1), () {
          setState(() {
            indexSoal = (indexSoal + 1) % soal.length;
            feedback = '';
          });
        });
      } else {
        feedback = 'Ups, coba lagi!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = soal[indexSoal];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFE1BEE7), Color(0xFFFFFFFF)],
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Pilih gambar yang cocok dengan huruf ini:',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Baloo',
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        data['huruf'],
                        style: const TextStyle(
                          fontSize: 100,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Baloo',
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 30),
                      ...data['pilihan'].map<Widget>((item) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black87,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 32,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                            ),
                            onPressed: () => cekJawaban(item),
                            child: Text(
                              item.toString().toUpperCase(),
                              style: const TextStyle(
                                fontSize: 24,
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
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Baloo',
                          color: feedback == 'Hebat! 🎉'
                              ? Colors.green
                              : Colors.redAccent,
                        ),
                      ),
                    ],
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
