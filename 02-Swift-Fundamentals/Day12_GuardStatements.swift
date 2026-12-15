//
//  Day12_GuardStatements.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 15/12/26.
//
import Foundation

func prosesPembayaran(nominal: Int?, kodePromo: String?, saldoUser: Int) -> String {
    guard let tagihan = nominal else {
        return "Eror: Nominal tagihan tidak valid."
    }
    
    guard tagihan > 0 && saldoUser >= tagihan else {
        return "Error: Saldo tidak mencukupi atau tagihan nol."
    }
    
    let promoRapi = kodePromo?.uppercased() ?? "TANPA PROMO"
    let sisaSaldo = saldoUser - tagihan
    
    return "Sukses bayar Rp \(tagihan) (Promo: \(promoRapi). Sisa saldo: Rp \(sisaSaldo)"
}

print(prosesPembayaran(nominal: 50000, kodePromo: "hemat1212", saldoUser: 100000))
print(prosesPembayaran(nominal: nil, kodePromo: nil, saldoUser: 100000))


// Hands-on Practice

func cetakPanjangNama(namaLengkap: String?) {
    guard let nama = namaLengkap else {
        print("Nama Kosong")
        return
    }
    let namaKapital = nama.uppercased()
    print("Halo \(namaKapital), panjang namamu \(nama.count) karakter.")
}

cetakPanjangNama(namaLengkap: "Kurnia Ismi Sholihati")
cetakPanjangNama(namaLengkap: nil)

var catatan: String? = "belajar swift hari ke-12"
print(catatan?.count ?? 0)
catatan = nil
print(catatan?.count ?? 0)
