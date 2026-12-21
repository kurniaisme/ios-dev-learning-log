//
//  Day17_ProtocolExtensions.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 22/12/26.
//
import Foundation

// Code walktrhough

// 1. Definisi protokol (kontrak)
protocol BisaDibayar {
    var judulTransaksi: String { get }
    var nominal: Int { get }
    func cetakBukti()
}
// 2. Struct pertama mematuhi protocol
struct PesananMakanan: BisaDibayar {
    let namaRestoran: String
    let nominal: Int
    
    var judulTransaksi: String {
        "Order dar \(namaRestoran)"
    }
    
    func cetakBukti() {
        print("Struk Makanan: \(judulTransaksi) - Rp \(nominal)")
    }
}
// 3. Struct kedua mematuhi protocol yang sama
struct LanggananAplikasi: BisaDibayar {
    let judulTransaksi: String
    let nominal: Int
    
    func cetakBukti() {
        print("Invoice Langganan: \(judulTransaksi) - Rp \(nominal)")
    }
}
// 4. Fungsi Polymorphic: menerima tipe apa saja selama mematuhi 'BisaDibayar'
func selesaikanTransaksi(item: BisaDibayar) {
    print("Memproses pembayaran....")
    item.cetakBukti()
}

let kopi = PesananMakanan(namaRestoran: "Kopi Kenangan", nominal: 28000)
let icloud = LanggananAplikasi(judulTransaksi: "iCloud+ 50GB", nominal: 15000)

selesaikanTransaksi(item: kopi)
selesaikanTransaksi(item: icloud)


// Hands-on Practice
extension String {
    var tanpaSpasi: String {
        self.trimmingCharacters(in: .whitespaces)
    }
    var apakahEmailValid: Bool {
        self.contains("@") && self.contains(".")
    }
}

let inputUser1 = "  kurniais@iosdevid"
let inputUser2 = "kurniais@iosdev.id"
let emailBersih1 = inputUser1.tanpaSpasi
let emailBersih2 = inputUser2.tanpaSpasi

print("Email bersih: '\(emailBersih1)'")
print("Valid? \(emailBersih1.apakahEmailValid)")

print("Email bersih: '\(emailBersih2)'")
print("Valid? \(emailBersih2.apakahEmailValid)")
