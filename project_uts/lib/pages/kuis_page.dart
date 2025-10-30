import 'package:flutter/material.dart';

class KuisPage extends StatefulWidget {
  const KuisPage({super.key});

  @override
  State<KuisPage> createState() => _KuisPageState();
}

class _KuisPageState extends State<KuisPage> {
  int skor = 0;

  final List<Map<String, Object>> soal = [
    {
      "pertanyaan": "Ibukota Indonesia?",
      "jawaban": ["Jakarta", "Bandung", "Surabaya"],
      "benar": "Jakarta"
    },
    {
      "pertanyaan": "Hasil 2 + 3?",
      "jawaban": ["4", "5", "6"],
      "benar": "5"
    },
    {
      "pertanyaan": "Planet ketiga dari Matahari?",
      "jawaban": ["Venus", "Bumi", "Mars"],
      "benar": "Bumi"
    },
  ];

  void cekJawaban(String jawaban, String benar) {
    setState(() {
      if (jawaban == benar) skor++;
    });
  }

  void tampilHasil() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hasil Kuis"),
        content: Text("Skor kamu: $skor dari ${soal.length}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => skor = 0);
            },
            child: const Text("Ulangi"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kuis Edukasi")),
      body: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...soal.map((q) {
            return Card(
              margin: const EdgeInsets.all(16),
              elevation: 5,
              child: Container(
                width: 300,
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      q["pertanyaan"] as String,
                      style: const TextStyle(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ...(q["jawaban"] as List<String>).map((jawaban) {
                      return ElevatedButton(
                        onPressed: () => cekJawaban(jawaban, q["benar"] as String),
                        child: Text(jawaban),
                      );
                    }).toList(),
                  ],
                ),
              ),
            );
          }).toList(),
          Center(
            child: ElevatedButton(
              onPressed: tampilHasil,
              child: const Text("Lihat Skor"),
            ),
          ),
        ],
      ),
    );
  }
}
