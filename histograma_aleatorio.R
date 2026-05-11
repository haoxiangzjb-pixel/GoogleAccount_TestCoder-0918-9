gerar_histograma <- function(dados = NULL, n = 1000, prefixo = "histograma", ...) {
  # Se nenhum dado for fornecido, gera dados aleatórios normais
  if (is.null(dados)) {
    dados <- rnorm(n)
  }
  
  # Gera um nome de arquivo aleatório
  nome_aleatorio <- paste0(prefixo, "_", sample(letters, 6, replace = TRUE), collapse = "")
  nome_arquivo <- paste0(nome_aleatorio, ".png")
  
  # Cria o histograma e salva em arquivo
  png(nome_arquivo)
  hist(dados, main = "Histograma", xlab = "Valores", col = "lightblue", border = "white", ...)
  dev.off()
  
  # Retorna o nome do arquivo criado
  return(nome_arquivo)
}

# Exemplo de uso:
# arquivo_criado <- gerar_histograma()
# print(paste("Arquivo criado:", arquivo_criado))
