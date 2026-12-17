# Rancangan Basis Data

## Alur proses bisnis
```mermaid
flowchart LR
  A[Pelaporan] --> B[Penanganan teknisi] --> C[Pemakaian suku cadang] --> D[Selesai] --> E[Penilaian]
```

## Relasi di MariaDB (tabel utama)
```mermaid
erDiagram
  gedung ||--o{ ruangan : memiliki
  ruangan ||--o{ fasilitas : berisi
  pemasok ||--o{ suku_cadang : memasok
  laporan ||--o{ penilaian : dinilai
  pengguna ||--o{ laporan : membuat
  fasilitas ||--o{ laporan : dilaporkan
  laporan ||--o{ perbaikan : ditangani
  teknisi ||--o{ perbaikan : mengerjakan
  perbaikan ||--o{ pemakaian_suku_cadang : memakai
  suku_cadang ||--o{ pemakaian_suku_cadang : digunakan
```

## Struktur dokumen MongoDB (Laporan_kampus)
```text
id_laporan, deskripsi_kerusakan, foto_bukti, tanggal_lapor,
tingkat_urgensi, id_pengguna, id_fasilitas, penilaian
perbaikan[]
  id_perbaikan, tanggal_mulai, tanggal_selesai, biaya_jasa,
  status_penanganan, id_teknisi
  pemakaian_suku_cadang[]
    id_suku_cadang, jumlah, harga_saat_pakai
```
