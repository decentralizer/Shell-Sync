#NoEnv
#InstallKeybdHook
#UseHook
#SingleInstance Force
SetBatchLines, -1
ListLines Off

global mirrorOn := false
global targetTitle := "StarBreak"
global keyState := {}   ; 

; fuck gatekeeping, fuck you bababooey/crimsonrose, you people make the game shit then complain about it, kind and shadowsafe, stop using cheats in rotmg

; Toggle mirroring:

\::
    mirrorOn := !mirrorOn


    if (!mirrorOn && WinExist(targetTitle)) {
        for key, state in keyState {
            if (state = "down")
                ControlSend,, {%key% up}, %targetTitle%
            keyState[key] := "up"
        }
    }

    ToolTip % "Mirror " (mirrorOn ? "ON" : "OFF")
    Sleep 500
    ToolTip
return

; Send key
SendKey(key, state) {
    global mirrorOn, targetTitle, keyState

    if (!mirrorOn || !WinExist(targetTitle))
        return

    ; Ignore duplicate states
    if (keyState[key] = state)
        return

    keyState[key] := state
    ControlSend,, {%key% %state%}, %targetTitle%
}


; Key send improvements?

SetTimer, ReconcileKeys, 200

ReconcileKeys:
    global mirrorOn, targetTitle, keyState
    if (!mirrorOn || !WinExist(targetTitle))
        return

    for key, state in keyState {
        if (state = "down" && !GetKeyState(key, "P")) {
            keyState[key] := "up"
            ControlSend,, {%key% up}, %targetTitle%
        }
    }
return


; !!!!!!!!!!!!!!! HOTKEYS EDIT HERE !!!!!!!!!!!!!!!!


/* template for adding hotkeys:

replace _ with the desired keybind

~*_::SendKey("_","down")
~*_ up::SendKey("_","up")
*/



~*a::SendKey("a","down")
~*a up::SendKey("a","up")

~*s::SendKey("s","down")
~*s up::SendKey("s","up")

~*d::SendKey("d","down")
~*d up::SendKey("d","up")

~*r::SendKey("r","down")
~*r up::SendKey("r","up")

~*Up::SendKey("Up","down")
~*Up up::SendKey("Up","up")

~*Down::SendKey("Down","down")
~*Down up::SendKey("Down","up")

~*Left::SendKey("Left","down")
~*Left up::SendKey("Left","up")

~*Right::SendKey("Right","down")
~*Right up::SendKey("Right","up")

~*Space::SendKey("Space","down")
~*Space up::SendKey("Space","up")

~*Shift::SendKey("Shift","down")
~*Shift up::SendKey("Shift","up")

~*h::SendKey("h","down")
~*h up::SendKey("h","up")
