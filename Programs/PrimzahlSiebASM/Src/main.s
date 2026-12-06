        AREA SiebData, DATA, READWRITE

Sieb            SPACE 1001           ; Reserviert 1001 Byte im Speicher
                ALIGN 2
Primzahlen      SPACE 500 *      ; Reserviert 500 Halfwords im Speicher

Obergrenze      EQU 1000                ; Konstante Obergrenze


        AREA |.text|, CODE, READONLY
        THUMB
        EXPORT main
        IMPORT initITSboard

main
        BL      initITSboard

        ; Registerbelegung:
        ; R0 = Obergrenze
        ; R1 = Startadresse des Siebs
        ; R2 = i / p
        ; R4 = j / p * p
        ; R6 = Hilfsregister für Siebwerte (0 oder 1)
        ; R7 = Aktuelle Speicheradresse im Primzahlenfeld
        ; R8 = Zähler der Primzahlen






; Siebfeld vorbereiten
;====================================================================================

        MOV     R0, #Obergrenze         ; R0 = Konstante Obergrenze 
        LDR     R1, =Sieb               ; R1 = Startadresse von Sieb
        MOV     R2, #2                  ; i = 2

        MOV     R6, #0
        STRB    R6, [R1, #0]            ; Sieb[0] = 0
        STRB    R6, [R1, #1]            ; Sieb[1] = 0

        MOV     R6, #1                  ; R6 = 1

For_01

Until_01
        CMP     R2, R0                  ; Vergleiche i mit der Obergrenze
        BGT     endFor_01               ; Abbruch, wenn i > Obergrenze

DoFor_01
        STRB    R6, [R1, R2]            ; Sieb[i] = 1

Step_01
        ADD     R2, R2, #1              ; i++
        B       For_01

endFor_01






; Sieb des Eratosthenes
;====================================================================================

        MOV     R2, #2                  ; p = 2

For_02
        MUL     R4, R2, R2              ; Berechne j = p * p

Until_02
        CMP     R4, R0                  ; Vergleiche j mit der Obergrenze
        BGT     endFor_02               ; Abbruch, wenn j > Obergrenze

DoFor_02

if_01
        LDRB    R6, [R1, R2]            ; Lade Sieb[p] in R6
        CMP     R6, #1                  ; Ist Sieb[p] gleich 1?
        BNE     endIf_01                ; Überspringe den if-Block 

then_01
        MOV     R6, #0

For_03

Until_03
        CMP     R4, R0                  ; Vergleiche j mit der Obergrenze
        BGT     endFor_03               ; Abbruch, wenn j > Obergrenze

DoFor_03
        STRB    R6, [R1, R4]            ; Sieb[j] = 0

Step_03
        ADD     R4, R4, R2              ; j = j + p
        B       For_03

endFor_03

endIf_01

Step_02
        ADD     R2, R2, #1              ; p++
        B       For_02

endFor_02






; Primzahlen speichern
;====================================================================================

        MOV     R2, #2                  ; i = 2
        MOV     R8, #0                  ; Anzahl der Primzahlen = 0
        LDR     R7, =Primzahlen         ; R7 = Startadresse von Primzahlen

For_04

Until_04
        CMP     R2, #Obergrenze         ; Vergleiche i mit der Obergrenze
        BGT     endFor_04               ; Abbruch, wenn i > Obergrenze

DoFor_04

if_02
        LDRB    R6, [R1, R2]            ; Lade Sieb[i] in R6
        CMP     R6, #1                  ; Ist Sieb[i] gleich 1?
        BNE     endIf_02           ; Überspringe den if-Block, wenn Sieb[i] != 1

then_02
        STRH    R2, [R7], #2      ; Speichere i und erhöhe die Adresse um 2 Byte
        ADD     R8, #1                    Erhöhe die Anzahl der Primzahlen um 1

endIf_02

Step_04
        ADD     R2, #1                  ; i++
        B       For_04

endFor_04


Stop
        B       Stop

        END