import 'dart:io';

// Struktur data mata kuliah menggunakan Record.
typedef MataKuliah = ({String nama, int sks, String nilai, int bobot});

// Mengubah nilai huruf menjadi bobot angka.
int bobot(String huruf) {
  switch (huruf.toUpperCase()) {
    case 'A':
      return 4;
    case 'B':
      return 3;
    case 'C':
      return 2;
    case 'D':
      return 1;
    case 'E':
      return 0;
    default:
      throw FormatException('Nilai harus berupa huruf A, B, C, D, atau E.');
  }
}

// Memvalidasi data mata kuliah.
MataKuliah validasiMataKuliah({
  required String nama,
  required String inputSks,
  required String inputNilai,
}) {
  final int? sks = int.tryParse(inputSks.trim());

  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$inputSks".');
  }

  final String nilai = inputNilai.trim().toUpperCase();
  final int nilaiBobot = bobot(nilai);

  return (nama: nama.trim(), sks: sks, nilai: nilai, bobot: nilaiBobot);
}

// Menghitung Indeks Prestasi menggunakan fold.
double hitungIp(List<MataKuliah> data) {
  final int totalMutu = data.fold<int>(
    0,
    (total, mk) => total + (mk.sks * mk.bobot),
  );

  final int totalSks = data.fold<int>(0, (total, mk) => total + mk.sks);

  if (totalSks == 0) {
    return 0.0;
  }

  return totalMutu / totalSks;
}

// Menentukan predikat berdasarkan nilai IP.
String predikat(double ip) {
  if (ip >= 3.50) {
    return 'Sangat Memuaskan';
  } else if (ip >= 3.00) {
    return 'Memuaskan';
  } else if (ip >= 2.00) {
    return 'Cukup';
  } else {
    return 'Kurang';
  }
}

// Menampilkan Kartu Hasil Studi.
void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final List<MataKuliah> daftar = List.of(data);

  // Mengurutkan mata kuliah berdasarkan bobot tertinggi.
  if (urutkan) {
    daftar.sort((a, b) {
      final int hasilPerbandingan = b.bobot.compareTo(a.bobot);

      if (hasilPerbandingan != 0) {
        return hasilPerbandingan;
      }

      return a.nama.compareTo(b.nama);
    });
  }

  print('\n================ KARTU HASIL STUDI ================');
  print('Mata Kuliah'.padRight(30) + 'SKS'.padLeft(5) + 'Nilai'.padLeft(8));
  print('---------------------------------------------------');

  for (final mk in daftar) {
    print(
      mk.nama.padRight(30) + mk.sks.toString().padLeft(5) + mk.nilai.padLeft(8),
    );
  }

  print('---------------------------------------------------');

  // Menghitung total SKS menggunakan fold.
  final int totalSks = data.fold<int>(0, (total, mk) => total + mk.sks);

  final double ip = hitungIp(data);

  print('Total SKS : $totalSks');

  if (data.isEmpty) {
    print('IP        : 0.00 (Belum ada data)');
  } else {
    print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');
  }

  // Mencari mata kuliah dengan bobot kurang dari 2.
  final List<MataKuliah> perluDiperbaiki = data
      .where((mk) => mk.bobot < 2)
      .toList();

  print('\nPerlu diperbaiki:');

  if (perluDiperbaiki.isEmpty) {
    print('Tidak ada');
  } else {
    for (final mk in perluDiperbaiki) {
      print('- ${mk.nama}');
    }
  }

  print('===================================================');
}

// Program utama.
void main() {
  final List<MataKuliah> data = [];

  print('==============================================');
  print('       PROGRAM KARTU HASIL STUDI (KHS)       ');
  print('==============================================');
  print('Masukkan data mata kuliah.');
  print('Kosongkan nama untuk selesai.\n');

  // Input berulang sampai nama mata kuliah dikosongkan.
  while (true) {
    stdout.write('Nama MK : ');
    final String nama = stdin.readLineSync() ?? '';

    if (nama.trim().isEmpty) {
      break;
    }

    stdout.write('SKS     : ');
    final String inputSks = stdin.readLineSync() ?? '';

    stdout.write('Nilai   : ');
    final String inputNilai = stdin.readLineSync() ?? '';

    try {
      final MataKuliah mk = validasiMataKuliah(
        nama: nama,
        inputSks: inputSks,
        inputNilai: inputNilai,
      );

      data.add(mk);
      print('Data berhasil ditambahkan.\n');
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}\n');
    }
  }

  // Menampilkan KHS dengan urutan nilai tertinggi.
  cetakKhs(data, urutkan: true);
}
