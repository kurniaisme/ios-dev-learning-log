//
//  Day15_Structures.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 19/12/26.
//
import Foundation
// nama struct selalu pascal case
struct Buku {
    // stored properties
    let judul: String
    let harga: Int
    let stok: Int
    // method (fungsi dalam struct)
    func tampilkanInfo() {
        print("\(judul) - Rp \(harga) (Stok \(stok))")
    }
}

var buku1 = Buku(judul: "Atomic Habits", harga: 400000, stok: 10)
print(buku1)


// Code Walkthrough
struct ItemKeranjang {
    let namaProduk: String
    let hargaSatuan: Int
    var jumlah: Int
    
    var subtotal: Int {
        hargaSatuan * jumlah
    }
    
    func cetakRincian() {
        print("\(namaProduk) x \(jumlah) = Rp \(subtotal)")
    }
    
    mutating func tambahKuantitas(sebanyak tambahan: Int) {
        guard tambahan > 0 else { return }
        jumlah += tambahan
    }
}

var item1 = ItemKeranjang(namaProduk: "Kopi Arabika", hargaSatuan: 25000, jumlah: 2)
item1.cetakRincian()
item1.tambahKuantitas(sebanyak: 3)
item1.cetakRincian()

// Hands-on Practice

struct Mahasiswa {
    let nama: String
    let ipk: Double
    var predikat: String {
        ipk >= 3.5 ? "Cumlaude" : "Memuaskan"
    }
}

let daftarMahasiswa: [Mahasiswa] = [
    Mahasiswa(nama: "Kurnia", ipk: 3.85),
    Mahasiswa(nama: "Andi", ipk: 3.20),
    Mahasiswa(nama: "Siti", ipk: 3.65),
]

for mahasiswa in daftarMahasiswa {
    print("\(mahasiswa.nama) - IPK: \(mahasiswa.ipk) (\(mahasiswa.predikat))")
}
