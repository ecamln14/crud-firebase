import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/mahasiswa.dart';

class AddEditScreen extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const AddEditScreen({super.key, this.mahasiswa});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nama = TextEditingController();
  final TextEditingController _nim = TextEditingController();
  final TextEditingController _jurusan = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService(); // Fixed: proper instance creation

  @override
  void initState() {
    super.initState(); // Fixed: call super.initState() first
    if (widget.mahasiswa != null) {
      _nama.text = widget.mahasiswa!.nama;
      _nim.text = widget.mahasiswa!.nim;
      _jurusan.text = widget.mahasiswa!.jurusan;
    }
  }

  @override
  void dispose() {
    _nama.dispose();
    _nim.dispose();
    _jurusan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isEditing = widget.mahasiswa != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Mahasiswa' : 'Tambah Mahasiswa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nama,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _nim,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'NIM tidak boleh kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _jurusan,
                decoration: const InputDecoration(labelText: 'Jurusan'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jurusan tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    try {
                      if (isEditing) {
                        await _firestoreService.updateMahasiswa(
                          Mahasiswa(
                            id: widget.mahasiswa!.id,
                            nama: _nama.text,
                            nim: _nim.text,
                            jurusan: _jurusan.text,
                          ),
                        );
                      } else {
                        await _firestoreService.addMahasiswa(
                          Mahasiswa(
                            id: '',
                            nama: _nama.text,
                            nim: _nim.text,
                            jurusan: _jurusan.text,
                          ),
                        );
                      }
                      // ignore: use_build_context_synchronously
                      Navigator.pop(context);
                    } catch (e) {
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: ${e.toString()}')),
                      );
                    }
                  }
                },
                child: Text(isEditing ? 'Update' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}