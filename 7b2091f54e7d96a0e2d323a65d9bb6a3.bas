Function CalcularIVA(baseImponible As Double, Optional tipoIVA As Double = 0.21) As Double
    ' Calcula el importe del IVA
    ' baseImponible: La base imponible sobre la que calcular el IVA
    ' tipoIVA: El tipo de IVA (por defecto 0.21 = 21%)
    
    CalcularIVA = baseImponible * tipoIVA
End Function

Function CalcularTotalConIVA(baseImponible As Double, Optional tipoIVA As Double = 0.21) As Double
    ' Calcula el total con IVA incluido
    ' baseImponible: La base imponible
    ' tipoIVA: El tipo de IVA (por defecto 0.21 = 21%)
    
    CalcularTotalConIVA = baseImponible * (1 + tipoIVA)
End Function
