# Program Kartu Hasil Studi (KHS)

Program console berbasis Dart untuk menghitung Indeks Prestasi (IP) mahasiswa dalam satu semester dan menampilkan Kartu Hasil Studi (KHS).

## 1. Identitas

- **Nama:** M. Zikry Sahendra Chan
- **NIM:** 4242550004
- **Kelas:** PSIK - 24C
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 3

## 2. Fitur Program

- Input data mata kuliah secara berulang.
- Validasi jumlah SKS dan nilai huruf.
- Konversi nilai huruf menjadi bobot angka.
- Perhitungan Indeks Prestasi menggunakan SKS dan bobot nilai.
- Penentuan predikat IP.
- Pengurutan mata kuliah berdasarkan nilai tertinggi.
- Menampilkan mata kuliah yang perlu diperbaiki.
- Menangani kesalahan input menggunakan exception handling.

## 3. Cara Menjalankan Program

Pastikan Dart SDK telah terpasang, kemudian jalankan perintah:

```bash
dart run bin/khs.dart
```

Untuk memeriksa kode menggunakan Dart Analyzer:

```bash
dart analyze
```

Hasil pemeriksaan:

```text
No issues found!
```

## 4. Screenshot Pengujian

Pengujian dilakukan dalam satu sesi dengan memasukkan data mata kuliah yang valid dan tidak valid. Salah satu pengujian menggunakan input SKS berupa teks `tiga` untuk memastikan program dapat menolak data yang tidak sesuai tanpa menghentikan proses.

![Screenshot Pengujian Program KHS](screenshots/pengujian-khs.png)

## 5. Penjelasan Higher-Order Function dan Error Handling

Pada program ini, higher-order function digunakan untuk mengolah data mata kuliah secara lebih terstruktur. Fungsi `hitungIp()` menggunakan `fold()` untuk menghitung total mutu, yaitu hasil perkalian SKS dengan bobot nilai, serta total SKS. Fungsi `cetakKhs()` juga menggunakan `fold()` untuk memperoleh jumlah SKS, `where()` untuk mencari mata kuliah dengan bobot kurang dari 2, dan `sort()` untuk mengurutkan mata kuliah berdasarkan bobot tertinggi. Sementara itu, error handling diterapkan melalui fungsi `validasiMataKuliah()`. Fungsi tersebut memeriksa apakah input SKS dan nilai huruf sesuai ketentuan. Jika data tidak valid, program melempar `FormatException`. Pada fungsi `main()`, exception tersebut ditangkap menggunakan `try-catch` sehingga data yang salah dapat diabaikan dan program tetap berjalan. Dengan demikian, proses pengolahan data dan penanganan kesalahan dapat dilakukan tanpa menghentikan program.

## 6. Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu dalam memahami konsep pemrograman Dart, menyusun struktur program, dan membantu proses pemeriksaan kode. Implementasi program, pengujian, serta verifikasi hasil dilakukan secara langsung oleh mahasiswa.