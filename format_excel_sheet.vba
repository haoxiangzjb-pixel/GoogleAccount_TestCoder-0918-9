Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Disable screen updating for faster execution
    Application.ScreenUpdating = False
    Application.Calculation = xlCalculationManual
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Apply alternating row colors
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders to the data range
    Range(Cells(1, 1), Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format date columns (if any)
    Dim j As Long
    For j = 1 To lastCol
        If Cells(1, j).Value Like "*Date*" Or Cells(1, j).Value Like "*date*" Then
            Columns(j).NumberFormat = "mm/dd/yyyy"
        End If
    Next j
    
    ' Adjust column widths for better readability
    Columns("A:D").ColumnWidth = 15
    Columns("E:H").ColumnWidth = 12
    Columns("I:L").ColumnWidth = 10
    
    ' Re-enable screen updating
    Application.ScreenUpdating = True
    Application.Calculation = xlCalculationAutomatic
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub