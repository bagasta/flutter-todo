import 'package:equatable/equatable.dart';
import 'task_state.dart';
import '../models/task.dart';

/// Semua Event yang dapat di-dispatch ke [TaskBloc].
abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

/// Event untuk menambahkan Task baru.
/// Mengirimkan objek [Task] yang sudah dibangun di UI.
class AddTaskEvent extends TaskEvent {
  final Task task;

  const AddTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

/// Event untuk memperbarui Task yang sudah ada.
/// Mengirimkan objek [Task] hasil perubahan.
class UpdateTaskEvent extends TaskEvent {
  final Task task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

/// Event untuk menghapus Task berdasarkan [id].
class RemoveTaskEvent extends TaskEvent {
  final String id;

  const RemoveTaskEvent(this.id);

  @override
  List<Object?> get props => [id];
}

/// Event untuk membalik status selesai/belum Task (toggle isCompleted).
class ToggleTaskEvent extends TaskEvent {
  final String id;

  const ToggleTaskEvent(this.id);

  @override
  List<Object?> get props => [id];
}

/// Event untuk mengubah filter aktif (All / Active / Completed).
class ChangeFilterEvent extends TaskEvent {
  final FilterType filter;

  const ChangeFilterEvent(this.filter);

  @override
  List<Object?> get props => [filter];
}
