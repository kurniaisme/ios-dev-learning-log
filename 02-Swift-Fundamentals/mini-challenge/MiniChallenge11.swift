//
//  MiniChallenge11.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 14/12/26.
//
import Foundation

var nomorTeleponCadangan: String? = nil

// Bahaya: Baris ini akan membuat aplikasi crash jika dijalankan!
// let kontakDarurat = nomorTeleponCadangan!

let kontakDarurat = nomorTeleponCadangan ?? "nomor tidak valid"
print("Menghubungi: \(kontakDarurat)")

/*
 bagian e:
import Foundation

var nomorTeleponCadangan: String? = nil

// Bahaya: Baris ini akan membuat aplikasi crash jika dijalankan!
// let kontakDarurat = nomorTeleponCadangan!

let kontakDarurat = nomorTeleponCadangan ?? "nomor tidak valid"
print("Menghubungi: \(kontakDarurat)")
 */
