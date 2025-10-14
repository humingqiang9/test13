package main

import (
	"fmt"
	"sync"
)

func printNumber(n int, wg *sync.WaitGroup) {
	defer wg.Done() // 在函数退出时调用 wg.Done()
	fmt.Println(n)
}

func main() {
	var wg sync.WaitGroup

	for i := 1; i <= 10; i++ {
		wg.Add(1) // 每启动一个协程就增加计数
		go printNumber(i, &wg)
	}

	wg.Wait() // 等待所有协程完成
}