Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    '

    ' Format header row (Row 1)
    With Rows("1:1")
        .Font.Bold = True
        .Font.Color = RGB(255, 255, 255) ' White text
        .Interior.Color = RGB(0, 0, 0)   ' Black background
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit

    ' Format column A (example: as text)
    Columns("A:A").Select
    Selection.NumberFormat = "@"

    ' Add borders to the used range
    Dim ws As Worksheet
    Set ws = ActiveSheet
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With

    MsgBox "Excel sheet formatting completed!"
End Sub