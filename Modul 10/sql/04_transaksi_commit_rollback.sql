-- Modul 10: Demonstrasi transaksi
-- Tabel suku_cadang harus menggunakan InnoDB.
-- Contoh ini mengikuti pola transaksi UPDATE stok yang ditunjukkan pada laporan.

-- Periksa engine tabel terlebih dahulu:
SHOW TABLE STATUS LIKE 'suku_cadang';

-- Contoh ROLLBACK: perubahan stok dibatalkan.
START TRANSACTION;
UPDATE suku_cadang
SET stok = stok - 20
WHERE nama_suku_cadang = 'Kabel NYM 2x1.5';
SELECT nama_suku_cadang, stok
FROM suku_cadang
WHERE nama_suku_cadang = 'Kabel NYM 2x1.5';
ROLLBACK;

-- Periksa bahwa stok kembali seperti sebelum transaksi.
SELECT nama_suku_cadang, stok
FROM suku_cadang
WHERE nama_suku_cadang = 'Kabel NYM 2x1.5';

-- Contoh COMMIT: jalankan hanya pada data uji yang aman.
-- START TRANSACTION;
-- UPDATE suku_cadang
-- SET stok = stok + 1
-- WHERE nama_suku_cadang = 'Kabel NYM 2x1.5';
-- COMMIT;
