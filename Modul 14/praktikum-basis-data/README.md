# Praktikum Basis Data — Modul 14 (Kelompok 2)

Optimisasi query, transaksi, dan evaluasi jenis basis data pada proyek
Sistem Informasi Pelaporan dan Pengelolaan Kerusakan Fasilitas Kampus.

Anggota: Anis Ali Sohib (264311005), Dhafin Hasya Zaki (264311011), Reza Surya Kurniawan (264311027)

## Cara menjalankan
Gunakan MariaDB/MySQL (engine InnoDB) dengan database `fasilitas_kampus` sudah terpasang.

1. `mysql/setup/setup-test-data.sql` — membuat database uji `fasilitas_uji` (jalankan sekali).
2. `mysql/query/query-before.sql` — query awal; jalankan dengan EXPLAIN dan ANALYZE.
3. `mysql/query/query-after.sql` — tahap 1 (rentang tanggal), jalankan dengan EXPLAIN dan ANALYZE.
4. `mysql/index/index-optimization.sql` — membuat indeks komposit, lalu jalankan ulang query-after.
5. `mysql/transaction/transaction-test.sql` — empat skenario transaksi, lewat klien `mysql`.

Bukti pengujian ada di `evidence/`. Ringkasan analisis ada di `analysis/performance-and-tradeoff.md`.
