Function CalcularIVA(baseImponible As Double, Optional tipoIVA As Double = 0.21) As Double
    ' Función para calcular el IVA
    ' baseImponible: La cantidad base sobre la cual se calcula el IVA
    ' tipoIVA: El tipo de IVA a aplicar (por defecto 21%)
    ' Retorna: El importe del IVA
    
    CalcularIVA = baseImponible * tipoIVA
End Function

Function CalcularTotalConIVA(baseImponible As Double, Optional tipoIVA As Double = 0.21) As Double
    ' Función para calcular el total incluyendo el IVA
    ' baseImponible: La cantidad base
    ' tipoIVA: El tipo de IVA a aplicar (por defecto 21%)
    ' Retorna: El total con IVA incluido
    
    Dim iva As Double
    iva = CalcularIVA(baseImponible, tipoIVA)
    CalcularTotalConIVA = baseImponible + iva
End Function
