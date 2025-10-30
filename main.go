package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, n int) {
	for i := 1; i <= n; i++ {
		message := fmt.Sprintf("Mensagem %d de uma goroutine", i)
		ch <- message
		time.Sleep(time.Millisecond * 500) // Espera 500ms entre mensagens
	}
	close(ch) // Fecha o canal quando terminar
}

func consumer(ch <-chan string, results chan<- string) {
	var data string
	for message := range ch {
		data += message + "\n"
	}
	results <- data
}

func generateRandomFileName() string {
	rand.Seed(time.Now().UnixNano())
	b := make([]byte, 10)
	for i := range b {
		b[i] = byte('a' + rand.Intn(26))
	}
	return fmt.Sprintf("/workspace/arquivo_%s.txt", string(b))
}

func main() {
	// Canal para enviar mensagens do produtor para o consumidor
	messages := make(chan string)
	// Canal para enviar resultado do consumidor para a função principal
	results := make(chan string)

	// Iniciar a goroutine produtora
	go producer(messages, 5)

	// Iniciar a goroutine consumidora
	go consumer(messages, results)

	// Receber os dados do consumidor
	data := <-results

	// Gerar nome aleatório para o arquivo
	filename := generateRandomFileName()

	// Salvar os dados no arquivo
	err := os.WriteFile(filename, []byte(data), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever arquivo: %v\n", err)
		return
	}

	fmt.Printf("Dados salvos no arquivo: %s\n", filename)
	fmt.Printf("Conteúdo do arquivo:\n%s", data)
}