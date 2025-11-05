# Panduan Step by Step: Membangun Aplikasi Flutter To-Do dengan BLoC

Dokumen ini disusun untuk siswa yang ingin mempelajari cara membuat aplikasi to-do sederhana berbasis Flutter dan state management `flutter_bloc`. Ikuti langkah demi langkah berikut, mulai dari instalasi alat hingga penjelasan skrip penting.

---

## 1. Persiapan Lingkungan

1. **Instal Flutter SDK (Stable Channel)**
   - Unduh dari https://docs.flutter.dev/get-started/install.
   - Ekstrak dan tambahkan path `flutter/bin` ke `PATH` sistem.
   - Verifikasi dengan menjalankan `flutter --version`.
2. **Pasang Android Studio**
   - Wajib untuk Android SDK, Emulator, dan alat build Gradle.
   - Saat instalasi, centang:
     - Android SDK
     - Android SDK Platform-Tools
     - Android Emulator
3. **Tambahkan Command-line Tools**
   - Buka Android Studio → SDK Manager.
   - Pastikan `Android SDK Platform 34` dan `Android SDK Build-Tools 34.0.0` terinstal.
4. **Pilih Editor**
   - Gunakan Android Studio atau Visual Studio Code (install ekstensi Flutter & Dart).
5. **Verifikasi perangkat**
   - Jalankan `flutter doctor` dan pastikan seluruh komponen terpasang.

---

## 2. Membuat Proyek Flutter Dasar

1. Buka terminal dan arahkan ke folder kerja.
2. Jalankan perintah:
   ```bash
   flutter create todo
   ```
3. Setelah selesai, masuk ke folder proyek:
   ```bash
   cd todo
   ```
4. Jalankan proyek awal untuk memastikan lingkungan sehat:
   ```bash
   flutter run
   ```
   (boleh gunakan emulator Android/Chrome).

---

## 3. Mengatur Dependensi Pub

1. Buka `pubspec.yaml`.
2. Di bagian `dependencies`, tambahkan paket berikut:
   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     flutter_bloc: ^9.1.1
     equatable: ^2.0.7
     cupertino_icons: ^1.0.8
   ```
3. Simpan file lalu jalankan:
   ```bash
   flutter pub get
   ```

---

## 4. Struktur Folder yang Dibutuhkan

Di dalam folder `lib`, buat struktur berikut:

```
lib/
  blocs/
    task_bloc.dart
    task_event.dart
    task_state.dart
  models/
    task.dart
  repository/
    task_repository.dart
  ui/
    screens/
      home_screen.dart
      add_task_screen.dart
      update_task_screen.dart
    widgets/
      task_card.dart
      filter_button.dart
      custom_text_field.dart
      priority_picker.dart
  main.dart
```

Gunakan perintah editor atau eksplorasi file untuk membuat folder dan file ini.

---

## 5. Mengisi Konten Tiap File Penting

### 5.1 Model: `lib/models/task.dart`

Tujuan: mendeskripsikan data tugas.

- Enum `PriorityLevel` (low, medium, high).
- Class `Task` dengan field `id`, `title`, `description`, `isCompleted`, `priority`.
- Method `copyWith` untuk menyalin task dan mengubah sebagian atribut.

**Mengapa penting:** Model menjadi kontrak data antar layer (UI, repository, BLoC).

### 5.2 Repository: `lib/repository/task_repository.dart`

Tujuan: menyimpan dan memanipulasi daftar tugas secara in-memory.

Fungsi:
- `getAllTasks()` → ambil seluruh tugas.
- `addTask(task)` → tambah tugas baru (dengan pengecekan judul unik).
- `updateTask(updatedTask)` → perbarui tugas berdasarkan `id`.
- `removeTask(id)` → hapus tugas.
- `toggleTask(id)` → ubah status selesai/belum.
- `getTaskById(id)` → ambil tugas tertentu.

**Mengapa penting:** Memisahkan logika data dari UI sehingga mudah diganti dengan database/API di masa depan.

### 5.3 BLoC Layer

Folder: `lib/blocs/`

- `task_event.dart`  
  - Mendefinisikan event yang dapat dipicu UI: tambah, ubah, hapus, toggle status, ganti filter.
  - Turunan `Equatable` agar mudah dibandingkan.

- `task_state.dart`  
  - Enum `FilterType` (all, active, completed).
  - Menyimpan data state: `allTasks`, `filter`, dan getter `filteredTasks`.

- `task_bloc.dart`  
  - Extend `Bloc<TaskEvent, TaskState>`.
  - Mendaftar handler untuk tiap event dan memanggil repository.
  - Setelah repository memperbarui data, emit state baru ke UI.

**Mengapa penting:** BLoC memisahkan manajemen state dari UI, sehingga logika aplikasi konsisten dan mudah diuji.

### 5.4 UI Layer

#### `lib/main.dart`

- Entry point aplikasi.
- Membuat instance `TaskRepository`.
- Mendaftarkan `TaskBloc` melalui `BlocProvider`.
- Menetapkan `HomeScreen` sebagai halaman awal.

#### Screen

- `home_screen.dart`  
  - Menampilkan ringkasan tugas (total, active, done) dan tombol filter.  
  - Menggunakan `BlocBuilder` untuk membaca state dan menggambar daftar tugas.  
  - Tombol `Add New Task` membuka `AddTaskScreen`.

- `add_task_screen.dart`  
  - Form tambah tugas: judul, deskripsi, prioritas.  
  - Saat submit, membuat `Task` baru dan dispatch `AddTaskEvent`.

- `update_task_screen.dart`  
  - Memuat data tugas yang dipilih.  
  - Mengizinkan edit judul, deskripsi, dan prioritas, lalu dispatch `UpdateTaskEvent`.

#### Widget Reusable

- `task_card.dart`  
  - Menampilkan card tugas dengan checkbox, judul, deskripsi, label prioritas, serta tombol edit & delete.

- `filter_button.dart`  
  - Widget tombol dengan style berbeda ketika dipilih.

- `custom_text_field.dart`  
  - Pembungkus `TextFormField` dengan validasi sederhana.

- `priority_picker.dart`  
  - Tiga tombol pilihan prioritas (Low/Medium/High).

**Mengapa penting:** Pembagian file mempermudah pemeliharaan dan memungkinkan reuse komponen UI.

---

## 6. Alur Pengembangan Praktis

1. **Konfigurasi form tambah tugas**
   - Implementasi `CustomTextField` dan `PriorityPicker`.
   - Pastikan validasi judul tidak kosong.
2. **Bangun BLoC**
   - Isi event, state, dan bloc.
   - Hubungkan dengan repository.
3. **Hubungkan UI dengan BLoC**
   - Bungkus aplikasi dengan `BlocProvider`.
   - Di `HomeScreen`, gunakan `BlocBuilder` untuk menampilkan daftar tugas.
4. **Tambah fitur edit & hapus**
   - Gunakan `TaskCard` untuk memicu event `ToggleTaskEvent`, `UpdateTaskEvent`, `RemoveTaskEvent`.
5. **Testing manual**
   - Jalankan `flutter run`.
   - Coba tambah, ubah, hapus, dan filter tugas.

---

## 7. Menjalankan & Mendiagnosis

1. Pastikan emulator atau perangkat terhubung:
   ```bash
   flutter devices
   ```
2. Jalankan aplikasi:
   ```bash
   flutter run
   ```
3. Jika build gagal:
   - `flutter clean` kemudian `flutter pub get`.
   - Pastikan SDK 34 terinstal.
   - Cek log detail: `flutter run -v` atau `.\android\gradlew.bat app:assembleDebug --stacktrace`.

---

## 8. Ide Pengembangan Lanjutan

- Simpan data ke database lokal (`sqflite`, `hive`) atau API.
- Tambah autentikasi sederhana (mis. login dummy).
- Implementasi notifikasi pengingat tugas.
- Buat tampilan tablet atau mode gelap.

---

## 9. Rangkuman

1. Siapkan environment Flutter + Android SDK.
2. `flutter create todo`.
3. Tambah dependency `flutter_bloc` dan `equatable`.
4. Buat struktur folder (models, repository, blocs, ui/screens, ui/widgets).
5. Implementasi model → repository → BLoC → UI secara bertahap.
6. Jalankan dan uji aplikasi di emulator/perangkat nyata.

Selamat belajar! Manfaatkan dokumen ini sebagai peta jalan, dan jangan ragu bereksperimen untuk memperkaya fitur aplikasi.

