import 'dart:io';

// 1. Fungsi konversi nilai huruf ke bobot menggunakan Map/switch
double bobot(String huruf) {
  const Map<String, double> skalaNilai = {
    'A': 4.0,
    'B': 3.0,
    'C': 2.0,
    'D': 1.0,
    'E': 0.0,
  };

  final nilaiKapital = huruf.toUpperCase().trim();
  if (!skalaNilai.containsKey(nilaiKapital)) {
    throw FormatException('Nilai huruf harus A, B, C, D, atau E, bukan "$huruf".');
  }
  return skalaNilai[nilaiKapital]!;
}

// Fungsi validasi input SKS (melempar exception jika tidak valid)
int validasiSks(String inputSks) {
  final sks = int.tryParse(inputSks.trim());
  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$inputSks".');
  }
  return sks;
}

// 2. Fungsi menghitung IP menggunakan fold
double hitungIp(List<Map<String, dynamic>> data) {
  if (data.isEmpty) return 0.0;

  final totalSks = data.fold<int>(0, (sum, mk) => sum + (mk['sks'] as int));
  final totalMutu = data.fold<double>(
    0.0,
    (sum, mk) => sum + ((mk['sks'] as int) * (mk['bobot'] as double)),
  );

  return totalMutu / totalSks;
}

// 3. Fungsi menentukan predikat berdasarkan IP
String predikat(double ip) {
  if (ip >= 3.51) return 'Dengan Pujian';
  if (ip >= 3.01) return 'Sangat Memuaskan';
  if (ip >= 2.76) return 'Memuaskan';
  if (ip >= 2.00) return 'Cukup';
  return 'Kurang';
}

// 4. Fungsi mencetak KHS dengan parameter bernama {bool urutkan}
void cetakKhs(List<Map<String, dynamic>> data, {bool urutkan = false}) {
  if (data.isEmpty) {
    print('\nTidak ada data mata kuliah yang dimasukkan.');
    return;
  }

  final daftarTampil = List<Map<String, dynamic>>.from(data);

  if (urutkan) {
    daftarTampil.sort((a, b) => (b['bobot'] as double).compareTo(a['bobot'] as double));
  }

  print('\nMata Kuliah                SKS  Nilai');
  print('-------------------------------------');
  for (var mk in daftarTampil) {
    final nama = (mk['nama'] as String).padRight(26);
    final sks = mk['sks'].toString().padRight(4);
    final nilai = mk['nilai'];
    print('$nama $sks $nilai');
  }
  print('-------------------------------------');

  final totalSks = daftarTampil.fold<int>(0, (sum, mk) => sum + (mk['sks'] as int));
  final ip = hitungIp(daftarTampil);

  print('Total SKS : $totalSks');
  print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');

  final perluPerbaikan = daftarTampil
      .where((mk) => (mk['bobot'] as double) < 2.0)
      .map((mk) => mk['nama'])
      .toList();

  if (perluPerbaikan.isNotEmpty) {
    print('Perlu diperbaiki: ${perluPerbaikan.join(', ')}');
  }
}

void main() {
  final List<Map<String, dynamic>> daftarMk = [];

  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.\n');

  while (true) {
    stdout.write('Nama MK : ');
    final nama = stdin.readLineSync()?.trim() ?? '';

    if (nama.isEmpty) {
      break;
    }

    stdout.write('SKS     : ');
    final inputSks = stdin.readLineSync() ?? '';

    stdout.write('Nilai   : ');
    final inputNilai = stdin.readLineSync() ?? '';

    try {
      final sks = validasiSks(inputSks);
      final nilaiBobot = bobot(inputNilai);

      daftarMk.add({
        'nama': nama,
        'sks': sks,
        'nilai': inputNilai.toUpperCase().trim(),
        'bobot': nilaiBobot,
      });
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}\n');
    }
  }

  cetakKhs(daftarMk, urutkan: false);
}
