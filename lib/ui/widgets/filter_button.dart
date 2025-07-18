import 'package:flutter/material.dart';

/// Widget tombol untuk memilih filter (“All”, “Active”, “Completed”).
/// Menerima:
///  - [label]      : teks yang ditampilkan, misal "All", "Active", "Completed"
///  - [isSelected] : apakah tombol ini sedang aktif/terpilih?
///  - [onTap]      : callback ketika tombol ditekan
class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.lightBlueAccent : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
