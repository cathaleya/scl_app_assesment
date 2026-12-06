# Panduan Uji Coba Aplikasi (Testing Guide)

Ada 3 cara untuk menjalankan aplikasi ini, tergantung perangkat yang Anda miliki saat ini.

## Persiapan (Wajib)

1. Buka **Terminal** (CMD/PowerShell/VS Code Terminal).
2. Masuk ke folder proyek:

   ```bash
   cd c:\bu_sri\aplikasi\src_mobile_app
   ```

---

## Opsi 1: Jalankan di Web (Paling Cepat & Ringan)

Jika Anda hanya ingin melihat tampilan (UI) tanpa setting ribet.

* **Perintah:**

    ```bash
    C:\src\flutter\bin\flutter.bat run -d chrome
    ```

* **Hasil:** Aplikasi akan terbuka di Google Chrome.
* **Catatan:** Fitur rekam suara mungkin meminta izin browser.

## Opsi 2: Jalankan di Windows (Desktop App)

Melihat aplikasi seolah-olah software PC.

* **Perintah:**

    ```bash
    C:\src\flutter\bin\flutter.bat run -d windows
    ```

* **Syarat:** Harus sudah install Visual Studio C++ (Jika gagal, gunakan Opsi 1).

## Opsi 3: Jalankan di HP Android (Real Device)

Ini yang paling akurat/asli ("Authentic Assessment").

1. Sambungkan HP Android ke Laptop pakai kabel data.
2. Aktifkan "Developer Options" & "USB Debugging" di HP.
3. **Perintah:**

    ```bash
    C:\src\flutter\bin\flutter.bat run
    ```

    (Lalu pilih ID perangkat HP Anda jika diminta).

---

## Troubleshooting Biasa

* **"Command not found"**: Gunakan path lengkap `C:\src\flutter\bin\flutter.bat` seperti contoh di atas jika Anda belum restart laptop setelah install Flutter.
* **Stuck di "Gradle..."**: Saat pertama kali run di Android, butuh koneksi internet kencang untuk download tool build (bisa 5-10 menit). Tunggu saja.
