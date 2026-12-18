//
//  CaseStudy14.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 18/12/26.
//
import Foundation

enum StatusUnduhan {
    case belumMulai
    case sedangMemuat(presentase: Int)
    case berhasil(jumlahItem: Int, namaServer: String)
    case gagal(pesanEror: String)
}

func perbaruiTampilanLayar(berdasarkan status: StatusUnduhan) {
    switch status {
    case .belumMulai:
        print("Siap mengunduh data. Tekan tombol Mulai.")
    case .sedangMemuat(let presentase):
        print("Mengunduh... \(presentase)% selesai.")
    case .berhasil(let jumlahItem, let namaServer):
        print("Sukses memuat \(jumlahItem) data dari server \(namaServer).")
    case .gagal(let pesanEror):
        print("Terjadi kesalahan: \(pesanEror). Silakan coba lagi.")
    }
}

// uji fungsi
perbaruiTampilanLayar(berdasarkan: .belumMulai)
perbaruiTampilanLayar(berdasarkan: .sedangMemuat(presentase: 65))
perbaruiTampilanLayar(berdasarkan: .berhasil(jumlahItem: 24, namaServer: "Server-SG-01"))
perbaruiTampilanLayar(berdasarkan: .gagal(pesanEror: "Koneksi internet terputus"))
