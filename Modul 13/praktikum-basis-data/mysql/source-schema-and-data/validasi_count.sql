-- Jalankan di phpMyAdmin pada database fasilitas_kampus
SELECT 'laporan' AS entitas, COUNT(*) AS jumlah FROM laporan
UNION ALL SELECT 'perbaikan', COUNT(*) FROM perbaikan
UNION ALL SELECT 'pemakaian_suku_cadang', COUNT(*) FROM pemakaian_suku_cadang
UNION ALL SELECT 'penilaian', COUNT(*) FROM penilaian;
-- Diharapkan: 302, 2, 2, 1
