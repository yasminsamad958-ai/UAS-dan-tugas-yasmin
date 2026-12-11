package main

import "fmt"

func main() {
	nilai := 85

	if nilai >= 75 {
		fmt.Println("Anda Lulus")
	} else {
		fmt.Println("Anda Tidak Lulus")
	}

	for i := 1; i <= 5; i++ {
		fmt.Println("Perulangan:", i)
	}
}
