import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/ui/screens/update_task_screen.dart';

import '../../blocs/task_bloc.dart';
import '../../blocs/task_event.dart';
import '../../blocs/task_state.dart';
import '../../models/task.dart';
import '../widgets/task_card.dart';
import '../widgets/filter_button.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// Warna latar atas (header) sesuai desain
  static const Color _headerColor = Color(0xFFB2EBF2); // Light cyan

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ====== HEADER TOP (Judul + Ringkasan Statistik) ======
            Container(
              width: double.infinity,
              color: _headerColor,
              padding: const EdgeInsets.symmetric(
                vertical: 16.0,
                horizontal: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul besar "MY TASK"
                  const Text(
                    'MY TASK',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  // Subjudul kecil
                  const Text(
                    'Stay organized, stay productive',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 16),

                  // Statistik: Total, Active, Done
                  BlocBuilder<TaskBloc, TaskState>(
                    builder: (context, state) {
                      final total = state.allTasks.length;
                      final active = state.allTasks
                          .where((t) => !t.isCompleted)
                          .length;
                      final done = state.allTasks
                          .where((t) => t.isCompleted)
                          .length;

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Total
                          _StatBox(
                            label: 'Total',
                            count: total,
                            color: Colors.pink.shade200,
                          ),
                          // Active
                          _StatBox(
                            label: 'Active',
                            count: active,
                            color: Colors.deepPurple.shade200,
                          ),
                          // Done
                          _StatBox(
                            label: 'Done',
                            count: done,
                            color: Colors.green.shade200,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  // Filter Buttons: All, Active, Completed
                  BlocBuilder<TaskBloc, TaskState>(
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          FilterButton(
                            label: 'All',
                            isSelected: state.filter == FilterType.All,
                            onTap: () {
                              context.read<TaskBloc>().add(
                                const ChangeFilterEvent(FilterType.All),
                              );
                            },
                          ),
                          const SizedBox(width: 8),
                          FilterButton(
                            label: 'Active',
                            isSelected: state.filter == FilterType.Active,
                            onTap: () {
                              context.read<TaskBloc>().add(
                                const ChangeFilterEvent(FilterType.Active),
                              );
                            },
                          ),
                          const SizedBox(width: 8),
                          FilterButton(
                            label: 'Completed',
                            isSelected: state.filter == FilterType.Completed,
                            onTap: () {
                              context.read<TaskBloc>().add(
                                const ChangeFilterEvent(FilterType.Completed),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ====== LIST TASKS ======
            Expanded(
              child: BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  final tasks = state.filteredTasks;

                  if (tasks.isEmpty) {
                    return const Center(
                      child: Text(
                        'Tidak ada tugas untuk ditampilkan.',
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 0, bottom: 72),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return TaskCard(
                        task: task,
                        onToggle: () {
                          context.read<TaskBloc>().add(
                            ToggleTaskEvent(task.id),
                          );
                        },
                        onEdit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UpdateTaskScreen(task: task),
                            ),
                          );
                        },
                        onDelete: () {
                          context.read<TaskBloc>().add(
                            RemoveTaskEvent(task.id),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),

            // ====== TOMBOL "Add New Task" DI BAGIAN BAWAH ======
            SafeArea(
              top: false,
              child: Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _headerColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
                    );
                  },
                  child: const Text(
                    'Add New Task',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget kecil untuk menampilkan kotak statistik (count + label)
class _StatBox extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _StatBox({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
