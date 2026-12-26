import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/mahasiswa.dart';
import '../services/akademik_service.dart';

// Satu form untuk tambah (mahasiswa == null) dan ubah data
class FormMahasiswaPage extends StatefulWidget {
  const FormMahasiswaPage({super.key, this.mahasiswa});

  final Mahasiswa? mahasiswa;

  @override
  State<FormMahasiswaPage> createState() => _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final _formKey = GlobalKey<FormState>();
  late final _nama = TextEditingController(text: widget.mahasiswa?.nama);
  late final _nim = TextEditingController(text: widget.mahasiswa?.nim);
  late final _email = TextEditingController(text: widget.mahasiswa?.email);
  late final _semester =
      TextEditingController(text: widget.mahasiswa?.semester.toString());
  late final _ipk =
      TextEditingController(text: widget.mahasiswa?.ipk.toString());
  final _namaFocus = FocusNode();

  AutovalidateMode _modeValidasi = AutovalidateMode.disabled;

  @override
  void dispose() {
    _nama.dispose();
    _nim.dispose();
    _email.dispose();
    _semester.dispose();
    _ipk.dispose();
    _namaFocus.dispose();
    super.dispose();
  }

  void _simpan() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      setState(() => _modeValidasi = AutovalidateMode.onUserInteraction);
      return;
    }
    Navigator.pop(
      context,
      Mahasiswa(
        id: widget.mahasiswa?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        nim: _nim.text.trim(),
        nama: _nama.text.trim(),
        prodi: widget.mahasiswa?.prodi ?? 'Sistem Informasi',
        email: _email.text.trim(),
        semester: int.parse(_semester.text.trim()),
        ipk: double.parse(_ipk.text.trim().replaceAll(',', '.')),
      ),
    );
  }

  void _kosongkan() {
    _nama.clear();
    _nim.clear();
    _email.clear();
    _semester.clear();
    _ipk.clear();
    setState(() => _modeValidasi = AutovalidateMode.disabled);
    _namaFocus.requestFocus();
  }

  InputDecoration _hias(String label, IconData ikon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(ikon),
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mahasiswa == null
            ? 'Tambah Mahasiswa'
            : 'Ubah Mahasiswa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: _modeValidasi,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nama,
                focusNode: _namaFocus,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: _hias('Nama lengkap', Icons.person),
                validator: validasiNama,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nim,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 12,
                decoration: _hias('NIM', Icons.badge),
                validator: validasiNim,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: _hias('Email', Icons.email),
                validator: validasiEmail,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _semester,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 2,
                decoration: _hias('Semester', Icons.school),
                validator: validasiSemester,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _ipk,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.done,
                decoration: _hias('IPK', Icons.star),
                validator: validasiIpk,
                onFieldSubmitted: (_) => _simpan(),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save),
                label: const Text('Simpan'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _kosongkan,
                icon: const Icon(Icons.refresh),
                label: const Text('Kosongkan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
