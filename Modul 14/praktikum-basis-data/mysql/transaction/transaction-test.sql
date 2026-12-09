-- Jalankan lewat klien mysql (satu koneksi), skenario satu per satu.
-- Pastikan engine tabel InnoDB.
USE fasilitas_uji;

-- 1. UPDATE + COMMIT
SELECT * FROM perbaikan WHERE id_laporan = 1;
START TRANSACTION;
UPDATE perbaikan SET status_penanganan = 'Selesai', tanggal_selesai = NOW()
WHERE id_laporan = 1 AND id_perbaikan = 1;
COMMIT;
SELECT * FROM perbaikan WHERE id_laporan = 1;

-- 2. UPDATE + ROLLBACK
SELECT id_laporan, tanggal_lapor, tingkat_urgensi FROM laporan WHERE id_laporan = 2;
START TRANSACTION;
UPDATE laporan SET tingkat_urgensi = 'Tinggi' WHERE id_laporan = 2;
SELECT id_laporan, tanggal_lapor, tingkat_urgensi FROM laporan WHERE id_laporan = 2;
ROLLBACK;
SELECT id_laporan, tanggal_lapor, tingkat_urgensi FROM laporan WHERE id_laporan = 2;

-- 3. Beberapa operasi + COMMIT
SELECT id_laporan, tingkat_urgensi FROM laporan WHERE id_laporan = 1000;
SELECT id_laporan, status_penanganan, tanggal_selesai FROM perbaikan WHERE id_laporan = 1000;
START TRANSACTION;
UPDATE laporan SET tingkat_urgensi = 'Sedang' WHERE id_laporan = 1000;
UPDATE perbaikan SET status_penanganan = 'Selesai', tanggal_selesai = NOW()
WHERE id_laporan = 1000 AND id_perbaikan = 1;
COMMIT;
SELECT id_laporan, tingkat_urgensi FROM laporan WHERE id_laporan = 1000;
SELECT id_laporan, status_penanganan, tanggal_selesai FROM perbaikan WHERE id_laporan = 1000;

-- 4. Transaksi dengan kesalahan (ERROR 1062 disengaja)
SELECT id_laporan, tingkat_urgensi FROM laporan WHERE id_laporan = 2;
START TRANSACTION;
UPDATE laporan SET tingkat_urgensi = 'Rendah' WHERE id_laporan = 2;
INSERT INTO perbaikan SELECT * FROM perbaikan WHERE id_laporan = 1 AND id_perbaikan = 1;
SELECT id_laporan, tingkat_urgensi FROM laporan WHERE id_laporan = 2;
ROLLBACK;
SELECT id_laporan, tingkat_urgensi FROM laporan WHERE id_laporan = 2;
