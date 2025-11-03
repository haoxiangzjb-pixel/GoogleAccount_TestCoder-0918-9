Function CalcularIVA(importe As Double, tasa_iva As Double) As Double
    ' Esta función calcula el monto de IVA basado en el importe y la tasa de IVA
    ' Parámetros:
    '   importe: El monto base sobre el cual se calcula el IVA
    '   tasa_iva: La tasa de IVA (por ejemplo, 0.19 para 19%)
    ' Retorna:
    '   El monto del IVA calculado
    
    CalcularIVA = importe * tasa_iva
End Function

Function CalcularTotalConIVA(importe As Double, tasa_iva As Double) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    '   importe: El monto base sin IVA
    '   tasa_iva: La tasa de IVA (por ejemplo, 0.19 para 19%)
    ' Retorna:
    '   El monto total incluyendo el IVA
    
    CalcularTotalConIVA = importe + (importe * tasa_iva)
End Function

Sub EjemploUsoIVA()
    ' Subrutina de ejemplo que demuestra cómo usar las funciones de IVA
    
    Dim importe_base As Double
    Dim tasa As Double
    Dim iva As Double
    Dim total As Double
    
    ' Valores de ejemplo
    importe_base = 1000 ' $1000
    tasa = 0.19 ' 19% de IVA
    
    ' Calcular IVA y total
    iva = CalcularIVA(importe_base, tasa)
    total = CalcularTotalConIVA(importe_base, tasa)
    
    ' Mostrar resultados
    Debug.Print "Importe base: " & importe_base
    Debug.Print "Tasa de IVA: " & (tasa * 100) & "%"
    Debug.Print "IVA: " & iva
    Debug.Print "Total con IVA: " & total
End Sub