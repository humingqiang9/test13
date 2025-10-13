Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet with a title row, borders, and auto-fits columns.
    '

    ' Define the range for the entire used range on the active sheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    Dim rng As Range
    Set rng = ws.UsedRange

    ' Format the header row (first row of the range) if there is data
    If rng.Rows.Count >= 1 Then
        With rng.Rows(1).Font
            .Bold = True
            .Color = RGB(255, 255, 255) ' White text
        End With
        With rng.Rows(1).Interior
            .Color = RGB(0, 176, 240) ' Blue background
        End With
    End If

    ' Apply borders to the entire range
    With rng.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = xlAutomatic
    End With

    ' Auto-fit the columns to the content
    rng.Columns.AutoFit

    ' Optional: Add a filter to the header row
    rng.AutoFilter

    MsgBox "Formatting complete!"
End Sub