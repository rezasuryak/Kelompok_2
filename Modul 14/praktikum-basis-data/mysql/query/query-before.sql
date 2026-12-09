-- Kebutuhan: total biaya penanganan laporan urgensi Tinggi pada November 2026
USE fasilitas_uji;

-- EXPLAIN / ANALYZE: tambahkan kata EXPLAIN atau ANALYZE di depan SELECT
SELECT l.id_laporan, l.tanggal_lapor, pr.id_perbaikan, pr.status_penanganan,
       pr.biaya_jasa + COALESCE(SUM(ps.jumlah * ps.harga_saat_pakai), 0) AS total_biaya
FROM laporan l
JOIN perbaikan pr ON pr.id_laporan = l.id_laporan
LEFT JOIN pemakaian_suku_cadang ps
       ON ps.id_laporan = pr.id_laporan AND ps.id_perbaikan = pr.id_perbaikan
WHERE l.tingkat_urgensi = 'Tinggi'
  AND DATE_FORMAT(l.tanggal_lapor, '%Y-%m') = '2026-11'
GROUP BY l.id_laporan, l.tanggal_lapor, pr.id_perbaikan,
         pr.status_penanganan, pr.biaya_jasa;
