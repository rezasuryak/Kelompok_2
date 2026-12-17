# Modul 9 — JOIN dan Denormalisasi Database

Repository ini berisi berkas SQL praktikum Modul 9 berdasarkan dokumen `Modul 9.docx`.

## Konteks
Database yang digunakan adalah `fasilitas_kampus`. Query JOIN menggabungkan lima tabel:
`gedung`, `ruangan`, `fasilitas`, `laporan`, dan `perbaikan`.

Tabel rekapitulasi yang digunakan bernama `rekap_laporan_gedung`, dengan kolom:
- `id_gedung`
- `total_laporan`
- `jml_menunggu`
- `jml_diproses`
- `jml_selesai`
- `terakhir_diperbarui`

## Isi repository
1. `sql/01_query_join.sql` — query laporan per gedung menggunakan JOIN dan agregasi.
2. `sql/02_denormalisasi_rekap.sql` — membuat tabel rekapitulasi dan mengisinya dari query agregasi.
3. `sql/03_query_baca_rekap.sql` — membaca hasil denormalisasi tanpa JOIN/agregasi.
4. `sql/04_prosedur_refresh_rekap.sql` — prosedur untuk membangun ulang isi tabel rekap.

## Cara menjalankan
1. Pastikan database `fasilitas_kampus` dan lima tabel sumber sudah tersedia.
2. Pilih database `fasilitas_kampus` di phpMyAdmin atau jalankan `USE fasilitas_kampus;`.
3. Jalankan berkas secara berurutan: `01`, `02`, `04`, lalu `03`.
4. Untuk memperbarui rekap setelah data sumber berubah, jalankan:
   ```sql
   CALL sp_refresh_rekap();
   ```

## Catatan penting
- Script ini ditujukan untuk MySQL/MariaDB.
- Script tidak membuat tabel sumber karena struktur lengkap kelima tabel tersebut tidak dicantumkan sebagai DDL dalam dokumen.
- Prosedur refresh disediakan sebagai mekanisme pembaruan manual. Trigger otomatis perlu disesuaikan dengan struktur tabel dan aturan perubahan data pada database kelompok.
- Angka waktu eksekusi pada dokumen praktikum adalah hasil pengujian saat itu; hasil di komputer lain dapat berbeda.
