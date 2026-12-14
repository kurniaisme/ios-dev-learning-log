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


## Day 2: Data Types, Type Safety, dan Type Inference

### A. Learning Objectives
- **Apa yang dipelajari:** Empat tipe data fundamental di Swift (`Int`, `Double`, `String`, `Bool`), konsep *Type Safety*, cara kerja *Type Inference* vs *Type Annotation*, serta konversi tipe data (*Type Conversion*).
- **Mengapa penting:** Swift bersifat *strongly typed*; mencampur tipe data secara langsung (seperti `Int` dan `Double`) akan memicu *compile-time error*. Pemahaman ini mencegah *bug* perhitungan finansial dan kesalahan tampilan data di aplikasi.
- **Target kemampuan:** Menentukan tipe data yang tepat untuk setiap informasi, menulis deklarasi secara eksplisit maupun implisit, melakukan konversi numerik secara aman, serta membaca dan memperbaiki error terkait *Type Safety*.

### B. Concept Explanation
1. **Empat Tipe Data Fundamental di Swift:**
   - **`Int` (Integer):** Bilangan bulat tanpa koma (contoh: `10`, `-5`, `200000`). Cocok untuk stok, umur, atau skor.
   - **`Double`:** Angka desimal presisi tinggi 64-bit menggunakan titik `.` sebagai pemisah (contoh: `3.14`, `0.15`, `99.5`). Merupakan standar rekomendasi Apple untuk angka desimal dibanding `Float`.
   - **`String`:** Kumpulan karakter atau teks yang diapit tanda kutip ganda (contoh: `"Kurnia"`, `"Rp 50.000"`, `""`).
   - **`Bool` (Boolean):** Nilai logika yang hanya bernilai `true` atau `false` untuk menentukan kondisi aplikasi (contoh: `isLoggedIn = true`).
2. **Type Inference vs Type Annotation:**
   - **Type Inference:** Kemampuan *compiler* Swift menebak tipe data secara otomatis dari nilai awal (contoh: `let kota = "Jakarta"` otomatis menjadi `String`).
   - **Type Annotation:** Penulisan tipe data secara eksplisit menggunakan titik dua `:` setelah nama variabel (contoh: `var persentaseDiskon: Double = 10`). Digunakan saat nilai awal tampak seperti bilangan bulat namun harus disimpan sebagai desimal, atau saat mendeklarasikan variabel tanpa nilai awal.
3. **Type Safety & Type Conversion:**
   - Swift mengunci tipe data variabel sejak awal deklarasi dan tidak akan menggabungkan `Int` dengan `Double` dalam operasi matematika secara otomatis.
   - Operasi antar-tipe numerik memerlukan konversi eksplisit seperti `Double(hargaBarang)`. Mengubah `Double` ke `Int` (`Int(4.9)`) akan memotong angka di belakang koma menjadi `4` tanpa pembulatan.

### C. Hands-on & Mini Challenge
- **Eksperimen Playground (`Day2_DataTypes`):** Menguji larangan penjumlahan langsung antara `Int` dan `Double`, menerapkan `Double(sesiKe)` sebagai solusi, serta menggunakan pintasan **`Option (⌥) + Click`** di Xcode untuk memeriksa tipe data lewat *Quick Help*.
- **Perbaikan Mini Challenge:**
  - Menghapus tanda kutip ganda pada `"150"` dan `"true"` agar terbaca sebagai `Int` dan `Bool`, bukan `String`.
  - Mengonversi `jumlahPoin` dengan `Double(jumlahPoin)` sebelum dikalikan dengan `pengaliBonus` (`1.5`).

### D. Case Study: Kalkulator Skor & Kelulusan Ujian
- **Implementasi:** Membuat modul perhitungan nilai akhir berdasarkan bobot teori (`0.4`) dan praktik (`0.6`) dengan hasil output akurat `88.0` serta status kelulusan `Bool`.
- **Penerapan Teknis:** Menggunakan *Type Annotation* (`bobotTeori: Double`, `bobotPraktik: Double`, `statusKelulusan: Bool`) dan konversi tipe eksplisit `(Double(nilaiTeori) * bobotTeori) + (Double(nilaiPraktik) * bobotPraktik)`.

### E. Code Review & Evaluasi Day 2
1. **Mini Challenge & Case Study:** Seluruh kriteria teknis terpenuhi dan berjalan tanpa *compile-time error*.
2. **Catatan Clean Code (Meaningful Naming & Mutability):** Gunakan kata benda (*noun*) seperti `nilaiAkhir` untuk menamai variabel penyimpan hasil perhitungan (hindari kata kerja seperti `hitungNilaiAkhir` yang lebih cocok untuk nama *function*), serta gunakan `let` alih-alih `var` jika nilai tidak diubah kembali.
3. **Knowledge Assessment:** Berhasil mengidentifikasi dua lapisan perlindungan Swift saat mengeksekusi `let angka = 10` lalu `angka = 10.5`, yaitu **Immutability** (konstanta `let` tidak dapat ditimpa) dan **Type Safety** (variabel bertipe `Int` tidak dapat diisi nilai `Double`).

### F. Mastery Checklist
- [x] Memahami perbedaan fungsi `Int`, `Double`, `String`, dan `Bool`.
- [x] Berhasil menggunakan fitur `Option + Click` di Xcode untuk memeriksa tipe data.
- [x] Berhasil memperbaiki kode pada Mini Challenge.
- [x] Berhasil menyelesaikan Case Study dan menjawab pertanyaan analisis.
