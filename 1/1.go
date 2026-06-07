package main

import "fmt"

func trailingZeros(n int) int {
    count := 0
    for n >= 5 {
        n /= 5
        count += n
    }
    return count
}

func main() {
    var n int
    fmt.Scan(&n)
    fmt.Println(trailingZeros(n))
}
