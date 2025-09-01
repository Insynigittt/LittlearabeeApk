import 'package:flutter/material.dart';

class HurufPage extends StatelessWidget {
  static const List<Map<String, String>> hurufHijaiyah = [
    {'huruf': 'ا'},
    {'huruf': 'ب'},
    {'huruf': 'ت'},
    {'huruf': 'ث'},
    {'huruf': 'ج'},
    {'huruf': 'ح'},
    {'huruf': 'خ'},
    {'huruf': 'د'},
    {'huruf': 'ذ'},
    {'huruf': 'ر'},
    {'huruf': 'ز'},
    {'huruf': 'س'},
    {'huruf': 'ش'},
    {'huruf': 'ص'},
    {'huruf': 'ض'},
    {'huruf': 'ط'},
    {'huruf': 'ظ'},
    {'huruf': 'ع'},
    {'huruf': 'غ'},
    {'huruf': 'ف'},
    {'huruf': 'ق'},
    {'huruf': 'ك'},
    {'huruf': 'ل'},
    {'huruf': 'م'},
    {'huruf': 'ن'},
    {'huruf': 'هـ'},
    {'huruf': 'و'},
    {'huruf': 'ي'},
  ];

  const HurufPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Belajar Huruf Hijaiyah',
          style: TextStyle(fontFamily: 'Baloo'),
        ),
        backgroundColor: Colors.orangeAccent,
        foregroundColor: Colors.white,
        leading: const BackButton(color: Colors.white),
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFFFF8E1), 
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: hurufHijaiyah.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final item = hurufHijaiyah[index];
            return GestureDetector(
              onTap: () {
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.orange[100],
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
                  child: Text(
                    item['huruf']!,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Baloo',
                      color: Colors.brown[800],
                    ),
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
