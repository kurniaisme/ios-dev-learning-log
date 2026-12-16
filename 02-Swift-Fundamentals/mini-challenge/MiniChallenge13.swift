//
//  MiniChallenge13.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 16/12/26.
//
import Foundation

let daftarHarga = [12000, 45000, 8000, 30000]

// Ubah bagian di bawah ini menjadi 1 baris ringkas menggunakan { $0 ... }:
let diskonHarga = daftarHarga.map { $0 / 2 }

print(diskonHarga)
