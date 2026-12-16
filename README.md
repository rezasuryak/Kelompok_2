# Sistem Informasi Pelaporan dan Pengelolaan Kerusakan Fasilitas Kampus
Kelompok 2: Anis Ali Sohib (264311005), Dhafin Hasya Zaki (264311011), Reza Surya Kurniawan (264311027)

Proses bisnis: pelaporan kerusakan, penanganan teknisi, pemakaian suku cadang, penyelesaian, dan penilaian.
Rancangan ada di `design/rancangan.md`.

## Cara menjalankan
1. MariaDB: `mysql -u root < mysql/fasilitas_kampus.sql`
2. Impor data MongoDB:
   `mongoimport --db Fasilitas_kampus_mongo --collection Laporan_kampus --file target-db/Laporan_kampus.json --jsonArray`
3. Uji CRUD: `mongosh target-db/crud.js`

Bukti eksekusi ada di `evidence/`.
