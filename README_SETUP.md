# Setup Project E-Jurnal Android

Karena folder ini dibuat secara manual (tanpa command CLI `flutter create`), Anda perlu melakukan beberapa langkah inisialisasi awal agar bisa dijalankan di Android Studio / VS Code.

## Prasyarat

Pastikan Anda sudah menginstall:

1. **Flutter SDK** (Terbaru)
2. **Android Studio** (dengan Android SDK & Emulator)
3. **VS Code** (Opsional, tapi direkomendasikan)

## Langkah 1: Inisialisasi Ulang (Hydrate)

Buka terminal/CMD di dalam folder `src_mobile_app` ini, lalu jalankan perintah berikut untuk melengkapi file sistem Android/iOS yang hilang:

```bash
flutter create .
```

*(Tanda titik `.` itu penting, artinya "di folder ini")*

## Langkah 2: Install Dependencies

Setelah file sistem dibuat, jalankan:

```bash
flutter pub get
```

## Langkah 3: Jalankan Aplikasi

Hubungkan HP Android (Mode Debugging aktif) atau nyalakan Emulator, lalu:

```bash
flutter run
```

---

## Struktur Folder (MVVM)

- **lib/models**: Data structure (Siswa, Jurnal, User)
- **lib/views**: Tampilan UI (Screen, Widget)
- **lib/viewmodels**: Logika bisnis & State management
- **lib/services**: Koneksi ke Firebase/API
- **lib/utils**: Helper, Constants, Theme
