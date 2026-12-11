package main

import "fmt"

func main() {
	// Array
	angka := [3]int{10, 20, 30}

	// Slice
	nama := []string{"Yasmin", "Ani", "Budi"}

	// Map
	mahasiswa := map[string]int{
		"Yasmin": 90,
		"Ani":    85,
		"Budi":   80,
	}

	fmt.Println("Array:", angka)
	fmt.Println("Slice:", nama)
	fmt.Println("Map:", mahasiswa)
}
