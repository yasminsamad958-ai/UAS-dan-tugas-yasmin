import 'dart:async';

// FUNCTION FUTURE
Future<String> ambilDataMahasiswa() async {
  print("Sedang mengambil data mahasiswa...");

  await Future.delayed(Duration(seconds: 2));

  return "Data mahasiswa berhasil diambil!";
}

// FUNCTION STREAM
Stream<int> hitungData() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

Future<void> main() async {
  print("================================");
  print("     ASYNC PROGRAMMING DART");
  print("================================");

  // Menggunakan Future
  print("\n=== CONTOH FUTURE ===");

  String hasil = await ambilDataMahasiswa();

  print(hasil);

  // Menggunakan Stream
  print("\n=== CONTOH STREAM ===");

  print("Memulai proses penghitungan:");

  await for (int angka in hitungData()) {
    print("Data ke-$angka berhasil diproses");
  }

  print("\nSemua data telah selesai diproses.");

  print("================================");
}


