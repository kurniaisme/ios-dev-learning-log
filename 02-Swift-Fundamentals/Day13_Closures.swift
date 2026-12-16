//
//  Day13_Closures.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 16/12/26.
//
import Foundation

func sapaPengguna(nama: String) -> String {
    return "Halo, \(nama)"
}

let sapaClosure = { (nama: String) -> String in
    return "Halo, \(nama)"
}
print(sapaPengguna(nama: "kurnia"))
print(sapaClosure("Ismi"))

let angka = [10, 25, 30, 45, 50]

let besar1 = angka.filter({ (nilai: Int) -> Bool in
    return nilai > 25
})
let besar2 = angka.filter({ nilai in nilai > 25 })
let besar3 = angka.filter { $0 > 25 }

print(besar1)
print(besar2)
print(besar3)

// code walktrough

func unduhData(namaFile: String, onSelesai: (String) -> Void){
    print("Sedang mengunduh \(namaFile)")
    let hasilStatus = "\(namaFile) siap digunakan"
    onSelesai(hasilStatus)
}

unduhData(namaFile: "Modul_Swift.pdf") { pesan in
    print("Notifikasi UI: \(pesan)")
}

let hargaBarang = [15000, 50000, 80000, 20000]
let barangMahal = hargaBarang.filter { $0 >= 30000}
let hargaSetelahPajak = barangMahal.map { Double($0) * 1.1 }

print("Harga final barang premium: \(hargaSetelahPajak)")

// hands-on practice

let daftarSkor = [65, 80, 95, 70, 88, 55]
let urutTertinggi = daftarSkor.sorted { $0 > $1 }
print("Urutan skor tertinggi: \(urutTertinggi)")

let laporanLulus = daftarSkor
    .filter { $0 >= 75 }
    .map {"Lulus dengan nilai \($0)"}
    
for teks in laporanLulus {
    print(teks)
}
