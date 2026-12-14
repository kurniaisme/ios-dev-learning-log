//
//  MiniChallenge10.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 11/12/26.
//
import Foundation

let kategoriPromo: Set<String> = ["Elektronik", "Buku", "Alat Tulis"]
let keranjangUser = ["Makanan", "Buku", "Pakaian", "Buku"]

func cekKelayakanPromo(keranjang: [String], promo: Set<String>) -> Bool {
    let setKeranjang = Set(keranjang) // Mengubah Array menjadi Set
    // let irisan = setKeranjang.union(promo) -> Bug 1 : Menggunakan .union() untuk mencari irisan
    let irisan = setKeranjang.intersection(promo)
    
    if irisan.count > 0 {
        // return "Berhak Promo" -> Bug 2 : Tidak sesuai dengan tipe data Bool
        return true
    }
    return false
}

// Bug 3 : Tidak ada pemanggilan fungsi pada kode sebelumnya
let promoBarang = cekKelayakanPromo(keranjang: keranjangUser, promo: kategoriPromo)
print(promoBarang)
