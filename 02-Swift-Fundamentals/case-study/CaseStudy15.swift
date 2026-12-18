//
//  CaseStudy15.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 19/12/26.
//
import Foundation

struct Buku {
    let judul: String
    let penulis: String
    var stokTersedia: Int
    var bisaDipinjam: Bool {
        stokTersedia > 0
    }
    mutating func pinjamBuku() {
        guard bisaDipinjam else {
            print("Maaf, buku '\(judul)' sedang habis.")
            return
        }
        stokTersedia -= 1
        print("Berhasil meminjam '\(judul)'. Sisa stok: \(stokTersedia)")
    }
    mutating func kembalikanBuku() {
        stokTersedia += 1
        print("Terima kasih telah mengembalikan '\(judul)'. Stok kini: \(stokTersedia)")
    }
}
var user1 = Buku(judul: "Detective Conan vol.16", penulis: "Aoyama Gosho", stokTersedia: 5 )
user1.pinjamBuku()
user1.pinjamBuku()
user1.pinjamBuku()
user1.pinjamBuku()
user1.pinjamBuku()
user1.pinjamBuku()
user1.kembalikanBuku()
user1.pinjamBuku()
