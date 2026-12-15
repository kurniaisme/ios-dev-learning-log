//
//  MiniChallenge12.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 15/12/26.
//

import Foundation

func kirimPesan(penerima: String?, isiPesan: String?) {
    guard let target = penerima, let teks = isiPesan else {
        print("Penerima atau isi pesan tidak boleh kosong!")
        return
    }
    print("Mengirim '\(teks)' ke \(target)")
}

kirimPesan(penerima: "Kurnia I", isiPesan: "Semangat ya belajarnya, kamu pasti bisa")
