# Lembar Kerja Modul 15

## A. Identitas Proyek
| Komponen | Keterangan |
|---|---|
| Nama kelompok | Kelompok 2 |
| Anggota | Anis Ali Sohib (264311005), Dhafin Hasya Zaki (264311011), Reza Surya Kurniawan (264311027) |
| Objek dan proses bisnis | Pelaporan dan pengelolaan kerusakan fasilitas kampus |
| DBMS sumber | MySQL/MariaDB |
| DBMS tujuan | MongoDB |
| Repositori | https://github.com/rezasuryak/Kelompok_2.git |

## B. Pemetaan
| No | Proses bisnis | Tabel MariaDB | Struktur MongoDB |
|---|---|---|---|
| 1 | Pelaporan | laporan, pengguna, fasilitas | dokumen Laporan_kampus |
| 2 | Penanganan | perbaikan, teknisi | array perbaikan |
| 3 | Suku cadang | pemakaian_suku_cadang, suku_cadang | array pemakaian_suku_cadang |

## C. Bukti CRUD
Perintah lengkap: `target-db/crud.js`.

| Operasi | Perintah | Hasil |
|---|---|---|
| SELECT | find() | laporan ID 1 tampil |
| INSERT | insertOne() | laporan 999001 ditambahkan |
| UPDATE | updateOne() | status menjadi Selesai |
| DELETE | deleteOne() | laporan 999001 terhapus |
