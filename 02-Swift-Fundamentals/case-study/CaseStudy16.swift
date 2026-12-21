//
//  CaseStudy16.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 21/12/26.
//
import Foundation

class KeranjangBelanja {
    let idKeranjang: String
    var daftarBarang: [String]
    // menambahkan nilai default untuk daftar barang
    init(idKeranjang: String, daftarBarang: [String] = []) {
        self.idKeranjang = idKeranjang
        self.daftarBarang = daftarBarang
    }
    
    func tambahBarang(nama: String) {
        daftarBarang.append(nama)
    }
    
    var jumlahItem: Int {
        return daftarBarang.count
    }
}

let layarKatalog = KeranjangBelanja(idKeranjang: "CART-01")
let layarCheckout = layarKatalog
layarKatalog.tambahBarang(nama: "Macbook Pro M5")
layarCheckout.tambahBarang(nama: "Mouse Wireless")
print(layarKatalog.daftarBarang)
print(layarCheckout.jumlahItem)
