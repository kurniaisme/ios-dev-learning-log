//
//  Day8_Dictionary.swift
//
//
//  Created by Kurnia Ismi Sholihati on 08/12/26.
//

import Foundation

// code walkthrough
var stokGudang: [String: Int] = [
    "Macbook Pro": 5,
    "Ipad Air": 12,
    "AirPods": 20
]

stokGudang["Apple Watch"] = 8
stokGudang["Macbook Pro"] = 4

let sisaMacbook = stokGudang["Macbook Pro"] ?? 0
let sisaMonitor = stokGudang["Studio Display"] ?? 0
print("Stok Macbook : \(sisaMacbook), Stok Monitor: \(sisaMonitor)")

stokGudang["AirPods"] = nil

for (namaProduk, jumlahStok) in stokGudang {
    print("- \(namaProduk): \(jumlahStok) unit")
}

// hands-on practice
var kodeNegara: [String: String] = [
    "ID": "Indonesia",
    "JP": "Jepang",
    "KR": "Korea Selatan"
]

kodeNegara["SG"] = "Singapura"

let namaNegara1 = kodeNegara["JP"] ?? "Kode tidak terdaftar"
let namaNegara2 = kodeNegara["US"] ?? "Kode tidak terdaftar"

print("JP adalah \(namaNegara1)")
print("US adalah \(namaNegara2)")
print("Total negara terdaftar: \(kodeNegara.count)")
