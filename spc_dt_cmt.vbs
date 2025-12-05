'========================================================================================
' VBScript for Automated Git Commit Backdating (Silent Mode + User Inputs)
'
' Purpose:
'   - Prompts user for start date, end date, commit time, and target filename.
'   - Creates one Git commit per day between the specified dates.
'   - Silently executes all commits with NO daily pop-ups or echoes.
'   - Shows ONLY ONE final message when all commits are done.
'
' Pre-requisites:
'   1. Git MUST be installed and accessible in PATH.
'   2. Run this script from the root of the Git repository.
'   3. Repository MUST already be initialized (`git init`).
'   4. The target file must exist or will be created and tracked by Git.
'   5. Script must be run using Windows Script Host (wscript or cscript).
'
'========================================================================================

Option Explicit

Dim WshShell, dtStart, dtEnd, dtCurrent
Dim DATE_START, DATE_END, TIME_INPUT, TARGET_FILE
Dim strTimeZone, TIME_COMBINED
Dim strDateFormatted, strCommitMessage, strCommand

Set WshShell = CreateObject("WScript.Shell")

' -------------------------------
'   USER INPUT SECTION
' -------------------------------

DATE_START = InputBox("Enter Start Date (YYYY-MM-DD):", "Start Date")
If DATE_START = "" Then WScript.Quit

DATE_END = InputBox("Enter End Date (YYYY-MM-DD):", "End Date")
If DATE_END = "" Then WScript.Quit

TIME_INPUT = InputBox("Enter Commit Time (HH:MM:SS) in 24-hour format:", "Commit Time")
If TIME_INPUT = "" Then WScript.Quit

TARGET_FILE = InputBox("Enter File Name to Modify Each Commit:", "Target File")
If TARGET_FILE = "" Then WScript.Quit

' Set timezone (change if needed)
strTimeZone = "+0000"

TIME_COMBINED = TIME_INPUT & " " & strTimeZone

dtStart = CDate(DATE_START)
dtEnd = CDate(DATE_END)

' -------------------------------
'     MAIN LOOP (SILENT MODE)
' -------------------------------

dtCurrent = dtStart

Do While dtCurrent <= dtEnd

    Dim strDay, strMonth, strYear, strDayName, strMonthName

    strDay = Day(dtCurrent)
    strMonth = Month(dtCurrent)
    strYear = Year(dtCurrent)

    strDayName = WeekdayName(Weekday(dtCurrent), True)
    strMonthName = MonthName(Month(dtCurrent), True)

    strDateFormatted = strDayName & " " & strMonthName & " " & strDay & " " & TIME_COMBINED & " " & strYear
    strCommitMessage = "Data update on " & FormatDateTime(dtCurrent, 2)

    Randomize
    Dim randomID
    randomID = Int((999999 - 100000 + 1) * Rnd + 100000)

    strCommand = "cmd /c " & _
         "set GIT_COMMITTER_DATE=" & Chr(34) & strDateFormatted & Chr(34) & " && " & _
         "set GIT_AUTHOR_DATE=" & Chr(34) & strDateFormatted & Chr(34) & " && " & _
         "echo Commit ID: " & strCommitMessage & " - " & randomID & " >> " & TARGET_FILE & " && " & _
         "git add . && git commit -m " & Chr(34) & strCommitMessage & Chr(34)

    WshShell.Run strCommand, 0, True

    dtCurrent = DateAdd("d", 1, dtCurrent)
Loop

' -------------------------------
'     FINAL SINGLE MESSAGE
' -------------------------------

MsgBox "Git commit automation complete!" & vbCrLf & _
       "Range: " & DATE_START & " to " & DATE_END & vbCrLf & _
       "Total Days: " & (DateDiff("d", dtStart, dtEnd) + 1), _
       vbInformation, "Done"

Set WshShell = Nothing
