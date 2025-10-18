' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative version that sums cells passed as individual arguments
Function SumMultipleCells(ParamArray cells() As Variant) As Double
    Dim total As Double
    Dim i As Integer
    
    total = 0
    
    For i = LBound(cells) To UBound(cells)
        If IsNumeric(cells(i)) Then
            total = total + CDbl(cells(i))
        End If
    Next i
    
    SumMultipleCells = total
End Function

' Example usage:
' =SumCells(A1:A10) - sums cells in range A1 to A10
' =SumMultipleCells(A1, B1, C1) - sums individual cells A1, B1, and C1