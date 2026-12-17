# Modul 10 — DBMS dan Aplikasi Basis Data

Repository ini berisi script SQL pendukung praktikum Modul 10 Kelompok 2, berdasarkan dokumen laporan Modul 10.

## Lingkungan yang digunakan
- XAMPP
- MariaDB/MySQL
- Storage engine InnoDB
- phpMyAdmin sebagai aplikasi pengelola basis data
- Database proyek: `fasilitas_kampus`

## Isi repository
| File | Isi |
|---|---|
| `sql/01_identifikasi_dbms.sql` | Pemeriksaan versi DBMS, engine, dan konfigurasi server |
| `sql/02_uji_integritas_fk.sql` | Pengujian Foreign Key dan ON DELETE RESTRICT |
| `sql/03_crud_suku_cadang.sql` | Contoh operasi CRUD pada tabel `suku_cadang` |
| `sql/04_transaksi_commit_rollback.sql` | Contoh transaksi COMMIT dan ROLLBACK |
| `sql/05_explain_dan_index.sql` | EXPLAIN sebelum/sesudah indeks tanggal |
| `sql/06_laporan_simulasi.sql` | Pembuatan tabel simulasi dan contoh pengisian data |

## Cara menjalankan
1. Buka phpMyAdmin dan pilih database `fasilitas_kampus`.
2. Pastikan tabel yang sudah ada di database kelompok tidak ditimpa.
3. Jalankan script satu per satu sesuai kebutuhan.
4. Script pengujian FK sengaja berisi perintah yang diharapkan gagal (`id_gedung = 999`) untuk membuktikan constraint bekerja. Jalankan perintah uji tersebut secara terpisah.
5. Jalankan `EXPLAIN` sebelum dan sesudah membuat indeks untuk membandingkan rencana eksekusi.

## Catatan penting
- Script disusun dari SQL dan nama tabel/kolom yang dapat dibaca pada laporan. Beberapa struktur tabel sumber lengkap tidak tercantum dalam dokumen, sehingga script CRUD dan FK mengasumsikan tabel proyek kelompok sudah tersedia.
- `laporan_simulasi` adalah tabel simulasi performa yang terpisah dari data operasional. Jangan jalankan pembuatan tabel jika tabel dengan nama yang sama sudah ada.
- Hasil `EXPLAIN`, jumlah baris, dan waktu eksekusi dapat berbeda pada komputer atau versi DBMS lain.
- Jangan memasukkan data uji ke database produksi/utama. Gunakan salinan atau database latihan.
