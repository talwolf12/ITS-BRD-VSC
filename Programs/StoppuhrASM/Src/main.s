;******************** (C) COPYRIGHT HAW-Hamburg ************************
;* File Name : main.s
;* Description : GTP Praktikum - Stoppuhr, Woche 1
;*               Test von Tastern, LEDs und TFT-Display
;************************************************************************

; Peripheral addresses
PERIPH_BASE      equ 0x40000000
AHB1PERIPH_BASE  equ (PERIPH_BASE + 0x00020000)

GPIOD_BASE       equ (AHB1PERIPH_BASE + 0x0C00)
GPIOF_BASE       equ (AHB1PERIPH_BASE + 0x1400)

GPIO_F_PIN       equ (GPIOF_BASE + 0x10)
GPIO_D_SET       equ (GPIOD_BASE + 0x18)
GPIO_D_CLR       equ (GPIOD_BASE + 0x1A)

        ; External functions
        IMPORT initITSboard
        IMPORT GUI_init
        IMPORT lcdSetFont
        IMPORT lcdGotoXY
        IMPORT lcdPrintS

        ; Data section
        AREA MyData, DATA, READWRITE, ALIGN=2

DEFAULT_BRIGHTNESS
        DCW 800

MY_TEXT
        DCB "Taster und LED Test", 0



;------------------------------------------------
; MAIN
;------------------------------------------------
main PROC

    ; Hardware initialisieren
    BL initITSboard

    LDR R1, =DEFAULT_BRIGHTNESS
    LDRH R0, [R1]
    BL GUI_init

    ; Schriftgroesse einstellen
    MOV R0, #24
    BL lcdSetFont

    ; Text auf dem Display ausgeben
    MOV R0, #0
    MOV R1, #0
    BL lcdGotoXY

    LDR R0, =MY_TEXT
    BL lcdPrintS

superloop

    ; Taster einlesen
    BL ReadButtons

    ; LEDs entsprechend den Tastern aktualisieren
    BL UpdateLEDs

    B superloop

    ENDP

;------------------------------------------------
; ReadButtons
; Ausgabe: R0 = Zustand der Taster S0 bis S7
;          0 = gedrueckt, 1 = nicht gedrueckt
;------------------------------------------------
ReadButtons PROC

    LDR R1, =GPIO_F_PIN
    LDRH R0, [R1]

    ; Nur die unteren 8 Bits behalten
    AND R0, R0, #0xFF

    BX LR

    ENDP

;------------------------------------------------
; UpdateLEDs
; Eingabe: R0 = Zustand der Taster S0 bis S7
; Wirkung: S0-S7 steuern D8-D15
;------------------------------------------------
UpdateLEDs PROC

    MOV R2, R0
    AND R2, R2, #0xFF

    ; LEDs ausschalten, deren Taster nicht gedrueckt sind
    LDR R1, =GPIO_D_CLR
    STRH R2, [R1]

    ; Gedrueckte Taster invertieren
    MVN R2, R2
    AND R2, R2, #0xFF

    ; Zugehoerige LEDs einschalten
    LDR R1, =GPIO_D_SET
    STRH R2, [R1]

    BX LR

    ENDP

ALIGN
END