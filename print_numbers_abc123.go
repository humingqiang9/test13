package main

import (
	"fmt"
	"time"
)

func printNumbers(ch chan int) {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
		ch <- i
	}
	close(ch)
}

func main() {
	ch := make(chan int)
	go printNumbers(ch)
	time.Sleep(1 * time.Second) // 等待协程完成
}