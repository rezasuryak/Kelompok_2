# Pemetaan struktur MySQL ke MongoDB

| MySQL | MongoDB | Transformasi |
| --- | --- | --- |
| `laporan` | Dokumen utama koleksi `Laporan_kampus` | Satu dokumen per laporan; `tanggal_lapor` menjadi Date |
| `perbaikan` | Array `perbaikan[]` | Dikelompokkan per `id_laporan`; tanggal menjadi Date (boleh null) |
| `pemakaian_suku_cadang` | Array `pemakaian_suku_cadang[]` dalam perbaikan | Dikelompokkan per `id_laporan` + `id_perbaikan` |
| `penilaian` | Objek `penilaian` | Relasi 1:1; null jika belum ada |
| PK `id_*` | Field `id_*` dipertahankan, `_id` otomatis (ObjectId) | Untuk penelusuran dan validasi silang |
| FK `id_pengguna`, `id_fasilitas`, `id_teknisi`, `id_suku_cadang` | Field referensi ID | Tanpa constraint; data master tetap di MySQL |

Tidak dimigrasikan: pengguna, gedung, ruangan, fasilitas, teknisi, pemasok, suku_cadang,
rekap_laporan_gedung, dosen, mahasiswa, email_pengguna.
