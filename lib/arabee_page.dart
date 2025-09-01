import 'package:flutter/material.dart';
import 'huruf_page.dart';
import 'kata_page.dart';
import 'angka_page.dart';

class ArabeePage extends StatefulWidget {
  const ArabeePage({super.key});

  @override
  State<ArabeePage> createState() => _ArabeePageState();
}

class _ArabeePageState extends State<ArabeePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _tapController;

  @override
  void initState() {
    super.initState();
    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.95,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _tapController.dispose();
    super.dispose();
  }

  void _onTapDown() => _tapController.reverse();
  void _onTapUp() => _tapController.forward();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFE0F7FA),
                  Color(0xFFB2EBF2),
                  Color(0xFFFFFFFF),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.black,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Halo, Aku Arabee!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Baloo',
                      color: Color(0xFF00796B), 
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Image.asset('assets/images/arabee_maskot.png', height: 160),
                  const SizedBox(height: 16),
                  Text(
                    'Assalamu’alaikum teman-teman!\nYuk belajar sambil bermain bersama Arabee 🐝',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Baloo',
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildAnimatedButton(
                        context,
                        'Huruf',
                        Colors.lightBlueAccent,
                        const HurufPage(),
                      ),
                      _buildAnimatedButton(
                        context,
                        'Kata',
                        Colors.teal[400],
                        const KataPage(),
                      ),
                      _buildAnimatedButton(
                        context,
                        'Angka',
                        Colors.pinkAccent[100],
                        const AngkaPage(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedButton(
    BuildContext context,
    String label,
    Color? color,
    Widget page,
  ) {
    return ScaleTransition(
      scale: _tapController,
      child: GestureDetector(
        onTapDown: (_) => _onTapDown(),
        onTapUp: (_) => _onTapUp(),
        onTapCancel: _onTapUp,
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'Baloo',
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
