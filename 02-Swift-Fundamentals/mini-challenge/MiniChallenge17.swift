//
//  MiniChallenge17.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 22/12/26.
//
import Foundation
/*
Soal: Perbaiki kode di bawah ini yang melanggar kontrak protocol:

protocol BisaBerbunyi {
    var namaAlat: String { get }
    func bunyikan()
}

struct AlarmPagi: BisaBerbunyi {
    let namaAlat: String
    // Ada yang kurang di sini agar mematuhi protocol BisaBerbunyi!
}

let alarmKu = AlarmPagi(namaAlat: "Jam Weker")
alarmKu.bunyikan()
*/

protocol BisaBerbunyi {
    var namaAlat: String { get }
    func bunyikan()
}

struct AlarmPagi: BisaBerbunyi {
    let namaAlat: String
    func bunyikan() {
        print("Kriing... kriing ... kriing")
    }
}

let alarmKu = AlarmPagi(namaAlat: "Jam Weker")
alarmKu.bunyikan()
