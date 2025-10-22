Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) if it exists
    If ws.UsedRange.Columns.Count >= 1 Then
        With ws.Columns(1)
            .ColumnWidth = 15
        End With
    End If
    
    ' Format data rows with alternating row colors
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.UsedRange.Rows.Count + ws.UsedRange.Row - 1
    lastCol = ws.UsedRange.Columns.Count + ws.UsedRange.Column - 1
    
    ' Add borders to the used range
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format numbers in the sheet
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places if they are not dates
            If Not IsDate(cell.Value) Then
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    ' Freeze the top row
    ws.Range("A2").Select
    ActiveWindow.FreezePanes = True
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub