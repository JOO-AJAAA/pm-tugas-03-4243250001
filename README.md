# Kalkulator IP semester

Program untuk menghitung Indeks Prestasi Semester (IPS) berdasarkan input mata kuliah, SKS, dan nilai huruf.

---

## a. Identitas Mahasiswa
* **Nama**          : Yohanes Gerardus Haga Zai
* **NIM**           : 4243250001
* **Kelas**         : PSIK 24C
* **Mata Kuliah**   : Pemrograman Mobile

---

## 2. Tangkapan Layar (Screenshot) Sesi Eksekusi
Berikut adalah dokumentasi jalannya program yang menunjukkan penanganan ketika terjadi kesalahan input:

![Sesi Eksekusi Program](image.png)

---

## 3. Penjelasan Higher-Order Function & Error Handling

Program ini menerapkan *Higher-Order Functions* (HOF) pada manipulasi koleksi di dalam fungsi `hitungIp()` dan `cetakKhs()`. Fungsi **`hitungIp()`** menggunakan metode `.fold()` untuk mengakumulasikan total SKS dan total bobot nilai secara ringkas. Sementara itu, fungsi **`cetakKhs()`** memanfaatkan metode `.where()` yang menerima fungsi anonim (*lambda*) untuk menyaring mata kuliah berbobot di bawah `2.0`. Hasil penyaringan tersebut dipetakan dengan `.map()` untuk mengambil nama mata kuliah yang perlu diperbaiki, serta menggunakan metode `.sort()` untuk mengurutkan data berdasarkan nilai tertinggi.

Strategi *error handling* diterapkan untuk mengamankan program dari data tidak valid menggunakan **`FormatException`** dan blok **`try-catch`**. Fungsi **`validasiSks()`** mendeteksi format angka SKS (rentang 1–6), sedangkan fungsi **`bobot()`** memvalidasi kesesuaian nilai huruf (A–E). Jika input menyimpang, kedua fungsi tersebut melempar `FormatException`. Di dalam fungsi **`main()`**, proses pembacaan input dibungkus dengan `try-catch` sehingga saat pengecualian ditangkap, program tidak *crash*, melainkan menampilkan pesan kegagalan lalu melanjutkan perulangan.

---