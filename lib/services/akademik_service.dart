import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

// ===================== ATURAN VALIDASI =====================
String? validasiNama(String? nilai) {
  final teks = nilai?.trim() ?? '';
  if (teks.isEmpty) return 'Nama wajib diisi';
  if (teks.length < 3) return 'Nama minimal 3 huruf';
  return null;
}

String? validasiNim(String? nilai) {
  final teks = nilai?.trim() ?? '';
  if (teks.isEmpty) return 'NIM wajib diisi';
  if (!RegExp(r'^[0-9]+$').hasMatch(teks)) {
    return 'NIM hanya boleh berisi angka';
  }
  if (teks.length < 7) return 'NIM minimal 7 digit';
  return null;
}

String? validasiEmail(String? nilai) {
  final teks = nilai?.trim() ?? '';
  if (teks.isEmpty) return 'Email wajib diisi';
  final pola = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  if (!pola.hasMatch(teks)) {
    return 'Format email tidak valid (contoh: nama@kampus.ac.id)';
  }
  return null;
}

String? validasiSemester(String? nilai) {
  final teks = nilai?.trim() ?? '';
  if (teks.isEmpty) return 'Semester wajib diisi';
  final angka = int.tryParse(teks);
  if (angka == null) return 'Semester harus berupa angka';
  if (angka < 1 || angka > 14) return 'Semester harus antara 1 dan 14';
  return null;
}

String? validasiIpk(String? nilai) {
  final teks = (nilai?.trim() ?? '').replaceAll(',', '.');
  if (teks.isEmpty) return 'IPK wajib diisi';
  final angka = double.tryParse(teks);
  if (angka == null || angka < 0 || angka > 4) {
    return 'IPK harus antara 0 dan 4';
  }
  return null;
}

String? validasiWajib(String? nilai) {
  return (nilai?.trim() ?? '').isEmpty ? 'Wajib diisi' : null;
}

String? validasiSks(String? nilai) {
  final angka = int.tryParse(nilai?.trim() ?? '');
  if (angka == null || angka < 1 || angka > 6) return 'SKS harus 1 sampai 6';
  return null;
}

// ===================== DATA AWAL (SEED) =====================
const List<Mahasiswa> dataAwalMahasiswa = [
  Mahasiswa(
    id: 'm1',
    nim: '2023001',
    nama: 'Rina Amelia',
    prodi: 'Sistem Informasi',
    email: 'rina@contoh.ac.id',
    semester: 5,
    ipk: 3.75,
  ),
  Mahasiswa(
    id: 'm2',
    nim: '2023002',
    nama: 'Budi Santoso',
    prodi: 'Sistem Informasi',
    email: 'budi@contoh.ac.id',
    semester: 5,
    ipk: 3.40,
  ),
];

const List<MataKuliah> dataAwalMataKuliah = [
  MataKuliah(
    id: 'mk1',
    kode: 'SIF65005',
    namaMk: 'Pemrograman Mobile',
    sks: 3,
    dosenPengampu: 'Dosen A',
  ),
  MataKuliah(
    id: 'mk2',
    kode: 'SIF65001',
    namaMk: 'Basis Data',
    sks: 3,
    dosenPengampu: 'Dosen B',
  ),
];
