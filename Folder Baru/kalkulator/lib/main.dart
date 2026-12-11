import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String angka = '';
  String hasil = '0';

  void tekanTombol(String tombol) {
    setState(() {
      if (tombol == 'C') {
        angka = '';
        hasil = '0';
      } else if (tombol == '=') {
        try {
          hasil = hitung(angka);
        } catch (e) {
          hasil = 'Error';
        }
      } else {
        angka += tombol;
      }
    });
  }

  String hitung(String ekspresi) {
    return 'Fitur hitung akan kita lengkapi berikutnya';
  }

  Widget tombol(String teks) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: () => tekanTombol(teks),
          child: Text(
            teks,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Yasmin(D0426509)'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(angka, style: const TextStyle(fontSize: 28)),
                  Text(hasil, style: const TextStyle(fontSize: 36)),
                ],
              ),
            ),
          ),
          Row(children: [tombol('7'), tombol('8'), tombol('9'), tombol('/')]),
          Row(children: [tombol('4'), tombol('5'), tombol('6'), tombol('*')]),
          Row(children: [tombol('1'), tombol('2'), tombol('3'), tombol('-')]),
          Row(children: [tombol('C'), tombol('0'), tombol('='), tombol('+')]),
        ],
      ),
    );
  }
}