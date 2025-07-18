import 'package:equatable/equatable.dart';

/// Level prioritas tugas
enum PriorityLevel { Low, Medium, High }

/// Model Task untuk menyimpan detail satu tugas
class Task extends Equatable {
  /// Unique ID (otomatis di-generate jika tidak diberikan)
  final String id;

  /// Judul tugas (tidak boleh kosong)
  final String title;

  /// Deskripsi tugas (opsional)
  final String? description;

  /// Status selesai atau belum
  final bool isCompleted;

  /// Level prioritas: Low / Medium / High
  final PriorityLevel priority;

  /// Constructor utama:
  /// - Jika [id] tidak diberikan, akan di-generate berdasarkan timestamp
  /// - [title] wajib diisi
  /// - [description] bersifat nullable (boleh null)
  /// - [isCompleted] default-nya false
  /// - [priority] default-nya PriorityLevel.Low
  Task({
    String? id,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.priority = PriorityLevel.Low,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  /// copyWith untuk memudahkan membuat salinan Task dengan beberapa field diubah
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    PriorityLevel? priority,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
    );
  }

  @override
  List<Object?> get props => [id, title, description, isCompleted, priority];
}
