import 'package:flutter/material.dart';

/// Widget reusable untuk TextFormField dengan dekorasi khas:
/// - Border bundar (rounded)
/// - Label di atas
/// - Validasi kosong (jika [isRequired] = true)
/// - Mendukung [maxLines] untuk textarea (misalnya deskripsi)
///
/// Pemakaian:
/// ```dart
/// CustomTextField(
///   label: 'Task Title',
///   initialValue: '',
///   isRequired: true,
///   maxLines: 1,
///   onChanged: (value) { /* tangani perubahan teks */ },
/// )
/// ```
class CustomTextField extends StatelessWidget {
  /// Label yang ditampilkan di atas input
  final String label;

  /// Nilai awal (bisa null)
  final String? initialValue;

  /// Jika true, maka field harus diisi (validator memeriksa tidak kosong)
  final bool isRequired;

  /// Jumlah baris maksimal (default 1 untuk single line)
  final int maxLines;

  /// Callback saat teks berubah
  final ValueChanged<String>? onChanged;

  /// Callback validator (jika ingin aturan validasi lain)
  /// Jika null dan [isRequired] = true, maka validator default memeriksa tidak kosong.
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.label,
    this.initialValue,
    this.isRequired = false,
    this.maxLines = 1,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label teks di atas field
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: initialValue,
          maxLines: maxLines,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.lightBlueAccent, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          style: const TextStyle(fontSize: 14),
          onChanged: onChanged,
          validator:
              validator ??
              (value) {
                if (isRequired && (value == null || value.trim().isEmpty)) {
                  return 'Field ini tidak boleh kosong';
                }
                return null;
              },
        ),
      ],
    );
  }
}
