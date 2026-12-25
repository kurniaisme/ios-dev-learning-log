//
//  CaseStudy19.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 25/12/26.
//
import Foundation

enum ErrorPembelianTiket: Error {
    case jumlahTidakValid
    case stokHabis(tersedia: Int)
    case saldoTidakCukup(dibutuhkan: Int)
}

func beliTiket(jumlah: Int, stokTersedia: Int, hargaPerTiket: Int, saldoUser: Int) throws -> Int {
    
    guard jumlah > 0 else {
        throw ErrorPembelianTiket.jumlahTidakValid
    }
    guard jumlah <= stokTersedia else {
        throw ErrorPembelianTiket.stokHabis(tersedia: stokTersedia)
    }
    let totalHarga = jumlah * hargaPerTiket
    guard saldoUser >= totalHarga else {
        throw ErrorPembelianTiket.saldoTidakCukup(dibutuhkan: totalHarga - saldoUser)
    }
    return saldoUser - totalHarga
}

func prosesOrder(jumlah: Int, saldo: Int) {
    do {
        let sisaSaldo = try beliTiket(
            jumlah: jumlah,
            stokTersedia: 5,
            hargaPerTiket: 250000,
            saldoUser: saldo
        )
        print("Pembelian \(jumlah) tiket berhasil! Sisa saldo Anda: Rp\(sisaSaldo)")
    } catch ErrorPembelianTiket.jumlahTidakValid {
        print("Gagal: Jumlah tiket yang dipesan harus lebih dari 0.")
    } catch ErrorPembelianTiket.stokHabis(let tersedia) {
        print("Gagal: Stok tiket tidak mencukupi. Sisa stok saat ini hanya \(tersedia) tiket.")
    } catch ErrorPembelianTiket.saldoTidakCukup(let dibutuhkan) {
        print("Gagal: Saldo Anda tidak mencukupi. Anda membutuhkan tambahan dana sebesar Rp\(dibutuhkan).")
    } catch {
        print("Terjadi kesalahan yang tidak terduga: \(error.localizedDescription)")
    }
}

prosesOrder(jumlah: 0, saldo: 600000)
prosesOrder(jumlah: 10, saldo: 1000000)
prosesOrder(jumlah: 2, saldo: 300000)
prosesOrder(jumlah: 2, saldo: 1000000)
