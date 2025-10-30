import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  final _formKey = GlobalKey<FormState>();
  final tugas = TextEditingController();
  final uts = TextEditingController();
  final uas = TextEditingController();
  final player = AudioPlayer();

  void _hitungNilai() async {
    if (_formKey.currentState!.validate()) {
      double nilaiAkhir = (double.parse(tugas.text) * 0.3) +
          (double.parse(uts.text) * 0.3) +
          (double.parse(uas.text) * 0.4);

      await player.play(AssetSource('audio/success.mp3'));

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Hasil Nilai"),
          content: Text("Nilai akhir kamu: ${nilaiAkhir.toStringAsFixed(2)}"),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator Nilai")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: tugas,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Nilai Tugas"),
                validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: uts,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Nilai UTS"),
                validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: uas,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Nilai UAS"),
                validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _hitungNilai,
                child: const Text("Hitung Nilai"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
