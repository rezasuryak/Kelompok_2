# Memuat data ke MongoDB

Metode yang dipakai: MongoDB Compass.

1. Sambungkan ke `mongodb://localhost:27017`.
2. Buat database `Fasilitas_kampus_mongo`, koleksi `Laporan_kampus`.
3. Add Data > Import JSON file > pilih `laporan_kampus_mongodb.json`.
4. Hasil yang diharapkan: "Import completed. 302 documents imported."

Alternatif lewat terminal:

```bash
mongoimport --uri "mongodb://localhost:27017" --db Fasilitas_kampus_mongo \
  --collection Laporan_kampus --file laporan_kampus_mongodb.json --jsonArray
```

Setelah impor, jalankan `target-dbms/crud/01_tandai_data_uji.js` dan `target-dbms/workload-query/validasi.js`.
