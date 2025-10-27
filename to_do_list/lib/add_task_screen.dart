import 'package:flutter/material.dart';
import 'database_help.dart';
import 'task.dart';

class AddTaskScreen extends StatefulWidget {
  // 1. Tambahkan variabel untuk menampung data tugas yang mau diedit
  final Task? taskToEdit;

  // 2. Perbarui constructor untuk menerima data opsional
  const AddTaskScreen({super.key, this.taskToEdit});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  // 3. Tambahkan variabel untuk mengecek mode (Edit vs Tambah)
  bool _isEditMode = false;

  @override
  void initState() {
    super.initState();

    // 4. Cek jika ada data 'taskToEdit' yang dikirim
    if (widget.taskToEdit != null) {
      _isEditMode = true;
      // Isi controller dengan teks dari tugas yang ada
      _titleController.text = widget.taskToEdit!.title;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  // 5. Perbarui fungsi submit untuk menangani UPDATE dan CREATE
  Future<void> _submitTask() async {
    if (_formKey.currentState!.validate()) {

      if (_isEditMode) {
        // --- LOGIKA UNTUK UPDATE (EDIT) ---
        Task updatedTask = Task(
          id: widget.taskToEdit!.id, // Pakai ID yang lama
          title: _titleController.text, // Pakai teks baru
          isDone: widget.taskToEdit!.isDone, // Pakai status isDone yang lama
        );

        await DatabaseHelp.instance.updateTask(updatedTask);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tugas berhasil diperbarui!'),
              backgroundColor: Colors.blue,
            ),
          );
        }

      } else {
        // --- LOGIKA UNTUK CREATE (TAMBAH) - Kode ini sudah ada ---
        final newTask = Task(title: _titleController.text);
        await DatabaseHelp.instance.createTask(newTask);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Tugas "${newTask.title}" berhasil ditambahkan!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }

      // Kembali ke HomeScreen (berlaku untuk edit dan tambah)
      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 6. Ganti judul AppBar berdasarkan mode
        title: Text(_isEditMode ? 'Edit Tugas' : 'Tambah Tugas Baru'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  border: OutlineInputBorder(),
                  hintText: 'Contoh: Belajar Flutter SQLite',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tugas tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                // 7. Ganti teks tombol berdasarkan mode
                child: Text(_isEditMode ? 'Perbarui Tugas' : 'Simpan Tugas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}