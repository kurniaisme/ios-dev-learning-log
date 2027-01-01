//
//  MiniChallenge20.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 01/01/27.
//
import Foundation

struct AkunPengguna {
    let username: String
    private var kataSandi: String
    private(set) var sedangLogin: Bool = false
    
    init(username: String, kataSandi: String) {
        self.username = username
        self.kataSandi = kataSandi
    }
    mutating func login(inputSandi: String) {
        if inputSandi == kataSandi {
            sedangLogin = true
        }
    }
}

var akunSaya = AkunPengguna(username: "kurniaismi_sh", kataSandi: "kepoYaa..?")
print("Status Awal: \(akunSaya.sedangLogin)")
akunSaya.login(inputSandi: "akuGatau..")
print("Setelah sandi salah: \(akunSaya.sedangLogin)")
akunSaya.login(inputSandi: "kepoYaa..?")
print("Setelah sandi benar: \(akunSaya.sedangLogin)")
