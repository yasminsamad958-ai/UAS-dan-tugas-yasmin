package main

import "fmt"

type Mahasiswa struct {
	Nama string
}

func (m Mahasiswa) Perkenalan() {
	fmt.Println("Nama Saya:", m.Nama)
	fmt.Println("Saya Mahasiswa")
}

func main() {
	mhs := Mahasiswa{Nama: "Yasmin"}

	mhs.Perkenalan()
}
