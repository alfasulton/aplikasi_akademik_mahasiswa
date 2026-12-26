import 'package:flutter/material.dart';
import '../widgets/baris_info.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Mahasiswa')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BarisInfo(label: 'Nama', nilai: 'Muhammad Alfa Sulton'),
            BarisInfo(label: 'NIM', nilai: '701240097'),
            BarisInfo(label: 'Program Studi', nilai: 'Sistem Informasi'),
          ],
        ),
      ),
    );
  }
}
