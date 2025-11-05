import 'package:flutter/material.dart';
import '../../models/task.dart';

/// Widget untuk memilih level prioritas: Low / Medium / High.
/// Menampilkan tiga tombol berwarna, dan hanya satu yang aktif (selected).
///
/// Parameter:
///  - [selectedPriority]: nilai [PriorityLevel] saat ini.
///  - [onChanged]: callback saat user memilih salah satu level.
///
/// Contoh pemakaian:
/// ```dart
/// PriorityPicker(
///   selectedPriority: currentPriority,
///   onChanged: (newPriority) {
///     setState(() {
///       currentPriority = newPriority;
///     });
///   },
/// )
/// ```
class PriorityPicker extends StatelessWidget {
  /// Prioritas yang sedang aktif (Low, Medium, atau High).
  final PriorityLevel selectedPriority;

  /// Callback saat user memilih [PriorityLevel] baru.
  final ValueChanged<PriorityLevel> onChanged;

  const PriorityPicker({
    super.key,
    required this.selectedPriority,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Fungsi bantu mengembalikan teks dan warna berdasarkan level
    String text(PriorityLevel level) {
      switch (level) {
        case PriorityLevel.low:
          return 'Low';
        case PriorityLevel.medium:
          return 'Medium';
        case PriorityLevel.high:
          return 'High';
      }
    }

    Color bgColor(PriorityLevel level, bool isSelected) {
      if (isSelected) {
        // Warna solid saat dipilih
        switch (level) {
          case PriorityLevel.low:
            return Colors.red.shade200;
          case PriorityLevel.medium:
            return Colors.purple.shade300;
          case PriorityLevel.high:
            return Colors.green.shade300;
        }
      }
      // Warna background saat tidak dipilih → abu-abu terang
      return Colors.grey.shade200;
    }

    Color textColor(PriorityLevel level, bool isSelected) {
      if (isSelected) {
        return Colors.white;
      }
      // Saat tidak dipilih, teks abu-abu gelap
      return Colors.black87;
    }

    // Membangun satu tombol untuk tiap level
    Widget buildButton(PriorityLevel level) {
      final bool isSelected = selectedPriority == level;
      return Expanded(
        child: GestureDetector(
          onTap: () => onChanged(level),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 10),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: bgColor(level, isSelected),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              text(level),
              style: TextStyle(
                color: textColor(level, isSelected),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        buildButton(PriorityLevel.low),
        buildButton(PriorityLevel.medium),
        buildButton(PriorityLevel.high),
      ],
    );
  }
}
  
