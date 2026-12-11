package main

import "fmt"

type Hewan interface {
	Suara()
}

type Kucing struct{}

func (k Kucing) Suara() {
	fmt.Println("Kucing: Meong")
}

type Anjing struct{}

func (a Anjing) Suara() {
	fmt.Println("Anjing: Guk Guk")
}

func main() {
	var hewan Hewan

	hewan = Kucing{}
	hewan.Suara()

	hewan = Anjing{}
	hewan.Suara()
}
