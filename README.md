# Flutter To‑Do (BLoC)

Aplikasi To‑Do sederhana menggunakan Flutter + flutter_bloc, dengan penyimpanan data in‑memory (tanpa backend/database eksternal). Anda dapat menambah, mengubah, menghapus, menandai selesai, serta memfilter tugas (All/Active/Completed).

## Fitur Singkat

- Manajemen state dengan `flutter_bloc`
- CRUD tugas (Tambah, Edit, Hapus)
- Toggle status selesai/belum
- Filter daftar tugas: All, Active, Completed
- Penyimpanan in‑memory via repository (mudah diadaptasi ke DB/API)

---

## 1) Prasyarat

Pastikan perangkat Anda sudah memenuhi hal berikut:

1. Flutter SDK terpasang (stable). Cek dengan perintah:
   - `flutter --version`
2. IDE/Editor (pilih salah satu):
   - Android Studio (disarankan menginstal plugin Flutter & Dart), atau
   - VS Code (Extension Flutter & Dart)
3. Platform target (opsional sesuai kebutuhan):
   - Android: Android SDK + Emulator/Perangkat fisik
   - iOS (macOS): Xcode + Simulator/Perangkat fisik
   - Web: Google Chrome
   - Desktop (Windows/macOS/Linux): dukungan desktop Flutter sudah diaktifkan
4. Git (opsional, untuk clone repo)

Verifikasi lingkungan pengembangan:

- `flutter doctor` — pastikan semua komponen berstatus OK.

---

## 2) Instalasi Proyek (Langkah demi langkah)

Anda dapat memilih salah satu cara berikut.

### Opsi A — Clone via Git

1. Buka terminal/PowerShell di folder tujuan.
2. Jalankan: `git clone <url-repo-ini>`
3. Masuk ke folder proyek: `cd flutter-todo` (atau nama folder hasil clone)

### Opsi B — Unduh ZIP

1. Unduh arsip ZIP dari repo ini.
2. Ekstrak ZIP ke folder pilihan.
3. Buka terminal/PowerShell dan pindah ke folder proyek hasil ekstraksi.

---

## 3) Menyiapkan Dependensi

1. Unduh paket/dependensi Flutter:
   - `flutter pub get`
2. (Opsional) Cek masalah umum dengan:
   - `flutter analyze`

---

## 4) Menjalankan Aplikasi

Pilih target sesuai platform yang tersedia di mesin Anda.

- Umum (otomatis memilih device aktif):
  - `flutter run`

- Android: pastikan emulator atau perangkat fisik terdeteksi, lalu:
  - `flutter devices` (cek device), kemudian `flutter run -d <deviceId>`

- iOS (macOS): buka simulator atau sambungkan perangkat, lalu:
  - `flutter run -d <deviceId>`

- Web (Chrome):
  - `flutter run -d chrome`

Catatan: Jika belum ada device, aktifkan emulator dari Android Studio (AVD Manager) atau jalankan Chrome untuk target Web.

---

## 5) Struktur Proyek (Ringkas)

- `lib/main.dart` — Entry point aplikasi, registrasi `TaskBloc`, inisialisasi tema & `HomeScreen`.
- `lib/models/task.dart` — Model `Task` dan enum `PriorityLevel`.
- `lib/repository/task_repository.dart` — Repository in‑memory untuk menyimpan/mengelola Task.
- `lib/blocs/` — Berkas BLoC:
  - `task_event.dart`, `task_state.dart`, `task_bloc.dart`
- `lib/ui/screens/` — Layar utama dan form:
  - `home_screen.dart`, `add_task_screen.dart`, `update_task_screen.dart`
- `lib/ui/widgets/` — Widget pendukung (mis. kartu task, filter button, input field, picker prioritas).

---

## 6) Perintah Berguna

- Format kode: `flutter format .`
- Cek static analysis: `flutter analyze`
- Menjalankan tes: `flutter test`
- Membersihkan build cache: `flutter clean`

---

## 7) Troubleshooting (Masalah Umum)

- Jalankan `flutter doctor -v` dan pastikan semua komponen OK.
- Jika dependensi bermasalah, coba: `flutter clean` lalu `flutter pub get`.
- Android SDK License: buka Android Studio → SDK Manager → SDK Tools → centang dan terima lisensi. Atau jalankan `flutter doctor --android-licenses`.
- Perangkat tidak terdeteksi: cek `flutter devices`, pastikan USB debugging aktif (Android) atau perangkat/simulator iOS berjalan (macOS).

---

## 8) Catatan

- Aplikasi ini menyimpan data hanya di memori (in‑memory). Data akan hilang saat aplikasi ditutup/di‑restart. Anda dapat mengganti `TaskRepository` untuk menyimpan ke database lokal (mis. `sqflite`) atau API.

Selamat mencoba dan semoga membantu!

---

## 9) Menjalankan di Desktop (Windows/macOS/Linux)

Aktifkan dukungan desktop sesuai OS Anda (cukup sekali):

- Windows: `flutter config --enable-windows-desktop`
- macOS: `flutter config --enable-macos-desktop`
- Linux: `flutter config --enable-linux-desktop`

Lihat device yang terdeteksi: `flutter devices`

Jalankan aplikasi ke target desktop:

- Windows: `flutter run -d windows`
- macOS: `flutter run -d macos`
- Linux: `flutter run -d linux`

Catatan: Pada macOS, pastikan Xcode dan Command Line Tools terpasang. Pada Linux/Windows, pastikan toolchain (CMake, Visual Studio Build Tools/Clang, dsb.) sesuai panduan resmi Flutter desktop.

---

## 10) Build Rilis (Produksi)

- Android (APK): `flutter build apk --release`
- Android (AppBundle untuk Play Store): `flutter build appbundle --release`
- iOS (macOS): `flutter build ios --release`
  - Buka `ios/Runner.xcworkspace` di Xcode untuk pengaturan signing, lalu archive & distribusikan.
- Web: `flutter build web` (output di `build/web`)
- Windows: `flutter build windows`
- macOS: `flutter build macos`
- Linux: `flutter build linux`

Tips:

- Pastikan `flutter doctor` bersih sebelum build rilis.
- Gunakan channel stable: `flutter channel stable && flutter upgrade`.
- Proyek ini memakai Dart `>=3.8.1`; pastikan versi Flutter Anda kompatibel.
