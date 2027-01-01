## 📅 Logbook Progress (100-Day iOS Developer Mastery)

**Environment:** macOS 27.0 • Xcode 27.2 (Xcode Playgrounds)  
**Target:** Menguasai iOS Development dari nol hingga advanced dan membangun aplikasi secara mandiri.

### Fase 1: Programming Fundamentals (Day 1 – Day 10)

| Hari | Topik Utama | Konsep & Praktik Kunci | Mini Project / Case Study | Status |
| :--- | :--- | :--- | :--- | :---: |
| **Day 1** | **Cara Kerja Program, Variables & Constants** | *Sequential execution*, manajemen memori dasar, mutabilitas (`var` vs `let`), standar `camelCase`, dan *String Interpolation* `\(...)`. | Simulasi keranjang belanja toko buku digital & perhitungan potongan voucher. | ✅ |
| **Day 2** | **Data Types, Type Safety & Inference** | Tipe dasar (`Int`, `Double`, `String`, `Bool`), *Type Inference* vs *Type Annotation*, *Type Safety*, dan konversi eksplisit `Double(...)`. | Kalkulator skor & status kelulusan ujian berbasis bobot (teori 40%, praktik 60%). | ✅ |
| **Day 3** | **Operators (Arithmetic, Comparison, Logical)** | Sisa bagi modulo (`%`), *compound assignment* (`-=`), perbandingan (`==`, `>=`), serta logika `&&`, `\|\|`, `!` dan pengelompokan `(...)`. | Sistem validasi kelayakan promo gratis ongkir & perbaikan logika *login*. | ✅ |
| **Day 4** | **Conditional Statements (`if-else` & `switch`)** | Percabangan `if`, `else if`, `else`, urutan kondisi spesifik ke umum, *exhaustive* `switch`, serta *Range Operators* (`...` dan `..<`). | Modul kalkulasi ongkos kirim berdasarkan berat paket & potongan *tier* member. | ✅ |
| **Day 5** | **Loops (`for-in`, `while`, `repeat-while`)** | Perulangan terukur `for-in`, berbasis kondisi `while` & `repeat-while`, kontrol `break` & `continue`, serta pencegahan *infinite loop*. | Simulasi perencanaan tabungan bulanan target laptop + bonus bunga kelipatan 3 bulan. | ✅ |
| **Day 6** | **Functions & Scope** | Deklarasi `func`, *Parameters*, *Argument Labels*, *Default Values*, *Return Values* (`->`), prinsip *DRY*, serta *Local* vs *Global Scope*. | Kalkulator Indeks Massa Tubuh (BMI) & penentuan kategori kesehatan dalam dua fungsi terpisah. | ✅ |
| **Day 7** | **Arrays (Koleksi Data Berurutan)** | *Zero-based indexing*, operasi mutasi (`.append()`, `.insert()`, `.remove(at:)`), `.count`, `.isEmpty`, dan pencegahan crash *Index out of range*. | Pelacak riwayat pengeluaran harian (menghitung total & menyaring pengeluaran besar). | ✅ |
| **Day 8** | **Dictionaries (Koleksi Key-Value)** | Struktur `[Key: Value]`, keunikan *Key*, sifat *unordered*, menghapus entri dengan `nil`, dan nilai cadangan aman `??`. | Manajemen keranjang belanja berbasis SKU (akumulasi kuantitas & total jenis barang). | ✅ |
| **Day 9** | **Sets & Tuples** | Koleksi unik `Set<T>` tanpa duplikat, operasi himpunan (`.intersection()`, `.union()`, `.subtracting()`), serta pengelompokan & *destructuring* `Tuple`. | Sistem validasi mata kuliah prasyarat mahasiswa dengan pengembalian *Named Tuple*. | ✅ |
| **Day 10** | **Problem Solving, Debugging & Capstone Fase 1** | Klasifikasi *Compile-Time*, *Runtime*, & *Logic Error*, *4-step problem solving*, pelacakan `.enumerated()`, dan integrasi seluruh struktur dasar. | *Mini Challenge* kelayakan promo kategori & *Capstone* sistem cek stok gudang dan validasi pesanan kafe. | ✅ |

---

### Fase 2: Swift Fundamentals (Day 11 – Day 25)

| Hari | Topik Utama | Konsep & Praktik Kunci | Mini Project / Case Study | Status |
| :--- | :--- | :--- | :--- | :---: |
| **Day 11** | **Optionals (`nil`, `if let`, dan `??`)** | Tipe Optional (`String?`, `Int?`), makna `nil`, *safe unwrapping* dengan *Optional Binding* (`if let` & *shorthand syntax*), *Nil-Coalescing* (`??`), dan menghindari *force unwrap* (`!`). | *Hands-on* perhitungan diskon voucher Optional & sistem pelacakan status nomor resi paket. | ✅ |
| **Day 12** | **Guard Statements & Optional Chaining (`guard let`, `?.`)** | Pola *early exit* dengan `guard` & `guard let`, perbedaan cakupan variabel `guard let` vs `if let`, serta *Optional Chaining* (`?.`). | *Mini Challenge* pengiriman pesan aman & *Case Study* validasi sesi *login* bertingkat. | ✅ |
| **Day 13** | **Closures & Higher-Order Functions (`.filter`, `.map`, `.sorted`)** | Sintaks *closure*, *shorthand argument names* (`$0`, `$1`), *trailing closure* sebagai *completion handler*, serta transformasi & penyaringan koleksi. | *Mini Challenge* perhitungan diskon `.map` & *Case Study* laporan keuangan bulanan dengan `.filter`, `.map`, dan *trailing closure*. | ✅ |
| **Day 14** | **Enumerations (`rawValue`, Associated Values & Pattern Matching)** | Tipe aman `enum` (*PascalCase*), *raw values* (`String`), *associated values*, *failable initializer* `init?(rawValue:)`, dan *exhaustive* `switch`. | *Mini Challenge* refaktor prioritas tugas ke `enum` & *Case Study* *state machine* status unduhan. | ✅ |
| **Day 15** | **Structures (`struct`, Computed Properties & `mutating`)** | *Value type* `struct` (*PascalCase*), *stored* vs *computed properties*, *instance method*, dan aturan `mutating func` dengan deklarasi instance `var`. | *Mini Challenge* perbaikan `DompetDigital` & *Case Study* sistem peminjaman dan pengembalian buku. | ✅ |
| **Day 16** | **Classes, Initializers (`init`) & Value vs Reference Types** | *Reference type* `class` vs *value type* `struct`, aturan wajib `init` dengan `self`, method tanpa `mutating`, dan operator identitas memori `===`. | *Mini Challenge* perbaikan `PemutarMusik` & *Case Study* `KeranjangBelanja` yang berbagi *state* antar layar. | ✅ |
| **Day 17** | **Protocols & Extensions** | Kontrak *protocol*, *conformance* pada `struct`, fungsi *polymorphic* dengan tipe *protocol*, dan penambahan properti/fungsi bantu via `extension`. | *Mini Challenge* `BisaBerbunyi` & *Case Study* sistem pengiriman notifikasi (`Email` & `Push`). | ✅ |
| **Day 18** | **Generics & Type Constraints** | Fungsi & `struct` generik (`<T>`), *type constraints* (`Equatable`, `Comparable`), serta *reusable generic wrapper* dengan data *optional*. | *Mini Challenge* `cekKeberadaan<T: Equatable>` & *Case Study* wrapper `ResponAPI<T>` (`ProfilUser` & `Produk`). | ✅ |
| **Day 19** | **Error Handling (`Error`, `throws`, `do-try-catch` & `try?`)** | Pendefinisian custom `enum: Error` dengan *associated values*, fungsi `throws` dengan `guard ... throw`, penanganan spesifik `do-try-catch`, dan konversi optional `try?`. | *Mini Challenge* `bacaFile` (`FileError`) & *Case Study* sistem pembelian tiket dengan validasi jumlah, stok, dan saldo. | ✅ |
| **Day 20** | **Access Control (`private` & `private(set)`)** | Enkapsulasi data dan fungsi internal dengan `private`, serta properti *read-only* dari luar menggunakan `private(set)`. | *Mini Challenge* `AkunPengguna` & *Case Study* `KunciPintuPintar` dengan proteksi PIN dan batas percobaan gagal. | ✅ |
