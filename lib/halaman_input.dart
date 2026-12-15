import 'package:flutter/material.dart';
import 'halaman_foto.dart';
import 'halaman_daftar.dart';

class HalamanInput extends StatefulWidget {
  const HalamanInput({super.key});

  @override
  State<HalamanInput> createState() => _HalamanInputState();
}

class _HalamanInputState extends State<HalamanInput> {
  final TextEditingController _namaController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  void _lihatFoto() {
    String namaInput = _namaController.text.trim();

    if (namaInput.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan nama terlebih dahulu!')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanFoto(nama: namaInput),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Know Your Mate!')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Masukkan Nama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _lihatFoto,
              child: const Text('Lihat Foto'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HalamanDaftar(),
                  ),
                );
              },
              child: const Text('Lihat Daftar Nama'),
            ),
          ],
        ),
      ),
    );
  }
}