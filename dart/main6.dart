void main() {
  print("================================");
  print("       PROGRAM FUNCTION");
  print("================================");

  tampilkanNama();
  tampilkanJurusan();

  int hasil = penjumlahan(20, 30);
  print("Hasil Penjumlahan: $hasil");

  double nilai = hitungRataRata(80, 90, 85);
  print("Nilai Rata-rata: $nilai");

  print("Predikat: ${tentukanPredikat(nilai)}");

  print("================================");
}

// Function tanpa parameter
void tampilkanNama() {
  print("Nama: Yasmin");
}

// Function tanpa nilai kembali
void tampilkanJurusan() {
  print("Jurusan: Sistem Informasi");
}

// Function dengan parameter dan return
int penjumlahan(int a, int b) {
  return a + b;
}

// Function menghitung rata-rata
double hitungRataRata(int a, int b, int c) {
  return (a + b + c) / 3;
}

// Function menentukan predikat
String tentukanPredikat(double nilai) {
  if (nilai >= 85) {
    return "A";
  } else if (nilai >= 75) {
    return "B";
  } else {
    return "C";
  }
}