//
//  MiniChallenge9.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 09/12/26.
//
import Foundation

// Tujuan: Membuat Set berisi nomor peserta unik
var pesertaTerdaftar: Set<Int> = [101, 102, 103, 102]
pesertaTerdaftar.insert(104)

// Tujuan: Mengakses pesan dari Tuple
let responServer = (status: 200, pesan: "Berhasil")
let (_ , pesan) = responServer
print(pesan)
