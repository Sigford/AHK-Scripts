#Requires AutoHotkey v2.0
#SingleInstance Force
CoordMode "Mouse", "Screen"
CoordMode "Pixel", "Screen"

; =========================================================
; CONFIG — adjust these to match your actual client layout
; =========================================================

; --- Inventory grid anchor (top-left slot center) ---
; Calibrated from your 3440x1440 screenshot (2 rows x 4 cols = 8 items).
; Re-run F3 in-game to confirm these still line up; adjust if your
; client window moves or you change UI scaling.
InvX0   := 3124  ; X of slot [row1,col1]
InvY0   := 1030  ; Y of slot [row1,col1]
ColGap  := 64     ; pixel distance between columns
RowGap  := 53     ; pixel distance between rows
Cols    := 4
Rows    := 7      ; full inventory (28 slots) — color detection finds
                  ; gear wherever it actually sits, so we scan it all

; --- Target colors (hex RRGGBB) ---
; Green/Blue measured directly from your screenshot's item icons.
; Red is a starting guess — TUNE THIS with F2 hovered over your
; actual melee-swap items, since I don't have a sample of them yet.
GreenColor := 0x196D42   ; Ranged gear
BlueColor  := 0x101364   ; Mage gear
RedColor   := 0x641710   ; Melee gear — calibrated from your screenshot's actual red items

; Tolerance per RGB channel (0-255). Higher = more forgiving match.
; Set a bit higher since icon shading varies pixel-to-pixel within a slot,
; and red items showed more spread than green/blue when sampled.
Tolerance := 50

; Max items to click per swap before stopping. A gear set is usually
; ~8 pieces, but this caps it a bit higher in case some sets run larger.
MaxClicks := 12

; Delay between clicks (ms) - keep some randomness/delay for safety
ClickDelayMin := 150
ClickDelayMax := 350

; Delay after pressing F1 (opening inventory) before we start reading
; pixels/clicking, so the tab has time to actually open (ms)
InventoryOpenDelay := 150

; =========================================================
; HOTKEYS
; =========================================================

; 1 = Ranged gear swap (Green)
1:: SwapGear(GreenColor, "Ranged (Green)")

; 2 = Mage gear swap (Blue)
2:: SwapGear(BlueColor, "Mage (Blue)")

; 3 = Melee gear swap (Red)
3:: SwapGear(RedColor, "Melee (Red)")

; F1 is reserved as the in-game "open inventory" key and is sent
; programmatically by SwapGear() below — it's intentionally NOT
; bound to an AHK hotkey here so it passes through to the client
; normally if you ever press it yourself.

; F11 = Color picker helper: hover a slot and press F2 to print its
;      hex color to a tooltip, so you can copy it into GreenColor/
;      BlueColor/RedColor above.
F11:: {
    MouseGetPos(&mx, &my)
    color := PixelGetColor(mx, my, "RGB")
    ToolTip("Color at (" mx ", " my "): " color)
    SetTimer () => ToolTip(), -2000
}

; F12 = Print all computed slot coordinates to a tooltip (sanity check)
F12:: {
    list := ""
    for slot in GetSlotCoords()
        list .= "(" slot.x ", " slot.y ")`n"
    ToolTip(list)
    SetTimer () => ToolTip(), -3000
}

; F10 = emergency stop
F10::ExitApp()

; =========================================================
; CORE LOGIC
; =========================================================

GetSlotCoords() {
    global InvX0, InvY0, ColGap, RowGap, Cols, Rows
    coords := []
    loop Rows {
        r := A_Index - 1
        loop Cols {
            c := A_Index - 1
            x := InvX0 + (c * ColGap)
            y := InvY0 + (r * RowGap)
            coords.Push({x: x, y: y})
        }
    }
    return coords
}

ColorMatches(pixelColor, targetColor, tol) {
    ; Extract RGB channels from 0xRRGGBB
    pr := (pixelColor >> 16) & 0xFF
    pg := (pixelColor >> 8) & 0xFF
    pb := pixelColor & 0xFF

    tr := (targetColor >> 16) & 0xFF
    tg := (targetColor >> 8) & 0xFF
    tb := targetColor & 0xFF

    return (Abs(pr - tr) <= tol) && (Abs(pg - tg) <= tol) && (Abs(pb - tb) <= tol)
}

; Swaps to a single gear set identified by one target color.
; Always opens the inventory tab (F1 in-game hotkey) first, then
; clicks every matching slot, then restores the mouse to wherever
; it was before this function was called.
SwapGear(targetColor, label) {
    global Tolerance, MaxClicks, ClickDelayMin, ClickDelayMax, InventoryOpenDelay

    ; 1) Remember where the mouse started
    MouseGetPos(&origX, &origY)

    ; 2) Open the inventory tab in-game before touching anything
    Send "{F1}"
    Sleep(InventoryOpenDelay)

    clicked := 0
    slots := GetSlotCoords()

    for slot in slots {
        if (clicked >= MaxClicks)
            break

        x := slot.x
        y := slot.y

        ; Read the pixel color at this slot
        try {
            pixel := PixelGetColor(x, y, "RGB")
        } catch {
            continue  ; skip if pixel read fails (e.g. off-screen)
        }

        if (ColorMatches(pixel, targetColor, Tolerance)) {
            MouseMove(x, y, 10)
            Sleep(Random(40, 100))
            Click()
            clicked++
            Sleep(Random(ClickDelayMin, ClickDelayMax))
        }
    }

    ; 3) Restore original mouse position
    MouseMove(origX, origY, 10)

    ToolTip("Done: " label ". Clicked " clicked " item(s).")
    SetTimer () => ToolTip(), -2000
}
