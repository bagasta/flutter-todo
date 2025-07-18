import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_event.dart';
import 'task_state.dart';
import '../repository/task_repository.dart';

/// [TaskBloc] meng-handle semua [TaskEvent], berinteraksi dengan [TaskRepository],
/// lalu emit [TaskState] terbaru. UI (Widget) akan mendengarkan state ini.
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  /// Constructor menerima instance [TaskRepository] (in-memory).
  TaskBloc({required this.repository}) : super(const TaskState()) {
    on<AddTaskEvent>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<RemoveTaskEvent>(_onRemoveTask);
    on<ToggleTaskEvent>(_onToggleTask);
    on<ChangeFilterEvent>(_onChangeFilter);
  }

  /// Handler untuk [AddTaskEvent].
  /// - Memanggil repository.addTask()
  /// - Ambil daftar terbaru → emit state baru
  void _onAddTask(AddTaskEvent event, Emitter<TaskState> emit) {
    try {
      repository.addTask(event.task);
      final updated = repository.getAllTasks();
      emit(state.copyWith(allTasks: updated));
    } catch (e) {
      // Bila terjadi Exception (judul duplikat), diabaikan di sini.
      // Untuk production, Anda bisa menambah state khusus error.
    }
  }

  /// Handler untuk [UpdateTaskEvent].
  /// - Memanggil repository.updateTask()
  /// - Ambil daftar terbaru → emit state baru
  void _onUpdateTask(UpdateTaskEvent event, Emitter<TaskState> emit) {
    try {
      repository.updateTask(event.task);
      final updated = repository.getAllTasks();
      emit(state.copyWith(allTasks: updated));
    } catch (e) {
      // Jika Task tidak ditemukan atau duplikat judul, diabaikan di sini.
    }
  }

  /// Handler untuk [RemoveTaskEvent].
  /// - Memanggil repository.removeTask()
  /// - Ambil daftar terbaru → emit state baru
  void _onRemoveTask(RemoveTaskEvent event, Emitter<TaskState> emit) {
    repository.removeTask(event.id);
    final updated = repository.getAllTasks();
    emit(state.copyWith(allTasks: updated));
  }

  /// Handler untuk [ToggleTaskEvent].
  /// - Memanggil repository.toggleTask()
  /// - Ambil daftar terbaru → emit state baru
  void _onToggleTask(ToggleTaskEvent event, Emitter<TaskState> emit) {
    try {
      repository.toggleTask(event.id);
      final updated = repository.getAllTasks();
      emit(state.copyWith(allTasks: updated));
    } catch (e) {
      // Jika Task tidak ditemukan, diabaikan di sini.
    }
  }

  /// Handler untuk [ChangeFilterEvent].
  /// - Cukup emit state baru dengan filter yang diubah, daftarnya tetap dari state.allTasks
  void _onChangeFilter(ChangeFilterEvent event, Emitter<TaskState> emit) {
    emit(state.copyWith(filter: event.filter));
  }
}
