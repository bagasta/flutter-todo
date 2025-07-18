import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/task_bloc.dart';
import '../../blocs/task_event.dart';
import '../../models/task.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/priority_picker.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  String _title = '';
  String? _description;
  PriorityLevel _selectedPriority = PriorityLevel.Low;

  @override
  Widget build(BuildContext context) {
    // Warna header sama seperti HomeScreen
    const Color headerColor = Color(0xFFB2EBF2);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: headerColor,
        elevation: 0,
        title: const Text(
          'Add New Task',
          style: TextStyle(color: Colors.black87),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Judul halaman
                const Text(
                  'Create a new task to stay organized',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 24),

                // ====== FIELD: Task Title ======
                CustomTextField(
                  label: 'Task Title',
                  isRequired: true,
                  initialValue: '',
                  onChanged: (val) {
                    _title = val.trim();
                  },
                ),
                const SizedBox(height: 16),

                // ====== FIELD: Description (Optional) ======
                CustomTextField(
                  label: 'Description (Optional)',
                  isRequired: false,
                  initialValue: '',
                  maxLines: 4,
                  onChanged: (val) {
                    _description = val.trim();
                  },
                ),
                const SizedBox(height: 16),

                // ====== PRIORITY PICKER ======
                const Text(
                  'Priority Level',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                PriorityPicker(
                  selectedPriority: _selectedPriority,
                  onChanged: (newValue) {
                    setState(() {
                      _selectedPriority = newValue;
                    });
                  },
                ),
                const SizedBox(height: 32),

                // ====== TOMBOL CREATE TASK ======
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: headerColor,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14.0,
                        horizontal: 48.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      // Validasi form
                      if (_formKey.currentState?.validate() != true) {
                        return;
                      }
                      // Buat objek Task baru
                      final newTask = Task(
                        title: _title,
                        description: _description,
                        priority: _selectedPriority,
                      );
                      // Kirim event ke BLoC
                      context.read<TaskBloc>().add(AddTaskEvent(newTask));
                      // Kembali ke layar sebelumnya (HomeScreen)
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Create Task',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
