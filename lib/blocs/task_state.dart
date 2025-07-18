import 'package:equatable/equatable.dart';
import '../models/task.dart';

/// Tipe filter yang tersedia (semua, yang belum selesai, atau yang selesai).
enum FilterType { All, Active, Completed }

/// State yang dikeluarkan oleh [TaskBloc].
/// Menyimpan:
///  - `allTasks`: daftar semua [Task] (tanpa filtering).
///  - `filter`: filter aktif saat ini.
/// Properti `filteredTasks` akan mengembalikan daftar yang sudah diterapkan filter.
class TaskState extends Equatable {
  /// Semua Task yang tersimpan ketika ini.
  final List<Task> allTasks;

  /// Filter aktif (semula All).
  final FilterType filter;

  const TaskState({this.allTasks = const [], this.filter = FilterType.All});

  /// Menghasilkan daftar Task berdasarkan filter saat ini.
  /// - Jika All → kembalikan semua
  /// - Jika Active → hanya yang isCompleted == false
  /// - Jika Completed → hanya yang isCompleted == true
  List<Task> get filteredTasks {
    switch (filter) {
      case FilterType.Active:
        return allTasks.where((t) => !t.isCompleted).toList();
      case FilterType.Completed:
        return allTasks.where((t) => t.isCompleted).toList();
      case FilterType.All:
      default:
        return List.unmodifiable(allTasks);
    }
  }

  /// Membuat salinan (copy) state dengan field yang di-override jika tidak null.
  TaskState copyWith({List<Task>? allTasks, FilterType? filter}) {
    return TaskState(
      allTasks: allTasks ?? this.allTasks,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [allTasks, filter];
}
