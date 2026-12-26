class MataKuliah {
  const MataKuliah({
    required this.id,
    required this.kode,
    required this.namaMk,
    required this.sks,
    required this.dosenPengampu,
  });

  final String id;
  final String kode;
  final String namaMk;
  final int sks;
  final String dosenPengampu;

  Map<String, dynamic> toMap() => {
        'id': id,
        'kode': kode,
        'namaMk': namaMk,
        'sks': sks,
        'dosenPengampu': dosenPengampu,
      };

  factory MataKuliah.fromMap(Map<String, dynamic> map) => MataKuliah(
        id: map['id'] as String,
        kode: map['kode'] as String,
        namaMk: map['namaMk'] as String,
        sks: map['sks'] as int,
        dosenPengampu: map['dosenPengampu'] as String,
      );
}
