//
//  CaseStudy12.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 15/12/26.
//

import Foundation

func buatSesiLogin(username: String?, password: String?, statusServerAktif: Bool) -> String {
    guard statusServerAktif else {
        return "Gagal: Server sedang dalam pemeliharaan."
    }
    
    guard let namaPengguna = username, let sandi = password else {
        return "Gagal: Username dan password wajib diisi."
    }
    
    guard !namaPengguna.isEmpty, sandi.count >= 6 else {
        return "Gagal: Format username atau panjang password tidak valid."
    }
    
    let namaLowerCase = namaPengguna.lowercased()
    
    return "Login berhasil! Selamat datang, \(namaLowerCase)."
}

print(buatSesiLogin(username: "kurnia", password: "kurnia123", statusServerAktif: false))
print(buatSesiLogin(username: nil, password: "kurnia123", statusServerAktif: true))
print(buatSesiLogin(username: "kurnia", password: "123", statusServerAktif: true))
print(buatSesiLogin(username: "Kurnia Ismi", password: "swift2026", statusServerAktif: true))
