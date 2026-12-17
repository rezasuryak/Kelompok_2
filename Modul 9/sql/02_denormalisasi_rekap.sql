-- Modul 9: Membuat tabel rekapitulasi (denormalisasi)
-- Jalankan setelah database fasilitas_kampus dan tabel sumber tersedia.
USE fasilitas_kampus;

CREATE TABLE IF NOT EXISTS rekap_laporan_gedung (
    id_gedung INT NOT NULL,
    total_laporan INT NOT NULL DEFAULT 0,
    jml_menunggu INT NOT NULL DEFAULT 0,
    jml_diproses INT NOT NULL DEFAULT 0,
    jml_selesai INT NOT NULL DEFAULT 0,
    terakhir_diperbarui DATETIME NOT NULL
        DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id_gedung)
);

-- Isi awal tabel rekap berdasarkan tabel sumber.
-- Jika tabel rekap sudah berisi data, hapus/refresh isinya dengan prosedur
-- pada file 04_prosedur_refresh_rekap.sql.
INSERT INTO rekap_laporan_gedung
    (id_gedung, total_laporan, jml_menunggu, jml_diproses, jml_selesai)
SELECT
    g.id_gedung,
    COUNT(DISTINCT l.id_laporan) AS total_laporan,
    COALESCE(SUM(p.status_penanganan = 'Menunggu'), 0) AS jml_menunggu,
    COALESCE(SUM(p.status_penanganan = 'Diproses'), 0) AS jml_diproses,
    COALESCE(SUM(p.status_penanganan = 'Selesai'), 0) AS jml_selesai
FROM gedung g
LEFT JOIN ruangan r
    ON r.id_gedung = g.id_gedung
LEFT JOIN fasilitas f
    ON f.id_ruangan = r.id_ruangan
LEFT JOIN laporan l
    ON l.id_fasilitas = f.id_fasilitas
LEFT JOIN perbaikan p
    ON p.id_laporan = l.id_laporan
GROUP BY
    g.id_gedung
ON DUPLICATE KEY UPDATE
    total_laporan = VALUES(total_laporan),
    jml_menunggu = VALUES(jml_menunggu),
    jml_diproses = VALUES(jml_diproses),
    jml_selesai = VALUES(jml_selesai),
    terakhir_diperbarui = CURRENT_TIMESTAMP;
