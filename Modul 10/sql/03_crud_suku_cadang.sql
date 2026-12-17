-- Modul 10: Contoh CRUD untuk tabel suku_cadang
-- Berdasarkan nama tabel/kolom yang terlihat pada bukti praktikum.
-- Pastikan tabel suku_cadang memiliki kolom nama_suku_cadang dan stok.

-- CREATE
INSERT INTO suku_cadang (nama_suku_cadang, stok)
VALUES ('Contoh Komponen Praktikum', 10);

-- READ
SELECT nama_suku_cadang, stok
FROM suku_cadang
ORDER BY nama_suku_cadang;

-- UPDATE
UPDATE suku_cadang
SET stok = stok + 5
WHERE nama_suku_cadang = 'Contoh Komponen Praktikum';

-- DELETE
DELETE FROM suku_cadang
WHERE nama_suku_cadang = 'Contoh Komponen Praktikum';
