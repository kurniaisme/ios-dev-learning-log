//
//  CaseStudy18.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 24/12/26.
//
import Foundation

struct ResponAPI<T> {
    let statusCode: Int
    let pesan: String
    let data: T?
    
    var apakahSukses: Bool {
        return statusCode == 200
    }
}

struct ProfilUser {
    let username: String
}
struct Produk {
    let nama: String
    let harga: Int
}

func cetakStatusRespon<T>(respon: ResponAPI<T>) {
    print("=== Status Respon API ===")
    print("Status Kode  : \(respon.statusCode)")
    print("Pesan        : \(respon.pesan)")
    print("Sukses?      : \(respon.apakahSukses)")
    
    if let isiData = respon.data {
        print("Data diterima: \(isiData)")
    } else {
        print("Tidak ada data.")
    }
    
    print("=========================")
}

let userBaru = ProfilUser(username: "kurniais_me")
let responUser = ResponAPI (
    statusCode: 200,
    pesan: "Berhasil mengambil profil user",
    data: userBaru
)
cetakStatusRespon(respon: responUser)

let responProduk = ResponAPI<Produk> (
    statusCode: 404,
    pesan: "Produk tidak ditemukan",
    data: nil
)
cetakStatusRespon(respon: responProduk)
