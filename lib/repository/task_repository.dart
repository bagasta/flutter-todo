import '../models/task.dart';

/// Repository in‐memory untuk mengelola daftar [Task].
/// Hanya menyimpan data di List lokal, tanpa database eksternal.
class TaskRepository {
  /// List private yang menyimpan semua Task di memori
  final List<Task> _tasks = [];

  /// Mengembalikan seluruh daftar Task (sebagai list tidak dapat diubah)
  List<Task> getAllTasks() {
    return List.unmodifiable(_tasks);
  }

  /// Menambah Task baru.
  ///
  /// Jika ada Task dengan judul yang sama, akan men‐throw Exception.
  void addTask(Task task) {
    // Cek duplikasi berdasarkan judul
    if (_tasks.any((t) => t.title == task.title)) {
      throw Exception('Task dengan judul yang sama sudah ada');
    }
    _tasks.add(task);
  }

  /// Memperbarui Task yang sudah ada.
  ///
  /// Mencari berdasarkan [updatedTask.id].
  /// Jika tidak ditemukan, me‐throw Exception “Task not found”.
  /// Jika ada Task lain (misal id berbeda) dengan judul yang sama, juga me‐throw Exception.
  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index == -1) {
      throw Exception('Task tidak ditemukan');
    }

    // Cek duplikasi judul di Task lain (id berbeda)
    if (_tasks.any(
      (t) => t.id != updatedTask.id && t.title == updatedTask.title,
    )) {
      throw Exception('Terdapat task lain dengan judul yang sama');
    }

    _tasks[index] = updatedTask;
  }

  /// Menghapus Task berdasarkan [id].
  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
  }

  /// Membalik status [isCompleted] Task (jika true → jadi false; jika false → jadi true).
  ///
  /// Jika Task dengan [id] tidak ditemukan, me‐throw Exception.
  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) {
      throw Exception('Task tidak ditemukan');
    }
    final task = _tasks[index];
    _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
  }

  /// Mengambil Task tunggal berdasarkan [id], atau null jika tidak ada.
  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((t) => t.id == id);
    } catch (e) {
      // Jika tidak ditemukan, firstWhere akan throw StateError → kita tangani menjadi null
      return null;
    }
  }
}
