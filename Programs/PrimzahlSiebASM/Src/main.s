
; ==========================================
; INITIALISIERUNGSSCHLEIFE (1)
; Indizes 0 bis 1000 auf 0 setzen
; ==========================================

MOV R0, #0              ; R0 = 0: Startindex
MOV R3, #0              ; R3 = 0: Wert, der gespeichert werden soll

until_01                ; Anfang der ersten Initialisierungsschleife

ADD R4, R2, R0          ; Adresse von Siebfeld[R0] berechnen
STRB R3, [R4]           ; Wert 0 im aktuellen Element speichern

ADD R0, R0, #1          ; Zum nächsten Index wechseln
CMP R0, #1000           ; Prüfen, ob R0 größer als 1000 ist
BGT enddo_init_0        ; Wenn R0 > 1000, Schleife beenden
B until_01              ; Sonst zum Anfang zurückspringen

enddo_init_0            ; Ende der ersten Initialisierungsschleife


; ==========================================
; INITIALISIERUNGSSCHLEIFE (2)
; Indizes 2 bis 1000 auf 1 setzen
; ==========================================

MOV R0, #2              ; R0 = 2: Startindex
MOV R3, #1              ; R3 = 1: Wert, der gespeichert werden soll

until_init_1            ; Anfang der zweiten Initialisierungsschleife

ADD R4, R2, R0          ; Adresse von Siebfeld[R0] berechnen
STRB R3, [R4]           ; Wert 1 im aktuellen Element speichern

ADD R0, R0, #1          ; Zum nächsten Index wechseln
CMP R0, #1000           ; Prüfen, ob R0 größer als 1000 ist
BGT enddo_init_1        ; Wenn R0 > 1000, Schleife beenden
B until_init_1          ; Sonst zum Anfang zurückspringen

enddo_init_1            ; Ende der zweiten Initialisierungsschleife


; ==========================================
; ÄUSSERE SCHLEIFE (1)
; Kandidaten von 2 bis 31 überprüfen
; ==========================================

MOV R0, #2              ; R0 = 2: erster Primzahl-Kandidat p

for_01                  ; Anfang der äußeren Schleife

ADD R4, R2, R0          ; Adresse von Siebfeld[p] berechnen
LDRB R3, [R4]            ; Wert von Siebfeld[p] in R3 laden

CMP R3, #0              ; Prüfen, ob der Kandidat bereits gestrichen wurde
BEQ step_01             ; Wenn R3 = 0, zum nächsten Kandidaten springen

MUL R1, R0, R0          ; R1 = p * p: erstes Vielfaches berechnen


; ==========================================
; INNERE SCHLEIFE (2)
; Vielfache von p ab p*p auf 0 setzen
; ==========================================

for_02                  ; Anfang der inneren Schleife

ADD R4, R2, R1          ; Adresse von Siebfeld[m] berechnen
MOV R3, #0              ; R3 = 0: Wert zum Streichen vorbereiten
STRB R3, [R4]           ; Siebfeld[m] auf 0 setzen

ADD R1, R1, R0          ; Nächstes Vielfaches berechnen: m = m + p

CMP R1, #1000           ; Prüfen, ob das nächste Vielfache größer als 1000 ist
BGT enddo_02            ; Wenn R1 > 1000, innere Schleife verlassen

B for_02                ; Sonst innere Schleife wiederholen

enddo_02                ; Ende der inneren Schleife


; ==========================================
; NÄCHSTEN PRIMZAHLKANDIDAT ÜBERPRÜFEN
; ==========================================

step_01

ADD R0, R0, #1          ; Nächsten Kandidaten auswählen

CMP R0, #31             ; Prüfen, ob R0 größer als 31 ist
BGT enddo_01            ; Wenn R0 > 31, äußere Schleife beenden

B for_01                ; Sonst äußere Schleife wiederholen

enddo_01                ; Ende der äußeren Schleife
