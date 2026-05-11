gerar_histograma <- function(dados = NULL, n = 1000, prefixo = "histograma", ...) {
  # Se nenhum dado for fornecido, gera dados aleatórios com distribuição normal
  if (is.null(dados)) {
    dados <- rnorm(n)
  }
  
  # Gera um sufixo aleatório de 6 caracteres (letras e números)
  sufixo_aleatorio <- paste(sample(c(letters, 0:9), 6), collapse = "")
  nome_arquivo <- paste0(prefixo, "_", sufixo_aleatorio, ".png")
  
  # Cria o arquivo PNG e plota o histograma
  png(nome_arquivo)
  hist(dados, main = "Histograma", xlab = "Valores", col = "steelblue", border = "white", ...)
  dev.off()
  
  # Retorna o nome do arquivo criado
  message("Histograma salvo como: ", nome_arquivo)
  return(nome_arquivo)
}
