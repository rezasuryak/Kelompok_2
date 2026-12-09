-- Tahap 1: DATE_FORMAT diganti rentang tanggal (jalankan sebelum membuat indeks tahap 2)
-- Tahap 2: query sama, dijalankan setelah index-optimization.sql
USE fasilitas_uji;

SELECT l.id_laporan, l.tanggal_lapor, pr.id_perbaikan, pr.status_penanganan,
       pr.biaya_jasa + COALESCE(SUM(ps.jumlah * ps.harga_saat_pakai), 0) AS total_biaya
FROM laporan l
JOIN perbaikan pr ON pr.id_laporan = l.id_laporan
LEFT JOIN pemakaian_suku_cadang ps
       ON ps.id_laporan = pr.id_laporan AND ps.id_perbaikan = pr.id_perbaikan
WHERE l.tingkat_urgensi = 'Tinggi'
  AND l.tanggal_lapor >= '2026-11-01'
  AND l.tanggal_lapor <  '2026-12-01'
GROUP BY l.id_laporan, l.tanggal_lapor, pr.id_perbaikan,
         pr.status_penanganan, pr.biaya_jasa;
