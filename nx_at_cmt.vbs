'========================================================================================
' Automated Commits with Optional Date
'
' Purpose:
'   - Commits a specified date (or current date if blank) multiple times.
'   - File to modify is user-specified; auto-created if missing.
'   - Silent execution; shows only one final message.
'
' Inputs:
'   1. Date to commit (YYYY-MM-DD) [optional; leave blank for current date]
'   2. Number of commits
'   3. File to modify
'
' Pre-requisites:
'   - Git installed and in PATH
'   - Script run inside a Git repository
'========================================================================================

Option Explicit

Dim WshShell, fso
Dim commitDateInput, numCommits, targetFile
Dim i, dtCommit, commitMessage, cmd

Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' --- User Inputs ---
commitDateInput = InputBox("Enter Date to Commit (YYYY-MM-DD) or leave blank for current date:", "Date to Commit")

numCommits = InputBox("Enter number of commits:", "Number of Commits")
If numCommits = "" Or Not IsNumeric(numCommits) Then
    MsgBox "Invalid number of commits. Exiting...", vbExclamation
    WScript.Quit
End If

targetFile = InputBox("Enter file name to modify:", "Target File")
If targetFile = "" Then
    MsgBox "No file specified. Exiting...", vbExclamation
    WScript.Quit
End If

' --- Create file if missing ---
If Not fso.FileExists(targetFile) Then
    fso.CreateTextFile targetFile, True
End If

Randomize

' --- Determine commit date ---
If Trim(commitDateInput) = "" Then
    dtCommit = Now
Else
    On Error Resume Next
    dtCommit = CDate(commitDateInput)
    If Err.Number <> 0 Then
        MsgBox "Invalid date format. Use YYYY-MM-DD. Exiting...", vbExclamation
        WScript.Quit
    End If
    On Error GoTo 0
End If

' --- Main Loop ---
For i = 1 To CInt(numCommits)
    Dim randomID
    randomID = Int((999999 - 100000 + 1) * Rnd + 100000)
    
    ' Format commit message
    commitMessage = "Commit on " & FormatDateTime(dtCommit, 2) & " " & FormatDateTime(dtCommit, 4)
    
    ' Prepare command
    cmd = "cmd /c echo Commit ID: " & randomID & " >> " & targetFile & " && " & _
          "git add . && git commit -m " & Chr(34) & commitMessage & Chr(34)

    ' Execute silently
    WshShell.Run cmd, 0, True
Next

' --- Final Message ---
MsgBox "Automated commits complete!" & vbCrLf & _
       "File: " & targetFile & vbCrLf & _
       "Number of commits: " & numCommits & vbCrLf & _
       "Commit Date: " & FormatDateTime(dtCommit, 2), _
       vbInformation, "Done"

Set WshShell = Nothing
Set fso = Nothing