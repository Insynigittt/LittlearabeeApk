import 'package:flutter/material.dart';

class AngkaPage extends StatelessWidget {
  static const List<Map<String, String>> angkaArab = [
    {'angka': '١', 'label': 'Satu'},
    {'angka': '٢', 'label': 'Dua'},
    {'angka': '٣', 'label': 'Tiga'},
    {'angka': '٤', 'label': 'Empat'},
    {'angka': '٥', 'label': 'Lima'},
    {'angka': '٦', 'label': 'Enam'},
    {'angka': '٧', 'label': 'Tujuh'},
    {'angka': '٨', 'label': 'Delapan'},
    {'angka': '٩', 'label': 'Sembilan'},
    {'angka': '١٠', 'label': 'Sepuluh'},
  ];

  const AngkaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Belajar Angka Arab',
          style: TextStyle(fontFamily: 'Baloo'),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        leading: const BackButton(color: Colors.white),
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFE0F7FA),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: angkaArab.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final item = angkaArab[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.teal[100],
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item['angka']!,
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Baloo',
                        color: Colors.teal[800],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['label']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: 'Baloo',
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
