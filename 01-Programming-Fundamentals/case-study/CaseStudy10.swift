//
//  CaseStudy10.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 11/12/26.
//
import Foundation

var daftarMenu: [String: Int] = [
    "Espresso": 20000,
    "Latte": 28000,
    "Matcha": 30000,
    "Croissant": 25000
]
var pesananPelanggan: [String] = ["Latte", "Croissant", "Latte", "Jus Alpukat"]

func prosesPesanan(pesanan: [String], menu: [String:Int]) -> (totalBayar: Int, itemTidakTersedia: Set<String>) {
    var subTotal = 0
    var itemTidakTersedia: Set<String> = []
    for item in pesanan {
        if let harga = menu[item] {
            subTotal += harga
        } else {
            itemTidakTersedia.insert(item)
        }
    }
    var totalBayar = subTotal
    if subTotal >= 70000 {
        totalBayar -= 10000
    }
    return (totalBayar, itemTidakTersedia)
}

let kasir = prosesPesanan(pesanan: pesananPelanggan, menu: daftarMenu)
print(kasir)


// REMEDIAL

let katalogHarga: [String: Int] = [
    "Monitor": 2500000,
    "Keyboard": 450000,
    "Mouse": 250000,
    "Webcam": 600000
]
let daftarPermintaan: [String] = ["Keyboard", "Mouse", "Headset", "Keyboard", "Kursi Gaming"]

func hitungPesananGudang(permintaan: [String], katalog: [String: Int]) -> (totalHarga: Int, barangKosong: Set<String>) {
    var totalHarga = 0
    var barangKosong: Set<String> = []
    
    for barang in permintaan {
        let harga = katalog[barang] ?? 0
        
        if harga > 0 {
            totalHarga += harga
        } else {
            barangKosong.insert(barang)
        }
    }
    
    if (totalHarga > 0) && (totalHarga < 1000000) {
        totalHarga += 50000
    }
    return (totalHarga, barangKosong)
}

let payment = hitungPesananGudang(permintaan: daftarPermintaan, katalog: katalogHarga)
print(payment)
