import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../widgets/baris_info.dart';

class DetailMahasiswaPage extends StatelessWidget {
  const DetailMahasiswaPage({super.key, required this.mahasiswa});

  final Mahasiswa mahasiswa;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mahasiswa')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BarisInfo(label: 'Nama', nilai: mahasiswa.nama),
            BarisInfo(label: 'NIM', nilai: mahasiswa.nim),
            BarisInfo(label: 'Program Studi', nilai: mahasiswa.prodi),
            BarisInfo(label: 'Semester', nilai: '${mahasiswa.semester}'),
            BarisInfo(label: 'IPK', nilai: mahasiswa.ipk.toStringAsFixed(2)),
            BarisInfo(label: 'Email', nilai: mahasiswa.email),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
