import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

// Singleton: hanya ada satu koneksi database di seluruh aplikasi
class DatabaseHelper {
  DatabaseHelper._init();

  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('akademik.db');
    return _database!;
  }

  Future<Database> _initDB(String namaFile) async {
    final path = join(await getDatabasesPath(), namaFile);
    return openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mahasiswa (
        id TEXT PRIMARY KEY,
        nim TEXT NOT NULL UNIQUE,
        nama TEXT NOT NULL,
        prodi TEXT NOT NULL,
        email TEXT NOT NULL,
        semester INTEGER NOT NULL,
        ipk REAL NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE mata_kuliah (
        id TEXT PRIMARY KEY,
        kode TEXT NOT NULL UNIQUE,
        namaMk TEXT NOT NULL,
        sks INTEGER NOT NULL,
        dosenPengampu TEXT NOT NULL
      )
    ''');
  }

  // ---------- Mahasiswa ----------
  Future<int> insertMahasiswa(Mahasiswa data) async {
    final db = await database;
    return db.insert('mahasiswa', data.toMap());
  }

  Future<List<Mahasiswa>> getAllMahasiswa() async {
    final db = await database;
    final baris = await db.query('mahasiswa', orderBy: 'nama ASC');
    return baris.map(Mahasiswa.fromMap).toList();
  }

  Future<int> updateMahasiswa(Mahasiswa data) async {
    final db = await database;
    return db.update('mahasiswa', data.toMap(),
        where: 'id = ?', whereArgs: [data.id]);
  }

  Future<int> deleteMahasiswa(String id) async {
    final db = await database;
    return db.delete('mahasiswa', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Mata Kuliah ----------
  Future<int> insertMataKuliah(MataKuliah data) async {
    final db = await database;
    return db.insert('mata_kuliah', data.toMap());
  }

  Future<List<MataKuliah>> getAllMataKuliah() async {
    final db = await database;
    final baris = await db.query('mata_kuliah', orderBy: 'namaMk ASC');
    return baris.map(MataKuliah.fromMap).toList();
  }

  Future<int> updateMataKuliah(MataKuliah data) async {
    final db = await database;
    return db.update('mata_kuliah', data.toMap(),
        where: 'id = ?', whereArgs: [data.id]);
  }

  Future<int> deleteMataKuliah(String id) async {
    final db = await database;
    return db.delete('mata_kuliah', where: 'id = ?', whereArgs: [id]);
  }
}
