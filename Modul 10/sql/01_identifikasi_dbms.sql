-- Modul 10: Identifikasi DBMS dan konfigurasi server
-- Pilih database fasilitas_kampus terlebih dahulu jika diperlukan.

SELECT
    VERSION() AS versi_dbms,
    @@version_comment AS distribusi_dbms,
    @@port AS port_server,
    @@datadir AS lokasi_data,
    @@hostname AS nama_host;

-- Periksa storage engine default.
SHOW VARIABLES LIKE 'default_storage_engine';

-- Periksa engine yang digunakan tabel-tabel pada database aktif.
SELECT
    TABLE_NAME,
    ENGINE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
