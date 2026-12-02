# Praktikum Basis Data: Migrasi Selektif MySQL ke MongoDB

**Modul 13: Perintah SQL dengan MySQL (Polyglot Persistence)**
Mata kuliah Basis Data Teori (RPL24107), **Kelompok 2**
Studi kasus: Sistem Informasi Pelaporan dan Pengelolaan Kerusakan Fasilitas Kampus

## Anggota

| Nama | NIM |
| --- | --- |
| Anis Ali Sohib | 264311005 |
| Dhafin Hasya Zaki | 264311011 |
| Reza Surya Kurniawan | 264311027 |

## Ringkasan

| Komponen | Keterangan |
| --- | --- |
| DBMS sumber | MySQL (MariaDB 10.4.32, phpMyAdmin 5.2.1), database `fasilitas_kampus` |
| DBMS tujuan | MongoDB 9.0.8 Community (Document Database), Compass 1.53.3 |
| Database / koleksi | `Fasilitas_kampus_mongo` / `Laporan_kampus` (huruf L kapital) |
| Data dimigrasikan | `laporan`, `perbaikan`, `pemakaian_suku_cadang`, `penilaian` digabung menjadi satu dokumen bertingkat |
| Tetap di MySQL | `pengguna`, `gedung`, `ruangan`, `fasilitas`, `teknisi`, `pemasok`, `suku_cadang`, `rekap_laporan_gedung`, `dosen`, `mahasiswa`, `email_pengguna` |

## Struktur repositori

```
praktikum-basis-data/
├── mysql/
│   └── source-schema-and-data/   dump MySQL dan query validasi jumlah
├── migration/
│   ├── extraction/               ekspor 4 tabel ke CSV
│   ├── transformation/           CSV ke JSON bertingkat (Python)
│   └── loading/                  impor ke MongoDB
├── target-dbms/
│   ├── structure/                pemetaan, contoh dokumen, indeks
│   ├── crud/                     tandai data uji dan operasi CRUD
│   └── workload-query/           query workload A-F dan validasi
├── evidence/
│   └── screenshots/              Gambar 1-15 dari laporan
├── docs/                         laporan praktikum (.docx)
└── README.md
```

## Alur kerja

1. **Extraction**: ekspor empat tabel dari MySQL ke CSV (`migration/extraction/ekspor_csv.sql`).
2. **Transformation**: `python migration/transformation/csv_ke_json.py <folder_csv> laporan_kampus_mongodb.json`.
3. **Loading**: impor JSON ke koleksi `Laporan_kampus` (`migration/loading/impor.md`).
4. **CRUD dan workload**: jalankan skrip pada `target-dbms/` dengan `mongosh "mongodb://localhost:27017" --file <skrip>.js`.
5. **Validasi**: bandingkan hasil `validasi.js` dengan `validasi_count.sql`.

## Hasil validasi

| Entitas | MySQL | MongoDB | Status |
| --- | --- | --- | --- |
| Laporan | 302 | 302 | Sama |
| Perbaikan | 2 | 2 | Sama |
| Pemakaian suku cadang | 2 | 2 | Sama |
| Penilaian | 1 | 1 | Sama |

Bukti: [`evidence/screenshots/`](evidence/screenshots/). Laporan lengkap: [`docs/Laporan_Modul_13_Kelompok_2.docx`](docs/Laporan_Modul_13_Kelompok_2.docx).

## Catatan

- 300 dari 302 laporan adalah data uji dan ditandai `data_uji: true`.
- `foto_bukti` seluruhnya NULL sehingga tidak dimigrasikan.
- `id_perbaikan` tidak unik secara global; selalu cocokkan bersama `id_laporan`.
- Trigger MySQL (`sp_refresh_rekap_laporan`) tidak berjalan di MongoDB.
