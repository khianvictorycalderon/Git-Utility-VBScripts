'========================================================================================
' spc_dt_nx_at_cmt.vbs
'
' Combined Automated Git Commit Script
'
' Features:
'   - Prompts for start date, end date, commit time, target file, and commits per day
'   - Creates multiple commits per day between start and end date
'   - Silent execution (no pop-ups or echoes per commit)
'   - Shows only a single final message
'
' Pre-requisites:
'   1. Git must be installed and accessible in PATH
'   2. Run script from the root of the Git repository
'   3. Repository must already be initialized (`git init`)
'========================================================================================

Option Explicit

Dim WshShell, fso
Dim DATE_START, DATE_END, TIME_INPUT, TARGET_FILE, COMMITS_PER_DAY
Dim dtStart, dtEnd, dtCurrent, TIME_COMBINED
Dim strTimeZone

Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' -------------------------------
'   USER INPUT
' -------------------------------
DATE_START = InputBox("Enter Start Date (YYYY-MM-DD):", "Start Date")
If DATE_START = "" Then WScript.Quit

DATE_END = InputBox("Enter End Date (YYYY-MM-DD):", "End Date")
If DATE_END = "" Then WScript.Quit

TIME_INPUT = InputBox("Enter Commit Time (HH:MM:SS) in 24-hour format:", "Commit Time")
If TIME_INPUT = "" Then WScript.Quit

TARGET_FILE = InputBox("Enter File Name to Modify Each Commit:", "Target File")
If TARGET_FILE = "" Then WScript.Quit

COMMITS_PER_DAY = InputBox("Enter Number of Commits Per Day:", "Commits Per Day")
If COMMITS_PER_DAY = "" Or Not IsNumeric(COMMITS_PER_DAY) Then
    MsgBox "Invalid number of commits. Exiting...", vbExclamation
    WScript.Quit
End If

' -------------------------------
'   INITIALIZE
' -------------------------------
strTimeZone = "+0000" ' Adjust if needed
TIME_COMBINED = TIME_INPUT & " " & strTimeZone

dtStart = CDate(DATE_START)
dtEnd = CDate(DATE_END)

' Create target file if missing
If Not fso.FileExists(TARGET_FILE) Then
    fso.CreateTextFile TARGET_FILE, True
End If

Randomize
dtCurrent = dtStart

' -------------------------------
'   MAIN LOOP: DAILY COMMITS
' -------------------------------
Do While dtCurrent <= dtEnd
    Dim i, commitMessage, cmd, randomID
    For i = 1 To CInt(COMMITS_PER_DAY)
        randomID = Int((999999 - 100000 + 1) * Rnd + 100000)
        commitMessage = "Commit on " & FormatDateTime(dtCurrent, 2) & " " & FormatDateTime(dtCurrent, 4) & " - ID " & randomID
        
        cmd = "cmd /c " & _
              "set GIT_COMMITTER_DATE=" & Chr(34) & FormatGitDate(dtCurrent, TIME_COMBINED) & Chr(34) & " && " & _
              "set GIT_AUTHOR_DATE=" & Chr(34) & FormatGitDate(dtCurrent, TIME_COMBINED) & Chr(34) & " && " & _
              "echo Commit ID: " & randomID & " >> " & TARGET_FILE & " && " & _
              "git add . && git commit -m " & Chr(34) & commitMessage & Chr(34)
        
        WshShell.Run cmd, 0, True
    Next
    dtCurrent = DateAdd("d", 1, dtCurrent)
Loop

' -------------------------------
'   FINAL MESSAGE
' -------------------------------
MsgBox "Automated commits complete!" & vbCrLf & _
       "File: " & TARGET_FILE & vbCrLf & _
       "Date Range: " & DATE_START & " to " & DATE_END & vbCrLf & _
       "Commits per Day: " & COMMITS_PER_DAY & vbCrLf & _
       "Total Days: " & (DateDiff("d", dtStart, dtEnd) + 1), _
       vbInformation, "Done"

Set WshShell = Nothing
Set fso = Nothing

' -------------------------------
'   FUNCTION: Format date for Git
' -------------------------------
Function FormatGitDate(d, timeStr)
    Dim strDay, strMonth, strYear, strDayName, strMonthName
    strDay = Day(d)
    strMonth = Month(d)
    strYear = Year(d)
    strDayName = WeekdayName(Weekday(d), True)
    strMonthName = MonthName(Month(d), True)
    FormatGitDate = strDayName & " " & strMonthName & " " & strDay & " " & timeStr & " " & strYear
End Function