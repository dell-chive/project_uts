import 'package:flutter/material.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.lightBlue),
            child: Center(
              child: Text("EduSmart Menu", style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Beranda"),
            onTap: () => Navigator.pushNamed(context, '/home'),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text("Kalkulator Nilai"),
            onTap: () => Navigator.pushNamed(context, '/kalkulator'),
          ),
          ListTile(
            leading: const Icon(Icons.quiz),
            title: const Text("Kuis Edukasi"),
            onTap: () => Navigator.pushNamed(context, '/kuis'),
          ),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text("Jadwal Belajar"),
            onTap: () => Navigator.pushNamed(context, '/jadwal'),
          ),
        ],
      ),
    );
  }
}
