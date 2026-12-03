; { \\ #Includes
#Include '%A_Appdata%\tomshi\lib'
#Include Classes\cmd.ahk
#Include Classes\ptf.ahk
#Include Classes\notifyExt.ahk
; }

/* try isWork := A_Args[1]
if !IsSet(isWork)
    isWork := 0 */
SplitPath(A_LineFile,, &currentDir)

hide := true
hide := (hide=true) ? "Hide" : ""

; the MX Vertical script retries by itself, so start it first
; cmd.run(, false,, Format('py -3.13 {1} {2}', "Logi_MX_Vert.py", ""), dir, hide)

; wait for the E9 Pro to report in (0 = wait forever, or pass minutes to give up)
batt := waitForE9Pro(0)
if !batt
    ExitApp()

cmd.run(, true,, Format('py -3.13 {1} {2}', "E9Pro.py", ""), currentDir, hide)
cmd.run(, true,, Format('py -3.13 {1} {2}', "E9Pro_set.py", "rate 2000"), currentDir, hide)
cmd.run(, true,, Format('py -3.13 {1} {2}', "E9Pro_set.py", "lights off"), currentDir, hide)
cmd.run(, true,, Format('py -3.13 {1} {2}', "E9Pro_set.py", "dpi 1000"), currentDir, hide)
cmd.run(, true,, Format('py -3.13 {1} {2}', "E9Pro_set.py", "power"), currentDir, hide)
cmd.run(, true,, Format('py -3.13 {1} {2}', "E9Pro_set.py", "sensor"), currentDir, hide)
notifyExt.showIfNotExist('E9Pro_Battery',, "Battery: " batt "%", 'C:\Windows\System32\mmcndmgr.dll|icon51',,, (batt > 20 ? 'bdr=Green' : 'bdr=Red') ' iw=20 pad=5,5,4,8,8,8,4,5 dgc=0 dga=1 dur=5 pos=TR show=Fade@250 hide=Fade@250 maxW=400')
if batt <= 20 {
    MsgBox("E9Pro mouse battery is low. Consider charging soon.`n`nBattery level: " batt "%")
    ExitApp()
} else {
    sleep 8500 ;// wait for notify gui to close
    ExitApp()
}

waitForE9Pro(timeoutMin := 0) {
    start := A_TickCount
    loop {
        out := cmd.result(Format('py -3.13 {1} {2}', "E9Pro_set.py", "battery"),,, currentDir)
        if RegExMatch(Trim(out, " `r`n`t"), "^(\d+)%$", &m)
            return Integer(m[1])
        if timeoutMin && (A_TickCount - start > timeoutMin * 60000)
            return false
        Sleep(3000)
    }
}