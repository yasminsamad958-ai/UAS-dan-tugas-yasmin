package main

import "fmt"

func main() {
	angka := 100

	var pointer *int = &angka

	fmt.Println("Nilai Angka:", angka)
	fmt.Println("Alamat Memori:", pointer)
	fmt.Println("Nilai Pointer:", *pointer)
}
