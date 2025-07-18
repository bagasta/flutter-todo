import 'package:flutter/material.dart';
import '../../models/task.dart';

/// Widget untuk menampilkan satu item Task dalam bentuk card.
/// Menerima:
///  - [task]        : instance Task yang akan ditampilkan
///  - [onToggle]    : callback ketika checkbox ditekan (toggle status selesai/belum)
///  - [onEdit]      : callback ketika ikon edit ditekan
///  - [onDelete]    : callback ketika ikon delete ditekan
class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // Fungsi bantu untuk menyesuaikan teks label prioritas
    String priorityText(PriorityLevel priority) {
      switch (priority) {
        case PriorityLevel.Low:
          return 'Low';
        case PriorityLevel.Medium:
          return 'Medium';
        case PriorityLevel.High:
          return 'High';
      }
    }

    // Fungsi bantu untuk memberikan warna background label prioritas
    Color priorityColor(PriorityLevel priority) {
      switch (priority) {
        case PriorityLevel.Low:
          return Colors.green.shade300;
        case PriorityLevel.Medium:
          return Colors.purple.shade300;
        case PriorityLevel.High:
          return Colors.red.shade300;
      }
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Checkbox untuk toggle status selesai/belum
            Checkbox(value: task.isCompleted, onChanged: (_) => onToggle()),

            // Bagian utama: judul, deskripsi, dan label prioritas
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul tugas
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),

                  // Jika ada deskripsi (tidak null dan tidak kosong), tampilkan di bawah judul
                  if (task.description != null && task.description!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        task.description!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),

                  const SizedBox(height: 8),

                  // Label prioritas (Low / Medium / High) dengan background berwarna
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: priorityColor(task.priority),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      priorityText(task.priority),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tombol edit dan delete di sebelah kanan
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blueGrey),
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
