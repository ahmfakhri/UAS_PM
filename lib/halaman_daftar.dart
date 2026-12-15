import 'package:flutter/material.dart';

class HalamanDaftar extends StatelessWidget {
  const HalamanDaftar({super.key});

  // Daftar 24 nama sesuai file foto di folder assets
  static const List<String> _daftarNama = [
    'Afdila Dwiyani', 'Afif Nur Faizin', 'Ahmad Fakhri Abdullah', 
    'Alfardhan Nur Ibnan', 'Almas Salsabila Fidiarti', 
    'Astri Yuli Andani', 'Ayla Azzura', 'Dapot Mathew', 'Dea Ameliana Saputri', 
    'Dwita Listanti', 'Fabian Adila','Galuh Dwi Putra',
    'Gilang Rinakit Wisnu', 'Irfan Fatih Rizi',
    'Maghfira Dhinantyas Sardwita', 'Nabil Kundi Hartanto', 
    'Naella Dwi Arti', 'Rifki Pramudya Pangestu', 
    'Kharisma Putri Isabela', 'Muhammad Rizki', 'Sofyan Apriadhi', 
    'Sunu Setyo Jati','Tatag Wildan', 'Yaafi Yumana'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Daftar Nama')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Daftar Nama Terdaftar:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Expanded + ListView.builder otomatis menampilkan 24 nama & bisa di-scroll
            Expanded(
              child: ListView.builder(
                itemCount: _daftarNama.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Text(
                      '${index + 1}. ${_daftarNama[index]}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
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