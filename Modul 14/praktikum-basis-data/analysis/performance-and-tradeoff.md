# Analisis Performa dan Trade-Off — Modul 14, Kelompok 2

Proyek: Sistem Informasi Pelaporan dan Pengelolaan Kerusakan Fasilitas Kampus
DBMS utama: MariaDB 10.4.32 (database uji `fasilitas_uji`). DBMS tambahan: MongoDB.

## Perbandingan optimisasi

Kebutuhan: total biaya penanganan laporan urgensi Tinggi pada November 2026.

| Indikator | Sebelum | Tahap 1 (rentang tanggal) | Tahap 2 (+ indeks komposit) |
|---|---|---|---|
| Access type | pr: ALL; ps: ref; l: eq_ref | l: range; pr: ref; ps: ref | l: range; pr: ref; ps: ref |
| Indeks digunakan | pr: tidak ada | l: idx_laporan_tanggal | l: idx_laporan_urgensi_tanggal |
| Estimasi rows | pr: 19.734 | l: 1.952 | l: 84 |
| Extra | pr: Using temporary; Using filesort | l: Using index condition; Using where; Using temporary; Using filesort | l: Using where; Using index; Using temporary; Using filesort |
| Jumlah hasil | 84 | 84 | 84 |
| Waktu (detik, satu kali ukur) | 0,0572 | 0,0063 | 0,0017 |

Catatan: waktu berasal dari satu kali pengukuran sehingga dapat dipengaruhi cache. Indeks tambahan memerlukan ruang penyimpanan dan menambah beban INSERT, UPDATE, dan DELETE.

## Transaksi

| Skenario | Hasil |
|---|---|
| UPDATE + COMMIT | Status Diproses menjadi Selesai, tersimpan |
| UPDATE + ROLLBACK | Urgensi Sedang → Tinggi → kembali Sedang |
| Beberapa operasi + COMMIT | Dua tabel berubah dalam satu transaksi |
| Kesalahan (ERROR 1062) | Error tidak otomatis membatalkan transaksi; perlu ROLLBACK |

## Trade-off DBMS tambahan

- Workload MongoDB: membaca satu laporan beserta riwayat penanganan, suku cadang, dan penilaian.
- Keunggulan: data bertingkat dibaca dalam satu dokumen tanpa JOIN; skema fleksibel.
- Keterbatasan: tidak ada foreign key seperti di MySQL; data bisa tidak sinkron; trigger MySQL tidak berjalan di MongoDB.
- Tetap di MySQL: pengguna, gedung, ruangan, fasilitas, teknisi, pemasok, suku cadang, rekap laporan gedung, dosen, mahasiswa, email pengguna.
- Alasan: data master dan rekap membutuhkan relasi, constraint, dan konsistensi.
- Usulan (belum diimplementasikan): MySQL sebagai sumber data utama; MongoDB sebagai salinan untuk pembacaan yang disinkronkan oleh aplikasi.
