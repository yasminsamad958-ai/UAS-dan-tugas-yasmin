void main() {
  int angka1 = 100;
  int angka2 = 50;

  print("================================");
  print("        OPERATOR DART");
  print("================================");

  // Operator aritmatika
  print("Penjumlahan : ${angka1 + angka2}");
  print("Pengurangan : ${angka1 - angka2}");
  print("Perkalian   : ${angka1 * angka2}");
  print("Pembagian   : ${angka1 / angka2}");
  print("Sisa Bagi   : ${angka1 % angka2}");

  // Operator perbandingan
  print("--------------------------------");
  print("Sama Dengan       : ${angka1 == angka2}");
  print("Tidak Sama Dengan : ${angka1 != angka2}");
  print("Lebih Besar       : ${angka1 > angka2}");
  print("Lebih Kecil       : ${angka1 < angka2}");

  // Operator logika
  bool nilai1 = true;
  bool nilai2 = false;

  print("--------------------------------");
  print("AND : ${nilai1 && nilai2}");
  print("OR  : ${nilai1 || nilai2}");
  print("NOT : ${!nilai1}");

  print("================================");
}
