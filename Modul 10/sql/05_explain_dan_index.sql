-- Modul 10: Analisis EXPLAIN sebelum dan sesudah indeks
USE fasilitas_kampus;

-- 1. Rencana eksekusi sebelum indeks (jika indeks belum ada).
EXPLAIN
SELECT id_laporan, id_pengguna, tanggal_lapor, tingkat_urgensi
FROM laporan_simulasi
WHERE tanggal_lapor >= '2026-10-01'
  AND tanggal_lapor <  '2026-11-01';

-- 2. Buat indeks pada kolom tanggal.
CREATE INDEX idx_simulasi_tanggal
ON laporan_simulasi (tanggal_lapor);

-- 3. Periksa indeks yang tersedia.
SHOW INDEX FROM laporan_simulasi;

-- 4. Rencana eksekusi sesudah indeks untuk rentang selektif satu hari.
EXPLAIN
SELECT id_laporan
FROM laporan_simulasi
WHERE tanggal_lapor >= '2026-10-05'
  AND tanggal_lapor <  '2026-10-06';

-- 5. Perbandingan: fungsi pada kolom dapat menghambat penggunaan range index.
EXPLAIN
SELECT id_laporan
FROM laporan_simulasi
WHERE DATE(tanggal_lapor) = '2026-10-05';

-- 6. Contoh rentang tanggal yang disarankan agar indeks dapat dipertimbangkan.
EXPLAIN
SELECT id_laporan
FROM laporan_simulasi
WHERE tanggal_lapor >= '2026-10-05'
  AND tanggal_lapor <  '2026-10-06';
