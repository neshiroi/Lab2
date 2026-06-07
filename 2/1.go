package main

import (
	"bufio"
	"fmt"
	"os"
	"strings"
)

var morse = [26][2]int{
	{1,1},{3,1},{2,2},{2,1},{1,0},{3,1},{1,2},{4,0},{2,0},{1,3},
	{2,1},{3,1},{0,2},{1,1},{0,3},{3,1},{1,3},{2,1},{3,0},{0,1},
	{2,1},{3,1},{1,2},{2,2},{1,3},{2,2},
}

func main() {
	scanner := bufio.NewScanner(os.Stdin)
	scanner.Scan()
	line := scanner.Text()
	words := strings.Fields(line)
	unique := make(map[[2]int]bool)
	
	for _, w := range words {
		var dots, dashes int
		for _, ch := range w {
			idx := ch - 'a'
			dots += morse[idx][0]
			dashes += morse[idx][1]
		}
		unique[[2]int{dots, dashes}] = true
	}
	fmt.Println(len(unique))
}
