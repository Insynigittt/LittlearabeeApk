import 'package:flutter/material.dart';

class HarokatPage extends StatelessWidget {
  static const List<Map<String, String>> harokatList = [
    {'simbol': 'َ', 'nama': 'Fathah', 'contoh': 'بَ'},
    {'simbol': 'ِ', 'nama': 'Kasrah', 'contoh': 'بِ'},
    {'simbol': 'ُ', 'nama': 'Dhammah', 'contoh': 'بُ'},
  ];

  const HarokatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Belajar Harokat',
          style: TextStyle(fontFamily: 'Baloo'),
        ),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),
      backgroundColor: const Color(0xFFE3F2FD), 
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          itemCount: harokatList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final item = harokatList[index];
            return GestureDetector(
              onTap: () {
                // TODO: Tambahkan audio harokat nanti
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.lightBlue[100],
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(2, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        item['simbol']!,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                          fontFamily: 'Baloo',
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item['nama']!,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Baloo',
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Contoh: ${item['contoh']}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontFamily: 'Baloo',
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
