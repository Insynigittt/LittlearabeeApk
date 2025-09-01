import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const LittleArabeeApp());
}

class LittleArabeeApp extends StatelessWidget {
  const LittleArabeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Little Arabee',
      theme: ThemeData(fontFamily: 'Baloo'),
      home: const SplashScreen(),
    );
  }
}
