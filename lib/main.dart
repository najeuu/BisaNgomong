import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // 1. Impor paket baru untuk font
import 'screens/splash_screen.dart'; 

void main() {
  runApp(const BisaNgomongApp());
}

class BisaNgomongApp extends StatelessWidget {
  const BisaNgomongApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BisaNgomong Prototipe',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xff0B1120),
        useMaterial3: true,
        
        // 2. Terapkan font Poppins ke seluruh teks aplikasi di sini:
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      home: const SplashScreen(), 
    );
  }
}
