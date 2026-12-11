package main

import "fmt"

type Mahasiswa struct {
	Nama  string
	NIM   string
	Nilai int
}

func main() {
	mhs := Mahasiswa{
		Nama:  "Yasmin",
		NIM:   "D0426509",
		Nilai: 90,
	}

	fmt.Println("Nama:", mhs.Nama)
	fmt.Println("NIM:", mhs.NIM)
	fmt.Println("Nilai:", mhs.Nilai)
}
