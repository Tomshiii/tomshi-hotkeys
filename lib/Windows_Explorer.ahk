; { \\ #Includes
#Include '%A_Appdata%\tomshi\lib'
#Include Classes\explorer.ahk
#Include Classes\winget.ahk
#Include Classes\null.ahk
#Include Functions\delaySI.ahk
; }

;explorerbackHotkey;
F20::
{
    if !actClass := WinGetClass("A")
        return
    if actClass = "ahk_class File Pilot" {
        SendInput("!{Up}")
        return
    }

    ; the folder was entered from search results; the title begins with search-ms:
    ; but the tab's real path is a normal folder
    if InStr(WinGetTitle("A"), "search-ms:") && explorer.goUp()
        return

    expl := explorer.cancelSearch()
    switch {
        case (expl == null): return
        case (expl = false):
            try currWin := WinGet.Title()
            catch {
                SendInput("!{Up}")
                return
            }
            if !explorerEl := explorer.__createUIAelement(currWin, true) {
                SendInput("!{Up}")
                return
            }
            if explorer.isPopupHost(explorerEl.uiaElement) {
                SendInput("!{Up}")
                return
            }
            activeEl := explorer.__getUIAautoID(explorerEl)
            if activeEl != "FileExplorerSearchBox" {
                SendInput("!{Up}")
                return
            }
            SendInput("!{Up}") ;Moves back 1 folder in the tree in explorer
            explorerEl.uiaElement.FindElement({AutomationId:"FileExplorerSearchBox"}).SetFocus()
            return
        default:
            if !IsObject(expl)
                return
            if expl.activeAutoID != "FileExplorerSearchBox"
                return
            expl.uiaElement.FindElement({AutomationId:"FileExplorerSearchBox"}).Invoke()
    }
}
F19::explorer.cancelSearch()

+F1::explorer.cycleView(, 1)
^F1::explorer.cycleView(, -1)
F1::explorer.toggleView()


#+F::delaySI(100, "{F11}", "{F11}")