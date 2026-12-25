//
//  MiniChallenge19.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 25/12/26.
//
import Foundation

/*
 Soal:
 
 Perbaiki kode di bawah ini yang memiliki 2 kesalahan terkait penulisan fungsi throws dan cara memanggilnya:
 
 enum FileError: Error {
     case tidakDitemukan
 }

 // Perbaiki deklarasi fungsi dan cara pemanggilannya!
 func bacaFile(nama: String) -> String {
     guard nama == "data.json" else {
         throw FileError.tidakDitemukan
     }
     return "Isi file berhasil dibaca."
 }

 let isi = bacaFile(nama: "rahasia.txt")
 print(isi)
 
 */

enum FileError: Error {
    case tidakDitemukan
}

// Perbaiki deklarasi fungsi dan cara pemanggilannya!
func bacaFile(nama: String) throws -> String {
    guard nama == "data.json" else {
        throw FileError.tidakDitemukan
    }
    return "Isi file berhasil dibaca."
}

let isi = "rahasia.txt"

do {
    let status = try bacaFile(nama: isi)
    print(status)
} catch FileError.tidakDitemukan {
    print("Eror: File \(isi) tidak ditemukan")
} catch {
    print("Eror lain: \(error)")
}
