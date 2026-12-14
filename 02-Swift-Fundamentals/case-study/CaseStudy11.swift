//
//  CaseStudy11.swift
//
//
//  Created by Kurnia Ismi Sholihati on 14/12/26.
//
import Foundation

let dataResi: [String: String] = [
    "JNE001": "Paket sedang dalam perjalanan ke Jakarta",
    "JNE002": "Paket telah diterima oleh penerima",
    "JNE003": "Kurir sedang menuju alamat tujuan"
]

func lacakPaket(nomorResi: String, database: [String: String]) {
    // cara mengambil isi (Value) dari sebuah Dictionary adalah dengan menulis namaDictionary[kunci].
    if let status = database[nomorResi] {
        print("Resi [\(nomorResi)]: \(status)")
    } else {
        print("Resi [\(nomorResi)] tidak ditemukan, periksa kembali nomor resi Anda.")
    }
}

func ambilStatusSingkat(nomorResi: String, database: [String: String]) -> String {
    let statusResi = database[nomorResi] ?? "Status tidak tersedia"
    return statusResi
}

lacakPaket(nomorResi: "JNE002", database: dataResi)
let hasilPencarian2 = ambilStatusSingkat(nomorResi: "JNE999", database: dataResi)
print(hasilPencarian2)
