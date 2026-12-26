import 'package:flutter/material.dart';
import '../models/mata_kuliah.dart';
import '../services/akademik_service.dart';

class FormMataKuliahPage extends StatefulWidget {
  const FormMataKuliahPage({super.key, this.mataKuliah});

  final MataKuliah? mataKuliah;

  @override
  State<FormMataKuliahPage> createState() => _FormMataKuliahPageState();
}

class _FormMataKuliahPageState extends State<FormMataKuliahPage> {
  final _formKey = GlobalKey<FormState>();
  late final _kode = TextEditingController(text: widget.mataKuliah?.kode);
  late final _nama = TextEditingController(text: widget.mataKuliah?.namaMk);
  late final _sks =
      TextEditingController(text: widget.mataKuliah?.sks.toString());
  late final _dosen =
      TextEditingController(text: widget.mataKuliah?.dosenPengampu);

  @override
  void dispose() {
    _kode.dispose();
    _nama.dispose();
    _sks.dispose();
    _dosen.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      MataKuliah(
        id: widget.mataKuliah?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        kode: _kode.text.trim(),
        namaMk: _nama.text.trim(),
        sks: int.parse(_sks.text.trim()),
        dosenPengampu: _dosen.text.trim(),
      ),
    );
  }

  Widget _kolom(
    String label,
    TextEditingController controller,
    String? Function(String?) validator, [
    TextInputType tipe = TextInputType.text,
  ]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: tipe,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mataKuliah == null
            ? 'Tambah Mata Kuliah'
            : 'Ubah Mata Kuliah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _kolom('Kode', _kode, validasiWajib),
              _kolom('Nama mata kuliah', _nama, validasiWajib),
              _kolom('SKS', _sks, validasiSks, TextInputType.number),
              _kolom('Dosen pengampu', _dosen, validasiWajib),
              FilledButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save),
                label: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
