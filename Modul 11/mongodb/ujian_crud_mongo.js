// UJIAN PRAKTIK BASIS DATA - KELOMPOK 2 | Demo CRUD MongoDB (mongosh)
use("Fasilitas_kampus_mongo");
const c = db.Laporan_kampus;

// 1. SELECT: filter + proyeksi (data sudah tertanam, tanpa JOIN)
c.find({ data_uji: { $ne: true }, tingkat_urgensi: "Tinggi", "perbaikan.status_penanganan": "Diproses" },
       { _id: 0, id_laporan: 1, deskripsi_kerusakan: 1, tingkat_urgensi: 1,
         "perbaikan.status_penanganan": 1, "perbaikan.biaya_jasa": 1 });

// 2. INSERT
c.insertOne({
  id_laporan: 9101, deskripsi_kerusakan: "Lampu ruang kelas mati", foto_bukti: null,
  tanggal_lapor: new Date(), tingkat_urgensi: "Sedang", id_pengguna: 2, id_fasilitas: 2, data_uji: true,
  perbaikan: [{ id_perbaikan: 1, tanggal_mulai: new Date(), tanggal_selesai: null,
                biaya_jasa: 50000, status_penanganan: "Diproses", id_teknisi: 1, pemakaian_suku_cadang: [] }],
  penilaian: null
});

// 3. UPDATE
c.updateOne({ id_laporan: 9101 }, { $set: { tingkat_urgensi: "Tinggi" } });
c.updateOne({ id_laporan: 9101, "perbaikan.id_perbaikan": 1 },
            { $set: { "perbaikan.$.status_penanganan": "Selesai", "perbaikan.$.tanggal_selesai": new Date() } });

// 4. DELETE
c.deleteOne({ id_laporan: 9101 });
c.countDocuments();  // kembali 302
