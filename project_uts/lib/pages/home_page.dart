import 'package:flutter/material.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/lottie_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> motivasi = [
      {"judul": "Belajar", "isi": "Belajar hari ini untuk masa depanmu."},
      {"judul": "Pantang Menyerah", "isi": "Kegagalan adalah awal dari keberhasilan."},
      {"judul": "Disiplin", "isi": "Konsistensi adalah kunci sukses."},
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("EduSmart"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Motivasi"),
              Tab(text: "Info"),
            ],
          ),
        ),
        drawer: const DrawerMenu(),
        body: TabBarView(
          children: [
            ListView(
              scrollDirection: Axis.horizontal,
              children: motivasi.map((data) {
                return Card(
                  margin: const EdgeInsets.all(16),
                  elevation: 5,
                  child: Container(
                    width: 250,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(data['judul']!,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(data['isi']!, textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const Center(child: LottieWidget()),
          ],
        ),
      ),
    );
  }
}
