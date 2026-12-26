class Mahasiswa {
  const Mahasiswa({
    required this.id,
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.email,
    required this.semester,
    required this.ipk,
  });

  final String id;
  final String nim;
  final String nama;
  final String prodi;
  final String email;
  final int semester;
  final double ipk;

  // Objek Dart -> baris tabel SQLite
  Map<String, dynamic> toMap() => {
        'id': id,
        'nim': nim,
        'nama': nama,
        'prodi': prodi,
        'email': email,
        'semester': semester,
        'ipk': ipk,
      };

  // Baris tabel SQLite -> objek Dart
  factory Mahasiswa.fromMap(Map<String, dynamic> map) => Mahasiswa(
        id: map['id'] as String,
        nim: map['nim'] as String,
        nama: map['nama'] as String,
        prodi: map['prodi'] as String,
        email: map['email'] as String,
        semester: map['semester'] as int,
        ipk: (map['ipk'] as num).toDouble(),
      );
}
