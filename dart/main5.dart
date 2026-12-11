void main() {
  int nilai = 85;

  print("================================");
  print("      PENILAIAN MAHASISWA");
  print("================================");

  // Percabangan IF ELSE
  if (nilai >= 85) {
    print("Predikat: A");
  } else if (nilai >= 75) {
    print("Predikat: B");
  } else if (nilai >= 65) {
    print("Predikat: C");
  } else {
    print("Predikat: D");
  }

  // Menentukan kelulusan
  if (nilai >= 65) {
    print("Keterangan: LULUS");
  } else {
    print("Keterangan: TIDAK LULUS");
  }

  // Percabangan SWITCH
  int semester = 1;

  switch (semester) {
    case 1:
      print("Semester Pertama");
      break;
    case 2:
      print("Semester Kedua");
      break;
    default:
      print("Semester Tidak Diketahui");
  }

  // Perulangan FOR
  print("--------------------------------");
  print("Perulangan FOR");

  for (int i = 1; i <= 5; i++) {
    print("Data ke-$i");
  }

  // Perulangan WHILE
  print("--------------------------------");
  print("Perulangan WHILE");

  int angka = 1;

  while (angka <= 3) {
    print("Nomor $angka");
    angka++;
  }

  print("================================");
}
