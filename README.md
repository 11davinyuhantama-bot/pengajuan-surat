# Sistem Pengajuan Surat Siswa

Aplikasi PHP Native + MySQL untuk proses pengajuan surat sekolah. Contoh koneksi menggunakan `root` tanpa password; edit `config/database.php` bila XAMPP Anda berbeda.

## Instalasi

1. Pasang XAMPP dan jalankan Apache serta MySQL.
2. Tempatkan folder proyek di `C:\xampp\htdocs\sistem_pengajuan_surat`. Buka `http://localhost/sistem_pengajuan_surat/`. Untuk URL `http://localhost/sistem-surat/`, ubah nama folder menjadi `sistem-surat` dan sesuaikan awalan `/sistem_pengajuan_surat` pada tautan internal.
3. Buka `http://localhost/phpmyadmin`, buat/import database melalui tab Import dengan file `database/db_surat_sekolah.sql`. SQL tersebut otomatis membuat `db_surat_sekolah`.
4. Atur host, nama database, username, dan password pada `config/database.php`. Jika database sudah pernah dibuat sebelum fitur RFID, impor `database/migrasi_rfid_admin.sql` melalui phpMyAdmin satu kali.
5. Untuk PDF, jalankan Composer dari folder proyek: `composer require dompdf/dompdf`. Tanpa Dompdf, tombol unduh membuka versi cetak browser (Print/Save as PDF).
6. Buka URL proyek di browser dan masuk memakai akun demo di bawah.

## Akun demo

Semua password: `password`

| Role | Username |
|---|---|
| Siswa | `siswa` (juga `siswa2`, `siswa3`) |
| TU | `tu` |
| Pejabat | `pejabat` |
| Admin | `admin` (username/password `admin` / `password`, atau RFID `0009404261`) |

## Alur

Siswa mengajukan surat dan lampiran → TU memverifikasi, meminta perbaikan, atau menolak → pejabat menyetujui dan sistem menerbitkan nomor atau menolak → surat yang disetujui dapat dipreview dan dicetak/diunduh. TU/admin mengelola laporan; admin mengelola akun dan jenis surat.

## Fitur dan catatan

- PDO prepared statements, password hash, session, pemeriksaan role, token CSRF, escaping HTML, validasi kepemilikan siswa, dan validasi MIME/ekstensi/ukuran lampiran.
- Nomor surat diterbitkan di transaksi dengan penguncian baris pengajuan (`FOR UPDATE`) dan unique constraint tahun/nomor urut serta pengajuan.
- Laporan menyediakan filter, CSV, dan cetak browser. Konfigurasi kop, alamat, dan kepala sekolah dapat disesuaikan pada `surat/preview.php` serta `surat/download.php`.
- Lampiran dibatasi 2 MB; pastikan `uploads/` dapat ditulis oleh Apache. `.htaccess` menonaktifkan eksekusi script pada Apache.
- Integrasi RFID tidak dibutuhkan untuk penggunaan aplikasi. Pembaca RFID yang bertindak sebagai keyboard dapat ditambahkan untuk mengisi NIS; validasi akun tetap perlu dilakukan oleh server.

## Masalah umum

- **Koneksi gagal:** pastikan MySQL aktif dan kredensial database sesuai.
- **404 atau tautan salah:** gunakan nama folder `sistem_pengajuan_surat`, atau sesuaikan prefix URL di `config/auth.php`, `includes/header.php`, dan halaman login.
- **Upload gagal:** periksa izin tulis `uploads/`, `file_uploads` di PHP, dan batas ukuran request PHP.
- **PDF:** pasang Dompdf melalui Composer; jika belum tersedia gunakan cetak browser.
- **Akun demo tidak masuk:** impor SQL kembali dan gunakan password `password`.
