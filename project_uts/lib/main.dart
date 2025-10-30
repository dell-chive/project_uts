import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/home_page.dart';
import 'pages/kalkulator_page.dart';
import 'pages/kuis_page.dart';
import 'pages/jadwal_page.dart';

void main() {
  runApp(const EduSmartApp());
}

class EduSmartApp extends StatelessWidget {
  const EduSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduSmart',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/kalkulator': (context) => const KalkulatorPage(),
        '/kuis': (context) => const KuisPage(),
        '/jadwal': (context) => const JadwalPage(),
      },
    );
  }
}
