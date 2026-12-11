void main() {
  print("================================");
  print("       COLLECTION DATA");
  print("================================");

  // COLLECTION LIST
  List<String> namaMahasiswa = [
    "Yasmin",
    "Andi",
    "Siti",
    "Budi"
  ];

  print("\n=== DATA LIST ===");

  for (int i = 0; i < namaMahasiswa.length; i++) {
    print("${i + 1}. ${namaMahasiswa[i]}");
  }

  // Menambahkan data
  namaMahasiswa.add("Rina");

  print("\nSetelah menambahkan data:");
  print(namaMahasiswa);

  // COLLECTION SET
  Set<String> jurusan = {
    "Informatika",
    "Sistem Informasi",
    "Manajemen Informatika",
    "Informatika"
  };

  print("\n=== DATA SET ===");
  print(jurusan);

  // COLLECTION MAP
  Map<String, dynamic> mahasiswa = {
    "Nama": "Yasmin",
    "NIM": "D0426509",
    "Jurusan": "Sistem Informasi",
    "Nilai": 90
  };

  print("\n=== DATA MAP ===");

  mahasiswa.forEach((key, value) {
    print("$key : $value");
  });

  print("================================");
}
