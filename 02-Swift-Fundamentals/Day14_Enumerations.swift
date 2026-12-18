//
//  Day14_Enumerations.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 18/12/26.
//
import Foundation

// nama enum menggunakan Pascal case
enum TierMember: String {
    case gold = "Gold Member"
    case silver = "Silver Member"
    case regular = "Regular Member"
}

let paketUser = TierMember.gold
print(paketUser.rawValue)

// Code Walktrough

enum MetodePayment {
    case tunai(uangDiterima: Int)
    case kartuKredit(nomorKartu: String, cicilanBulan: Int)
    case qris
}

func prosesTransaksi(totalTagihan: Int, metode: MetodePayment) {
    switch metode {
    case .tunai(let uangDiterima):
        if uangDiterima >= totalTagihan {
            let kembalian = uangDiterima - totalTagihan
            print("Bayar Tunai berhasil. Kembalian: Rp \(kembalian)")
        } else {
            print("Uang tunai kurang Rp \(totalTagihan - uangDiterima)")
        }
    case .kartuKredit(let nomorKartu, let cicilanBulan):
        let empatDigitAkhir = String(nomorKartu.suffix(4))
        print("Bayar kartu Kredit (*\(empatDigitAkhir)) dengan cicilan \(cicilanBulan)x")
    case .qris:
        print("Menampilkan kode Qris sebesar Rp \(totalTagihan)")
    }
}

prosesTransaksi(totalTagihan: 90000, metode: .tunai(uangDiterima: 100000))
prosesTransaksi(totalTagihan: 12000, metode: .kartuKredit(nomorKartu: "4111222233338899", cicilanBulan: 3))
prosesTransaksi(totalTagihan: 150000, metode: .qris)

// Hands-on Practice

enum ArahMataAngin: String {
    case utara = "N"
    case timur = "E"
    case selatan = "S"
    case barat = "W"
}

let arahTujuan = ArahMataAngin.timur
print("Kode kompas: \(arahTujuan.rawValue)")

let inputSensor = "S"
print("Input Sensor: \(inputSensor)")
if let arahTerdeteksi = ArahMataAngin(rawValue: inputSensor) {
    print("Sensor mendeteksi arah: \(arahTerdeteksi)")
} else {
    print("Kode arah tidak dikenalli")
}
