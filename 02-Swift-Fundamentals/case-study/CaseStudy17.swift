//
//  CaseStudy17.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 22/12/26.
//
extension String {
    var formatJudul: String {
        return "[\(self.uppercased())]"
    }
}

protocol PengirimanNotifikasi {
    var tujuan: String { get }
    func kirim(pesan: String)
}

struct NotifikasiEmail: PengirimanNotifikasi {
    var tujuan: String
    
    func kirim(pesan: String) {
        print("Mengirim Email ke \(tujuan): \(pesan)")
    }
}

struct NotifikasiPush: PengirimanNotifikasi {
    var tujuan: String
    
    func kirim(pesan: String) {
        print("Mengirim Push ke perangkat \(tujuan): \(pesan)")
    }
}

func kirimSiaran(pengirim: PengirimanNotifikasi, judul: String, isi: String) {
    pengirim.kirim(pesan: "\(judul.formatJudul) \(isi)")
}

let emailUser = NotifikasiEmail(tujuan: "kurniais@iosdev.com")
let deviceUser = NotifikasiPush(tujuan: "Macbook Pro M4")


kirimSiaran(pengirim: emailUser, judul: "promo", isi: "Diskon 50% khusus hari ini!")
kirimSiaran(pengirim: deviceUser, judul: "info akun", isi: "Login baru terdeteksi")
