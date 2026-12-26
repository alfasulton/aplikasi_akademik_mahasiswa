import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';

class KartuMahasiswa extends StatelessWidget {
  const KartuMahasiswa({
    super.key,
    required this.mahasiswa,
    required this.onTap,
    required this.onUbah,
    required this.onHapus,
  });

  final Mahasiswa mahasiswa;
  final VoidCallback onTap;
  final VoidCallback onUbah;
  final VoidCallback onHapus;

  @override
  Widget build(BuildContext context) {
    final nama = mahasiswa.nama;
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text(nama[0].toUpperCase())),
        title: Text(nama),
        subtitle: Text('NIM ${mahasiswa.nim}\n'
            'Semester ${mahasiswa.semester} · IPK ${mahasiswa.ipk.toStringAsFixed(2)}'),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit), onPressed: onUbah),
            IconButton(icon: const Icon(Icons.delete), onPressed: onHapus),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
