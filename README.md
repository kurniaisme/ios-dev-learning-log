# ios-dev-learning-log

Logbook perjalanan belajar pemrograman Swift & pengembangan iOS secara bertahap dan konsisten.

- **Lingkungan Kerja:** Xcode Playground (macOS & Xcode terbaru)
- **Prinsip Utama:** Memahami setiap baris kode & arsitektur, menghindari *blind copy-paste*, serta mengikuti standar dokumentasi Apple terbaru.

---

## Day 1: Cara Kerja Program, Variables, dan Constants

### Evaluasi Asesmen Awal
1. **Logika & Eksekusi:** Memahami *sequential execution* (eksekusi berurutan dari atas ke bawah) dan pembaruan nilai variabel.
2. **Kendala Utama:** Menghindari tutorial lawas yang API-nya sudah *deprecated* atau alur/tampilannya tidak sesuai Xcode terbaru; selalu mengacu pada standar dokumentasi Apple terkini.
3. **Lingkungan Kerja:** Menggunakan **Xcode Playground** sebagai ruang latihan cepat sebelum masuk ke struktur *project* penuh.

### A. Learning Objectives
- **Apa yang dipelajari:** Cara komputer mengeksekusi instruksi (*sequential execution*), kerja memori dasar (RAM), serta perbedaan *Variable* (`var`) dan *Constant* (`let`) di Swift.
- **Mengapa penting:** Menyimpan dan mengamankan data di memori menjadi fondasi fitur aplikasi iOS; pemilihan `var` vs `let` yang tepat mencegah data penting berubah secara tidak sengaja.
- **Target kemampuan:** Menyiapkan file Playground di Xcode secara mandiri, memilih `var` atau `let` sesuai kebutuhan mutabilitas data, dan memprediksi alur eksekusi baris demi baris.

### B. Concept Explanation
1. **Bagaimana Program Bekerja:** Komputer menjalankan daftar instruksi secara berurutan dari atas ke bawah sesuai *algorithm* yang ditulis.
2. **Memori, `var`, dan `let`:**
   - **`var` (Variable):** Ruang simpan yang nilainya **bisa diubah** selama program berjalan (contoh: `saldoDompet`, `totalAkhir`).
   - **`let` (Constant):** Ruang simpan yang nilainya **dikunci** setelah diinisialisasi; mencoba mengubahnya akan menimbulkan *compile-time error* (contoh: `namaPembeli`, `hargaBuku1`, `voucher`).
   - **Standar Profesional Apple:** Utamakan `let` sebagai *default*; gunakan `var` hanya jika data memang perlu berubah.
3. **Aturan Penamaan (`camelCase`):** Huruf pertama kecil, awal kata berikutnya huruf kapital tanpa spasi (contoh: `namaPembeli`, `totalPembayaranAkhir`).
