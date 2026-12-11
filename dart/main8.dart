class Mahasiswa {
  // Atribut
  String nama;
  String nim;
  String jurusan;
  double nilai;

  // Constructor
  Mahasiswa(this.nama, this.nim, this.jurusan, this.nilai);

  // Method menampilkan data
  void tampilkanData() {
    print("Nama    : $nama");
    print("NIM     : $nim");
    print("Jurusan : $jurusan");
    print("Nilai   : $nilai");
  }

  // Method menentukan kelulusan
  String cekKelulusan() {
    if (nilai >= 65) {
      return "LULUS";
    } else {
      return "TIDAK LULUS";
    }
  }
}

void main() {
  print("================================");
  print("       PROGRAM OOP DART");
  print("================================");

  // Membuat object pertama
  Mahasiswa mahasiswa1 = Mahasiswa(
    "Yasmin",
    "D0426509",
    "Informatika",
    90
  );

  // Membuat object kedua
  Mahasiswa mahasiswa2 = Mahasiswa(
    "Andi",
    "D0426510",
    "Sistem Informasi",
    75
  );

  print("\n=== MAHASISWA PERTAMA ===");
  mahasiswa1.tampilkanData();
  print("Status: ${mahasiswa1.cekKelulusan()}");

  print("\n=== MAHASISWA KEDUA ===");
  mahasiswa2.tampilkanData();
  print("Status: ${mahasiswa2.cekKelulusan()}");

  print("================================");
}



