Option Explicit

' Macro para ler dados da planilha, armazenar em array e salvar em arquivo com nome aleatório
Sub SalvarDadosEmArquivoAleatorio()
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    Dim i As Long, j As Long
    Dim conteudo As String
    
    ' Define a planilha ativa (ou especifique o nome: Set ws = ThisWorkbook.Sheets("Planilha1"))
    Set ws = ActiveSheet
    
    ' Encontra a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Verifica se há dados na planilha
    If ultimaLinha < 1 Or ultimaColuna < 1 Then
        MsgBox "Não há dados na planilha!", vbExclamation
        Exit Sub
    End If
    
    ' Armazena os dados da planilha em um array (forma mais eficiente)
    dadosArray = ws.Range(ws.Cells(1, 1), ws.Cells(ultimaLinha, ultimaColuna)).Value
    
    ' Prepara o conteúdo do arquivo (formato CSV)
    For i = LBound(dadosArray, 1) To UBound(dadosArray, 1)
        For j = LBound(dadosArray, 2) To UBound(dadosArray, 2)
            If j > LBound(dadosArray, 2) Then
                conteudo = conteudo & ";"
            End If
            conteudo = conteudo & CStr(dadosArray(i, j))
        Next j
        conteudo = conteudo & vbCrLf
    Next i
    
    ' Gera um nome de arquivo aleatório usando GUID e timestamp
    Randomize Timer
    nomeArquivo = "dados_" & Replace(CreateGUID, "-", "") & "_" & Format(Now, "yyyymmddhhmmss") & ".txt"
    
    ' Define o caminho (pasta do workbook ou pasta específica)
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Se o workbook ainda não foi salvo, usa a pasta Meus Documentos
    If ThisWorkbook.Path = "" Then
        caminhoArquivo = CreateObject("WScript.Shell").SpecialFolders("MyDocuments") & "\" & nomeArquivo
    End If
    
    ' Salva o conteúdo no arquivo
    Call SalvarArquivo(caminhoArquivo, conteudo)
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso!" & vbCrLf & "Arquivo: " & nomeArquivo, vbInformation
    
End Sub

' Função auxiliar para salvar o conteúdo em arquivo de texto
Sub SalvarArquivo(caminho As String, conteudo As String)
    Dim fso As Object
    Dim ts As Object
    
    Set fso = CreateObject("Scripting.FileSystemObject")
    Set ts = fso.CreateTextFile(caminho, True, False) ' True = sobrescrever, False = ASCII
    
    ts.Write conteudo
    ts.Close
    
    Set ts = Nothing
    Set fso = Nothing
End Sub

' Função para gerar um GUID (Identificador Único Global)
Function CreateGUID() As String
    Dim obj As Object
    Set obj = CreateObject("Scriptlet.TypeLib")
    CreateGUID = Mid(obj.Guid, 2, 38)
    Set obj = Nothing
End Function

' Alternativa simples para nome aleatório (caso CreateGUID não esteja disponível)
Function GerarNomeAleatorioSimples() As String
    Dim caracteres As String
    Dim nome As String
    Dim i As Integer
    Dim valorAleatorio As Long
    
    caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    Randomize Timer
    nome = ""
    
    For i = 1 To 8
        valorAleatorio = Int((Len(caracteres) * Rnd) + 1)
        nome = nome & Mid(caracteres, valorAleatorio, 1)
    Next i
    
    GerarNomeAleatorioSimples = "dados_" & nome & "_" & Format(Now, "yyyymmddhhnnss") & ".txt"
End Function
