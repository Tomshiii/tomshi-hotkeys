; { \\ #Includes
#Include '%A_Appdata%\tomshi\lib'
#Include Classes\cmd.ahk
#Include Classes\constants.ahk
; }

SplitPath(A_LineFile,, &currentDir)
out := cmd.result(Format('py -3.13 {1} {2}', "E9Pro_set.py", "battery"),,, currentDir)
if !RegExMatch(Trim(out, " `r`n`t"), "^(\d+)%$", &m)
    ExitApp(CONST.ErrorCode.GENERIC_FAIL)
ExitApp(m[1])