//
//  Day6_FunctionScope.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 07/12/26.
//

import Foundation

func hitungDiskon(dariHarga hargaAwal: Double, persenDiskon: Double) -> Double {
    let potongan = hargaAwal * (persenDiskon / 100)
    return hargaAwal - potongan
}

let hargaAkhir = hitungDiskon(dariHarga: 150000, persenDiskon: 20)
print("Harga setelah diskon: Rp \(hargaAkhir)")

// code walkthrough
func hitungPajak(subTotal: Double, tarifPersen: Double = 11.0) -> Double {
    let nilaiPajak = subTotal * (tarifPersen / 100.0)
    return nilaiPajak
}

func cetakStruk(namaPelanggan: String, totalBelanja: Double) {
    let pajak = hitungPajak(subTotal: totalBelanja)
    let totalAkhir = totalBelanja + pajak
    
    print("=== STRUK PEMBAYARAN ===")
    print("Pelanggan : \(namaPelanggan)")
    print("Subtotal  : Rp \(totalBelanja)")
    print("Pajak 11% : Rp \(pajak)")
    print("Total     : Rp \(totalAkhir)")
    
}

cetakStruk(namaPelanggan: "Kurnia", totalBelanja: 100000)

// hands-on practice
func konversiSuhuKeFarenheit(celcius: Double) -> Double {
    return (celcius * 1.8) + 32
}
let suhuPagi = konversiSuhuKeFarenheit(celcius: 24.0)
let suhuSiang = konversiSuhuKeFarenheit(celcius: 34)

print("Suhu Pagi : \(suhuPagi)°F")
print("Suhu Siang: \(suhuSiang)°F")
