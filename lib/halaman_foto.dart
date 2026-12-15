import 'package:flutter/material.dart';

class HalamanFoto extends StatelessWidget {
  final String nama;

  const HalamanFoto({super.key, required this.nama});

  // Cukup tulis 1 kata kunci per orang (harus sama persis dengan nama file di folder assets)
  static const List<String> _kataKunciFoto = [
    'afdila', 'afif', 'alfardhan', 'almas', 'astri', 'ayla',
    'dapot', 'dea', 'dwita', 'fabian', 'fakhri',
    'galuh', 'gilang', 'irfan', 'maghfira', 'nabil',
    'naella', 'rifki', 'risma', 'rizki', 'sofyan', 'sunu',
    'tatag', 'yaafi' 
  ];

  String _pilihFoto() {
    // Memecah inputan menjadi potongan kata (huruf kecil semua)
    List<String> potonganKata = nama.toLowerCase().split(' ');

    // Cek satu per satu kata yang diketik user
    for (String kata in potonganKata) {
      if (_kataKunciFoto.contains(kata)) {
        return 'assets/$kata.JPG';
      }
    }

    // Jika tidak ada kata yang cocok, pakai foto default
    return 'assets/nothing.JPG';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Penampakan')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              nama,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Image.asset(
              _pilihFoto(),
              width: 250,
              height: 250,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}