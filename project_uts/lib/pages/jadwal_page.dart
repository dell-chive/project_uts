import 'package:flutter/material.dart';

class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final jadwal = [
      {"hari": "Senin", "mapel": "Matematika", "waktu": "08:00 - 09:30"},
      {"hari": "Selasa", "mapel": "Bahasa Inggris", "waktu": "09:30 - 11:00"},
      {"hari": "Rabu", "mapel": "IPA", "waktu": "08:00 - 09:30"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Jadwal Belajar")),
      body: ListView(
        scrollDirection: Axis.horizontal,
        children: jadwal.map((data) {
          return Card(
            margin: const EdgeInsets.all(16),
            elevation: 5,
            child: Container(
              width: 250,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(data['hari']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(data['mapel']!),
                  Text(data['waktu']!),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
