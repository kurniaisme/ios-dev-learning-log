//
//  CaseStudy8.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 09/12/26.
//
import Foundation

var keranjang: [String: Int] = [
    "Kopi Arabika": 2,
    "Teh Matcha": 1,
    "Susu Oat": 3
]

func tambahItem(ke keranjang: [String: Int], namaProduk: String, jumlah: Int) -> [String: Int] {
    var keranjangBaru = keranjang
    keranjangBaru[namaProduk] = (keranjangBaru[namaProduk] ?? 0) + jumlah
    return keranjangBaru
}

func hitungTotalJenisDanBarang(dari keranjang: [String: Int]) {
    var totalKuantitas = 0
    for (_, jumlah) in keranjang {
        totalKuantitas += jumlah
    }
    print("Jumlah jenis produk: \(keranjang.count)")
    print("Jumlah kuantitas produk: \(totalKuantitas)")
}
keranjang = tambahItem(ke: keranjang, namaProduk: "Kopi Arabika", jumlah: 2)
keranjang = tambahItem(ke: keranjang, namaProduk: "Roti Gandum", jumlah: 1)
print(keranjang)
hitungTotalJenisDanBarang(dari: keranjang)
