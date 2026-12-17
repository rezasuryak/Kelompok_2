-- Modul 9: Prosedur untuk menyegarkan tabel rekapitulasi
-- Jalankan sekali untuk membuat prosedur.
-- Panggil CALL sp_refresh_rekap(); setiap kali data sumber berubah
-- sampai trigger otomatis yang sesuai diterapkan.
USE fasilitas_kampus;

DROP PROCEDURE IF EXISTS sp_refresh_rekap;

DELIMITER //
CREATE PROCEDURE sp_refresh_rekap()
BEGIN
    DELETE FROM rekap_laporan_gedung;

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
    GROUP BY g.id_gedung;
END//
DELIMITER ;

-- Jalankan perintah ini setelah membuat prosedur:
-- CALL sp_refresh_rekap();
