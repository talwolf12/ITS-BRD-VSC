# GT Praktikum – Stoppuhr
## Woche 1: Test von Tastern, LEDs und TFT-Display

### 1. Ziel der Aufgabe

In der ersten Woche werden die grundlegenden Hardwarefunktionen des ITS-Boards getestet.

Dazu gehören:
- Einlesen der Taster S0 bis S7.
- Ansteuerung der LEDs D8 bis D15.
- Initialisierung und Verwendung des TFT-Displays.
- Aufteilung des Programms in kleine Unterprogramme.

### 2. Anforderungen

Das Programm soll folgende Anforderungen erfüllen:

1. Das ITS-Board und das Display müssen initialisiert werden.
2. Auf dem Display soll ein Testtext angezeigt werden.
3. Die Zustände der Taster S0 bis S7 müssen regelmäßig eingelesen werden.
4. Die LEDs D8 bis D15 sollen entsprechend den Tasterzuständen gesteuert werden.
5. Das Programm soll dauerhaft in einer Schleife laufen.
6. Der Programmcode soll übersichtlich dokumentiert und in Unterprogramme aufgeteilt sein.

### 3. Hardware und Register

| Register | Funktion |
|---|---|
| `GPIO_F_PIN` | Tasterzustände einlesen |
| `GPIO_D_SET` | LEDs einschalten |
| `GPIO_D_CLR` | LEDs ausschalten |

#### Taster S0 bis S7

Die Taster werden über die unteren acht Bits von `GPIO_F_PIN` eingelesen.

- `0` = Taster gedrückt
- `1` = Taster nicht gedrückt

Die Taster arbeiten mit Active-Low-Logik.

#### LEDs D8 bis D15

Die LEDs werden über `GPIO_D_SET` und `GPIO_D_CLR` gesteuert.

| LED | Zugehöriges Bit |
|---|---:|
| D8 | 0 |
| D9 | 1 |
| D10 | 2 |
| D11 | 3 |
| D12 | 4 |
| D13 | 5 |
| D14 | 6 |
| D15 | 7 |

- `GPIO_D_SET`: Ein gesetztes Bit schaltet die entsprechende LED ein.
- `GPIO_D_CLR`: Ein gesetztes Bit schaltet die entsprechende LED aus.
- Ein Bit mit dem Wert `0` verändert die entsprechende LED nicht.

### 4. Zentrale Funktionen und Unterprogramme

#### 4.1 Hardware initialisieren – `main`

Das Hauptprogramm übernimmt die Initialisierung des ITS-Boards und des Displays.

Verwendete Funktionen:

- `initITSboard`: Initialisiert das ITS-Board.
- `GUI_init`: Initialisiert die grafische Oberfläche mit der festgelegten Helligkeit.
- `lcdSetFont`: Legt die Schriftgröße fest.
- `lcdGotoXY`: Positioniert den Textcursor.
- `lcdPrintS`: Gibt einen Text auf dem Display aus.

#### 4.2 Taster einlesen – `ReadButtons`

**Aufgabe:** Den Zustand der acht Taster S0 bis S7 auslesen.

Ablauf:
1. Adresse von `GPIO_F_PIN` laden.
2. Den Registerinhalt mit `LDRH` auslesen.
3. Mit `AND` und `0xFF` nur die unteren acht Bits behalten.
4. Den Tasterzustand in R0 zurückgeben.

**Rückgabewert:** R0 enthält den Zustand der Taster.

#### 4.3 LEDs aktualisieren – `UpdateLEDs`

**Aufgabe:** Die LEDs D8 bis D15 entsprechend den Tasterzuständen steuern.

Ablauf:
1. Den Tasterzustand aus R0 nach R2 kopieren.
2. Die unteren acht Bits behalten.
3. Mit `GPIO_D_CLR` die LEDs ausschalten, deren Tasterbits auf `1` stehen.
4. Mit `MVN` die Tasterbits invertieren.
5. Erneut nur die unteren acht Bits behalten.
6. Mit `GPIO_D_SET` die LEDs einschalten, deren invertierte Bits auf `1` stehen.

Dadurch gilt:

- Taster gedrückt (`0`) → LED eingeschaltet.
- Taster nicht gedrückt (`1`) → LED ausgeschaltet.

### 5. Programmablauf

Das Hauptprogramm arbeitet nach der Initialisierung in einer Endlosschleife (`superloop`).

Der Ablauf:

1. `ReadButtons` wird aufgerufen.
2. Die Tasterzustände werden eingelesen.
3. `UpdateLEDs` wird aufgerufen.
4. Die LEDs werden entsprechend den Tasterzuständen aktualisiert.
5. Mit `B superloop` beginnt der Ablauf erneut.

### 6. Verwendete Assemblerbefehle

| Befehl | Bedeutung |
|---|---|
| `LDR` | Lädt einen Wert oder eine Adresse. |
| `LDRH` | Liest 16 Bit aus dem Speicher. |
| `STRH` | Schreibt 16 Bit in den Speicher. |
| `MOV` | Kopiert einen Wert in ein Register. |
| `AND` | Verknüpft Bits und kann Bits maskieren. |
| `MVN` | Invertiert alle Bits. |
| `BL` | Ruft ein Unterprogramm auf und speichert die Rücksprungadresse in LR. |
| `BX LR` | Kehrt zur gespeicherten Rücksprungadresse zurück. |
| `B` | Springt zu einer Sprungmarke. |

### 7. Test und Ergebnis

Das Programm wurde auf dem ITS-Board ausgeführt.

Folgende Funktionen wurden getestet:

- Initialisierung des Boards.
- Anzeige des Textes „Taster und LED Test“ auf dem Display.
- Einlesen der Taster S0 bis S7.
- Steuerung der LEDs D8 bis D15.
- Gleichzeitige Betätigung mehrerer Taster.
- Dauerhafte Aktualisierung innerhalb der Endlosschleife.

**Ergebnis:** Die grundlegenden Funktionen für Taster, LEDs und Display wurden erfolgreich getestet.

### 8. Ausblick auf Woche 2

In der zweiten Woche wird das Projekt erweitert.

Geplant sind:
- Implementierung eines endlichen Zustandsautomaten (FSM).
- Entwicklung der Zeitmessung.
- Aufteilung der weiteren Funktionen in geeignete Unterprogramme.
