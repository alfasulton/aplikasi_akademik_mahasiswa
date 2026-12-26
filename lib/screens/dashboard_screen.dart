import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';
import '../services/akademik_service.dart';
import '../services/database_helper.dart';
import '../widgets/kartu_mahasiswa.dart';
import 'detail_screen.dart';
import 'form_mahasiswa_screen.dart';
import 'form_mata_kuliah_screen.dart';
import 'profil_screen.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with SingleTickerProviderStateMixin {
  final _db = DatabaseHelper.instance;
  late final TabController _tab = TabController(length: 2, vsync: this);

  List<Mahasiswa> _daftarMahasiswa = [];
  List<MataKuliah> _daftarMataKuliah = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _siapkanData();
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  // Data awal hanya diisi jika KEDUA tabel masih kosong
  Future<void> _siapkanData() async {
    try {
      final mahasiswa = await _db.getAllMahasiswa();
      final mataKuliah = await _db.getAllMataKuliah();
      if (mahasiswa.isEmpty && mataKuliah.isEmpty) {
        for (final data in dataAwalMahasiswa) {
          await _db.insertMahasiswa(data);
        }
        for (final data in dataAwalMataKuliah) {
          await _db.insertMataKuliah(data);
        }
      }
      await _muatData();
    } catch (e) {
      _pesan('Gagal memuat data: $e');
    } finally {
      if (mounted) {
        setState(() => _memuat = false);
      }
    }
  }

  Future<void> _muatData() async {
    final mahasiswa = await _db.getAllMahasiswa();
    final mataKuliah = await _db.getAllMataKuliah();
    if (!mounted) return;
    setState(() {
      _daftarMahasiswa = mahasiswa;
      _daftarMataKuliah = mataKuliah;
    });
  }

  void _pesan(String teks) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(teks)));
  }

  // Semua operasi simpan dan hapus: try-catch + SnackBar
  Future<void> _jalankan(Future<int> Function() aksi, String sukses) async {
    try {
      await aksi();
      await _muatData();
      _pesan(sukses);
    } on DatabaseException catch (e) {
      _pesan(e.isUniqueConstraintError()
          ? 'Gagal: NIM atau kode sudah dipakai.'
          : 'Gagal menyimpan: $e');
    } catch (e) {
      _pesan('Gagal: $e');
    }
  }

  Future<void> _formMahasiswa([Mahasiswa? lama]) async {
    final hasil = await Navigator.push<Mahasiswa>(
      context,
      MaterialPageRoute(
        builder: (context) => FormMahasiswaPage(mahasiswa: lama),
      ),
    );
    if (hasil == null) return;
    await _jalankan(
      () => lama == null
          ? _db.insertMahasiswa(hasil)
          : _db.updateMahasiswa(hasil),
      'Data ${hasil.nama} berhasil disimpan.',
    );
  }

  Future<void> _formMataKuliah([MataKuliah? lama]) async {
    final hasil = await Navigator.push<MataKuliah>(
      context,
      MaterialPageRoute(
        builder: (context) => FormMataKuliahPage(mataKuliah: lama),
      ),
    );
    if (hasil == null) return;
    await _jalankan(
      () => lama == null
          ? _db.insertMataKuliah(hasil)
          : _db.updateMataKuliah(hasil),
      'Mata kuliah ${hasil.namaMk} berhasil disimpan.',
    );
  }

  Future<void> _hapus(String nama, Future<int> Function() aksi) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Yakin ingin menghapus $nama?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin == true) {
      await _jalankan(aksi, '$nama berhasil dihapus.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Akademik'),
        backgroundColor: warna.primaryContainer,
        bottom: TabBar(
          controller: _tab,
          tabs: const [Tab(text: 'Mahasiswa'), Tab(text: 'Mata Kuliah')],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _memuat
            ? null
            : () => _tab.index == 0 ? _formMahasiswa() : _formMataKuliah(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: _memuat
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tab,
              children: [_tabMahasiswa(), _tabMataKuliah()],
            ),
    );
  }

  Widget _tabMahasiswa() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profil Saya'),
            subtitle: const Text('Identitas dan keahlian'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilPage()),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Daftar Mahasiswa (${_daftarMahasiswa.length} orang)',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        for (final mhs in _daftarMahasiswa)
          KartuMahasiswa(
            mahasiswa: mhs,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailMahasiswaPage(mahasiswa: mhs),
                ),
              );
            },
            onUbah: () => _formMahasiswa(mhs),
            onHapus: () =>
                _hapus(mhs.nama, () => _db.deleteMahasiswa(mhs.id)),
          ),
      ],
    );
  }

  Widget _tabMataKuliah() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      children: [
        Text(
          'Daftar Mata Kuliah (${_daftarMataKuliah.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        for (final mk in _daftarMataKuliah)
          Card(
            child: ListTile(
              title: Text(mk.namaMk),
              subtitle:
                  Text('${mk.kode} · ${mk.sks} SKS\n${mk.dosenPengampu}'),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _formMataKuliah(mk),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _hapus(
                        mk.namaMk, () => _db.deleteMataKuliah(mk.id)),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
