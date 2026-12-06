
# PrimzahlSieb – Aufgabe 4, Aufgabe 5.i und Aufgabe 6

**Modul:** Grundlagen der Technischen Programmierung (GTP)  
**Hochschule:** HAW Hamburg  
**Autor:** Khaled

---

# Teil 1: Aufgabe 4 – Sieb des Eratosthenes

## 1. Analyse der Aufgabenstellung

Ziel dieser Aufgabe ist die Entwicklung eines Assemblerprogramms, das alle Primzahlen im Zahlenbereich von 2 bis 1000 ermittelt. Dafür wird das Sieb des Eratosthenes verwendet.

Das Verfahren basiert darauf, zunächst alle Zahlen ab 2 als mögliche Primzahlen zu behandeln. Anschließend werden die Vielfachen der betrachteten Zahlen gestrichen. Diese Zahlen können keine Primzahlen sein, da sie durch eine andere Zahl als 1 und sich selbst teilbar sind.

Das Verfahren beginnt mit der Zahl 2. Ihre Vielfachen werden aus dem Zahlenbereich entfernt. Danach wird mit der nächsten noch nicht gestrichenen Zahl fortgefahren. Auf diese Weise werden beispielsweise zuerst die Vielfachen von 2, danach die von 3, 5, 7 und weiteren Primzahlen markiert.

Das Markieren der Vielfachen beginnt jeweils beim Quadrat der betrachteten Zahl. Kleinere Vielfache wurden bereits bei der Bearbeitung ihrer kleineren Primfaktoren berücksichtigt. Dadurch werden unnötige Wiederholungen vermieden.

Der Siebvorgang endet, sobald das Quadrat der aktuell betrachteten Zahl größer als 1000 ist. Die nicht gestrichenen Zahlen im Siebfeld sind anschließend die gesuchten Primzahlen.

Der gesamte Programmablauf besteht aus drei Arbeitsschritten:

- Initialisierung des Siebfeldes
- Ermittlung der Primzahlen durch das Sieb
- Abspeichern der gefundenen Primzahlen in einem separaten Ergebnisfeld

## 2. Programmaufbau und Algorithmus

### 2.1 Hauptprogramm

Das Hauptprogramm steuert den Ablauf und führt die einzelnen Arbeitsschritte in der richtigen Reihenfolge aus.

```text
HAUPTPROGRAMM

    ITS-Board initialisieren

    Siebfeld initialisieren

    Siebverfahren durchführen

    Gefundene Primzahlen im Ergebnisfeld speichern

    Programm anhalten

ENDE
```

### 2.2 Initialisierung des Siebfeldes

Das Siebfeld enthält 1001 Elemente, da der Zahlenbereich von 0 bis einschließlich 1000 reicht.

Zu Beginn werden die Indizes 0 und 1 auf 0 gesetzt, da 0 und 1 keine Primzahlen sind. Anschließend werden die Indizes von 2 bis 1000 auf 1 gesetzt. Damit gelten alle Zahlen ab 2 zunächst als mögliche Primzahlen.

```text
FUNKTION INITIALISIERUNG

    Siebfeld[0] = 0
    Siebfeld[1] = 0

    FÜR i = 2 BIS 1000:

        Siebfeld[i] = 1

    ENDE FÜR

ENDE FUNKTION
```

### 2.3 Funktion Sieb

Die Funktion überprüft das Siebfeld und markiert die Vielfachen der noch nicht gestrichenen Zahlen.

Es werden nur Zahlen bearbeitet, deren Eintrag im Siebfeld noch den Wert 1 besitzt. Das Streichen beginnt jeweils beim Quadrat der betrachteten Zahl. Die weiteren Vielfachen werden durch Addition von p erreicht.

```text
FUNKTION SIEB

    p = 2

    SOLANGE p * p <= 1000:

        WENN Siebfeld[p] = 1:

            j = p * p

            SOLANGE j <= 1000:

                Siebfeld[j] = 0

                j = j + p

            ENDE SOLANGE

        ENDE WENN

        p = p + 1

    ENDE SOLANGE

ENDE FUNKTION
```

Beispiel: Für p = 5 beginnt das Streichen bei 5 × 5 = 25. Danach werden 30, 35, 40, 45 usw. gestrichen. Es wird jeweils p addiert.

### 2.4 Funktion Abspeichern

Nach dem Siebvorgang werden alle nicht gestrichenen Zahlen in das Ergebnisfeld übertragen.

Dazu wird das Siebfeld von Index 2 bis 1000 durchlaufen. Wenn ein Eintrag den Wert 1 besitzt, wird der entsprechende Index im Ergebnisfeld gespeichert. Nach jedem gespeicherten Wert wird der Ergebniszähler erhöht.

```text
FUNKTION ABSPEICHERN

    Ergebniszähler = 0

    FÜR i = 2 BIS 1000:

        WENN Siebfeld[i] = 1:

            Ergebnisfeld[Ergebniszähler] = i

            Ergebniszähler = Ergebniszähler + 1

        ENDE WENN

    ENDE FÜR

ENDE FUNKTION
```

Der Ergebniszähler gibt an, wie viele Primzahlen gefunden und gespeichert wurden.

## 3. Verwendete Speicherfelder

Für die Umsetzung des Algorithmus werden zwei Speicherfelder verwendet.

### 3.1 Siebfeld

Das Siebfeld enthält 1001 Elemente und bildet den Zahlenbereich von 0 bis 1000 ab. Der Index eines Elements entspricht direkt der zugehörigen Zahl.

Jedes Element wird als Byte (8 Bit) gespeichert.

- Wert 0: Die Zahl ist keine Primzahl beziehungsweise wurde gestrichen.
- Wert 1: Die Zahl ist eine mögliche Primzahl beziehungsweise nach Abschluss des Siebvorgangs eine Primzahl.

Die Indizes 0 und 1 werden von Anfang an auf 0 gesetzt.

### 3.2 Ergebnisfeld

Das Ergebnisfeld speichert die tatsächlich gefundenen Primzahlen. Dafür werden 16-Bit-Wörter (Halfwords) verwendet. Ein Halfword besteht aus 2 Byte.

Da der größte mögliche gespeicherte Wert 1000 ist, reicht ein Byte nicht aus. Mit 8 Bit können unsigned nur Werte von 0 bis 255 dargestellt werden. Mit 16 Bit können Werte bis 65535 dargestellt werden.

Zwischen 2 und 1000 gibt es insgesamt 168 Primzahlen. Dafür werden tatsächlich 168 Halfwords beziehungsweise 336 Byte benötigt.

### 3.3 Grafische Darstellung des Siebfeldes

Jeder Index des Siebfeldes entspricht direkt einer Zahl.

**Beispiel nach der Initialisierung:**

| Index | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Wert | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

**Beispiel nach dem Siebvorgang:**

| Index | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Wert | 0 | 0 | 1 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 |

Dabei bedeutet:

- 1: Die Zahl ist eine Primzahl.
- 0: Die Zahl ist keine Primzahl.

### 3.4 Grafische Darstellung des Ergebnisfeldes

Im Ergebnisfeld werden nur die Zahlen gespeichert, deren entsprechender Eintrag im Siebfeld nach dem Siebvorgang noch den Wert 1 besitzt.

```text
Ergebnisfeld (16-Bit-Wörter)

Index 0   ->  2
Index 1   ->  3
Index 2   ->  5
Index 3   ->  7
Index 4   ->  11
Index 5   ->  13
Index 6   ->  17
Index 7   ->  19
   ...
Index 167 ->  997
```

Der Ergebniszähler hat nach erfolgreicher Ausführung den Wert 168.

### 3.5 Speicherbedarf

| Speicherfeld | Elemente | Elementgröße | Gesamtgröße |
|---|---:|---:|---:|
| Siebfeld | 1001 | 1 Byte | 1001 Byte |
| Ergebnisfeld (tatsächlich verwendet) | 168 | 2 Byte | 336 Byte |
| **Gesamter Nutzdatenbedarf** | | | **1337 Byte** |

Der angegebene Speicherbedarf bezieht sich auf die tatsächlich verwendeten Nutzdaten. Die konkrete Assemblerimplementierung reserviert für das Ergebnisfeld mehr Speicher, siehe Teil 3.

## 4. Erwartetes Ergebnis

Nach der vollständigen Ausführung des Algorithmus enthält das Ergebnisfeld alle Primzahlen zwischen 2 und 1000.

- Anzahl der gefundenen Primzahlen: 168
- Erste Primzahl: 2
- Letzte Primzahl: 997

## 5. Ergebnis und Abschluss

In Aufgabe 4 wurden die Funktionsweise des Siebs des Eratosthenes, der geplante Programmablauf und die benötigten Speicherfelder erarbeitet. Die drei Arbeitsschritte Initialisierung, Siebvorgang und Abspeichern wurden zunächst durch Pseudocode beschrieben.

Die konkrete Umsetzung in Assembler und die Verwendung der Kontrollstrukturen wurden in den folgenden Aufgaben weitergeführt.

---

# Teil 2: Aufgabe 5.i – Effektive Nutzung von Kontrollstrukturen II

## 6. Ziel der Aufgabe

Das Ziel dieser Aufgabe ist die Umsetzung des Siebverfahrens des Eratosthenes in ARM-Assembler.

Mit diesem Algorithmus werden alle Primzahlen im Zahlenbereich von 2 bis 1000 ermittelt. Der Schwerpunkt liegt auf der Umsetzung der Kontrollstrukturen, insbesondere der äußeren und inneren Schleife, den Vergleichsfunktionen und den Sprungbefehlen.

Die Initialisierung setzt die Werte des Siebfeldes. Anschließend werden die Vielfachen der zusammengesetzten Zahlen gestrichen.

## 7. Aufbau des Siebfeldes

Für das Sieb wird ein Feld mit 1001 Byte angelegt. Jeder Index entspricht direkt der Zahl, deren Primzahleigenschaft gespeichert wird.

```asm
Sieb SPACE 1001
```

Beispiele:

- Index 0: Information über die Zahl 0
- Index 1: Information über die Zahl 1
- Index 2: Information über die Zahl 2
- Index 1000: Information über die Zahl 1000

Die Werte im Siebfeld haben folgende Bedeutung:

| Wert | Bedeutung |
|---|---|
| 0 | Keine Primzahl beziehungsweise gestrichen |
| 1 | Möglicher Primzahlkandidat |

Die Indizes 0 und 1 werden auf 0 gesetzt. Die Indizes 2 bis 1000 werden auf 1 gesetzt.

## 8. Verwendete Register

Die folgende Tabelle beschreibt die Registerbelegung des in Aufgabe 5 und 6 verwendeten Gesamtprogramms. Einige Register werden im Laufe des Programms für unterschiedliche Aufgaben verwendet.

| Register | Funktion |
|---|---|
| R0 | Obergrenze des Zahlenbereichs (1000) |
| R1 | Startadresse des Siebfeldes `Sieb` |
| R2 | Laufvariable: zunächst Index, danach Primzahlkandidat p |
| R3 | Im vorliegenden Programm nicht als Arbeitsregister verwendet |
| R4 | Aktuelles Vielfaches j beziehungsweise Berechnung von p × p |
| R5 | Im vorliegenden Programm nicht als Arbeitsregister verwendet |
| R6 | Hilfsregister für den gelesenen Siebwert sowie für die Werte 0 und 1 |
| R7 | Wird in Aufgabe 6 als aktuelle Speicheradresse im Feld `Primzahlen` verwendet |
| R8 | Wird in Aufgabe 6 als Zähler der gespeicherten Primzahlen verwendet |

## 9. Initialisierung des Siebfeldes

Zunächst werden die Startwerte und die Speicheradresse des Siebfeldes geladen.

```asm
MOV     R0, #Obergrenze
LDR     R1, =Sieb
MOV     R2, #2

MOV     R6, #0
STRB    R6, [R1, #0]
STRB    R6, [R1, #1]

MOV     R6, #1
```

**Beschreibung:**

1. `MOV R0, #Obergrenze`: Die Obergrenze 1000 wird in R0 geladen.
2. `LDR R1, =Sieb`: Die Startadresse des Siebfeldes wird in R1 geladen.
3. `MOV R2, #2`: Der Laufindex beginnt bei 2.
4. `MOV R6, #0`: Der Wert 0 wird in R6 geladen.
5. `STRB R6, [R1, #0]` und `STRB R6, [R1, #1]`: Die Einträge für 0 und 1 werden auf 0 gesetzt.
6. `MOV R6, #1`: R6 erhält den Wert 1, der anschließend für die Initialisierung der übrigen Einträge verwendet wird.

Die Initialisierung von Index 2 bis 1000 erfolgt mit der ersten Schleife.

```asm
For_01
Until_01
        CMP     R2, R0
        BGT     endFor_01

DoFor_01
        STRB    R6, [R1, R2]

Step_01
        ADD     R2, R2, #1
        B       For_01

endFor_01
```

**Beschreibung:**

1. `CMP R2, R0`: Der aktuelle Index wird mit der Obergrenze verglichen.
2. `BGT endFor_01`: Wenn R2 größer als 1000 ist, wird die Schleife beendet.
3. `STRB R6, [R1, R2]`: Der Wert 1 wird an der Position des aktuellen Indexes im Siebfeld gespeichert.
4. `ADD R2, R2, #1`: Der Index wird um 1 erhöht.
5. `B For_01`: Das Programm springt zum Anfang der Schleife zurück.

Nach der Schleife enthalten die Indizes 2 bis 1000 den Wert 1. Die Indizes 0 und 1 enthalten weiterhin den Wert 0.

## 10. Siebverfahren – äußere Schleife

Nach der Initialisierung wird R2 wieder auf 2 gesetzt. R2 dient nun als aktueller Primzahlkandidat p.

```asm
MOV     R2, #2

For_02
        MUL     R4, R2, R2

Until_02
        CMP     R4, R0
        BGT     endFor_02
```

**Beschreibung:**

1. `MOV R2, #2`: Der erste Primzahlkandidat ist 2.
2. `MUL R4, R2, R2`: Das Quadrat des aktuellen Kandidaten wird berechnet und in R4 gespeichert.
3. `CMP R4, R0`: Das Quadrat wird mit der Obergrenze 1000 verglichen.
4. `BGT endFor_02`: Wenn p × p größer als 1000 ist, wird die äußere Schleife beendet.

Es reicht aus, Kandidaten bis zur Quadratwurzel von 1000 zu berücksichtigen. Da die Quadratwurzel von 1000 ungefähr 31,62 beträgt, liegt der letzte zu bearbeitende ganzzahlige Kandidat bei 31.

## 11. Siebverfahren – Fallunterscheidung und innere Schleife

Bevor die Vielfachen gestrichen werden, wird geprüft, ob der aktuelle Kandidat im Siebfeld noch den Wert 1 besitzt.

```asm
DoFor_02
if_01
        LDRB    R6, [R1, R2]
        CMP     R6, #1
        BNE     endIf_01
```

**Beschreibung:**

1. `LDRB R6, [R1, R2]`: Der Wert des aktuellen Kandidaten wird aus dem Siebfeld gelesen.
2. `CMP R6, #1`: Es wird geprüft, ob der Eintrag noch den Wert 1 besitzt.
3. `BNE endIf_01`: Wenn der Wert nicht 1 ist, wird die innere Schleife übersprungen.

Wenn der Eintrag 1 ist, wird der Kandidat weiterbearbeitet. Das Streichen beginnt bei p × p.

```asm
then_01
        MOV     R6, #0

For_03
Until_03
        CMP     R4, R0
        BGT     endFor_03

DoFor_03
        STRB    R6, [R1, R4]

Step_03
        ADD     R4, R4, R2
        B       For_03

endFor_03
endIf_01
```

**Beschreibung:**

1. `MOV R6, #0`: R6 erhält den Wert 0. Dieser Wert wird zum Streichen verwendet.
2. `CMP R4, R0`: Das aktuelle Vielfache wird mit 1000 verglichen.
3. `BGT endFor_03`: Wenn das Vielfache größer als 1000 ist, wird die innere Schleife beendet.
4. `STRB R6, [R1, R4]`: Der Wert 0 wird an der Position des aktuellen Vielfachen im Siebfeld gespeichert.
5. `ADD R4, R4, R2`: Das nächste Vielfache wird durch Addition des Primzahlkandidaten berechnet.
6. `B For_03`: Die innere Schleife wird erneut ausgeführt.

**Beispiel für p = 5:**

- Start: p × p = 5 × 5 = 25
- Danach: 25 + 5 = 30
- Danach: 30 + 5 = 35
- Danach: 35 + 5 = 40

Die entsprechenden Einträge werden im Siebfeld auf 0 gesetzt.

Nach der inneren Schleife wird der nächste Kandidat bearbeitet:

```asm
Step_02
        ADD     R2, R2, #1
        B       For_02

endFor_02
```

R2 wird um 1 erhöht. Anschließend springt das Programm zum Anfang der äußeren Schleife zurück. Sobald p × p größer als 1000 ist, wird die äußere Schleife beendet.

## 12. Verwendete Sprungbefehle und Kontrollstrukturen

| Befehl | Bedeutung | Verwendung |
|---|---|---|
| `CMP` | Compare | Vergleich zweier Werte |
| `BGT` | Branch if Greater Than | Sprung, wenn der erste verglichene Wert größer ist |
| `BNE` | Branch if Not Equal | Sprung, wenn zwei Werte ungleich sind |
| `B` | Unbedingter Sprung | Rücksprung zum Anfang einer Schleife |

**Verwendete Sprunglabels:**

| Label | Funktion |
|---|---|
| `For_01` | Beginn der Initialisierungsschleife |
| `Until_01` | Prüfung der Obergrenze bei der Initialisierung |
| `DoFor_01` | Speichern des Wertes 1 im Siebfeld |
| `Step_01` | Erhöhung des Initialisierungsindexes |
| `endFor_01` | Ende der Initialisierungsschleife |
| `For_02` | Beginn der äußeren Siebschleife |
| `Until_02` | Prüfung, ob p × p die Obergrenze überschreitet |
| `if_01` | Prüfung, ob der aktuelle Kandidat noch den Wert 1 besitzt |
| `then_01` | Beginn des Streichvorgangs |
| `For_03` | Beginn der inneren Schleife zum Streichen der Vielfachen |
| `Until_03` | Prüfung der Obergrenze für das aktuelle Vielfache |
| `DoFor_03` | Streichen des aktuellen Vielfachen |
| `Step_03` | Berechnung des nächsten Vielfachen |
| `endFor_03` | Ende der inneren Schleife |
| `endIf_01` | Ende der Fallunterscheidung |
| `Step_02` | Erhöhung des Primzahlkandidaten |
| `endFor_02` | Ende der äußeren Siebschleife |

## 13. Ergebnis und Abschluss

Nach dem Durchlaufen des Siebverfahrens enthält das Siebfeld die Information über die Primzahlen zwischen 2 und 1000.

- Ein Wert von 1 bedeutet, dass die entsprechende Zahl eine Primzahl ist.
- Ein Wert von 0 bedeutet, dass die entsprechende Zahl keine Primzahl ist und gestrichen wurde.

In Aufgabe 5.i liegt der Schwerpunkt auf der Initialisierung und dem Siebvorgang. Das Abspeichern der gefundenen Primzahlen in einem separaten Ergebnisfeld wird in Aufgabe 6 ergänzt.

## 14. Offene Aufgaben und Schwierigkeiten

In dieser Aufgabe wurden die Initialisierung des Siebfeldes und das Siebverfahren in Assembler umgesetzt. Dabei wurden die äußere und innere Schleife sowie die Fallunterscheidung mit Sprungbefehlen realisiert.

Die Register R0 bis R6 werden für die Initialisierung und das Siebverfahren verwendet. Die Register R7 und R8 kommen im nächsten Arbeitsschritt zum Speichern und Zählen der gefundenen Primzahlen hinzu.

---

# Teil 3: Aufgabe 6 – Abspeichern der Primzahlen

## 15. Ziel der Aufgabe

In Aufgabe 6 wird das bereits in Aufgabe 4 und 5 entwickelte Siebprogramm um den letzten Arbeitsschritt ergänzt. Nach dem Siebvorgang sollen alle gefundenen Primzahlen aus dem Siebfeld in einem eigenen Speicherbereich gespeichert werden.

Dafür werden zwei Speicherfelder verwendet:

- `Sieb`: Enthält für jede Zahl von 0 bis 1000 einen Wert von 0 oder 1.
- `Primzahlen`: Enthält die tatsächlichen Werte der gefundenen Primzahlen.

Nach dem Siebvorgang werden alle Indizes von 2 bis 1000 überprüft. Wenn der entsprechende Eintrag im Siebfeld den Wert 1 besitzt, wird der Index als Primzahl in das Feld `Primzahlen` kopiert.

## 16. Speicherbereiche

Die Speicherbereiche sind im Assemblerprogramm folgendermaßen definiert:

```asm
AREA SiebData, DATA, READWRITE

Sieb            SPACE 1001
                ALIGN 2
Primzahlen      SPACE 500 * 2

Obergrenze      EQU 1000
```

### 16.1 Sieb

Für `Sieb` werden 1001 Byte reserviert. Jeder Index entspricht direkt einer Zahl im Bereich von 0 bis 1000. Ein Element benötigt ein Byte.

- Wert 0: Die Zahl ist keine Primzahl beziehungsweise wurde gestrichen.
- Wert 1: Die Zahl ist nach dem Siebvorgang eine Primzahl.

### 16.2 Primzahlen

Für `Primzahlen` werden 500 Halfwords reserviert. Ein Halfword besteht aus 2 Byte beziehungsweise 16 Bit. Damit beträgt die reservierte Größe 500 × 2 = 1000 Byte.

Die Zahlen werden als tatsächliche Zahlenwerte gespeichert, nicht als 0 oder 1. Da der größte mögliche Wert 1000 ist, reicht ein Byte nicht aus: Mit 8 Bit können unsigned nur Werte von 0 bis 255 dargestellt werden. Deshalb werden die Primzahlen mit 16 Bit gespeichert.

Zwischen 2 und 1000 gibt es 168 Primzahlen. Tatsächlich werden somit 168 × 2 = 336 Byte verwendet. Der Speicherbereich ist trotzdem für bis zu 500 Werte reserviert.

## 17. Register für das Abspeichern

Für das Abspeichern kommen zusätzlich die Register R7 und R8 zum Einsatz. Die vollständige Registerbelegung des Programms lautet:

| Register | Funktion |
|---|---|
| R0 | Obergrenze des Zahlenbereichs (1000) |
| R1 | Startadresse des Siebfeldes `Sieb` |
| R2 | Aktueller Index beziehungsweise Primzahlkandidat p |
| R3 | Im aktuellen Programm nicht als Arbeitsregister verwendet |
| R4 | Aktuelles Vielfaches j beziehungsweise Berechnung von p × p |
| R5 | Im aktuellen Programm nicht als Arbeitsregister verwendet |
| R6 | Hilfsregister für den gelesenen Siebwert beziehungsweise den Wert 0 oder 1 |
| R7 | Aktuelle Speicheradresse im Feld `Primzahlen` |
| R8 | Zähler der gespeicherten Primzahlen |

## 18. Ablauf der Speicherfunktion

Nach Abschluss des Siebvorgangs wird das Feld `Primzahlen` vorbereitet:

```asm
MOV     R2, #2
MOV     R8, #0
LDR     R7, =Primzahlen
```

- `MOV R2, #2`: Die Überprüfung beginnt beim Index 2.
- `MOV R8, #0`: Der Primzahlenzähler wird auf 0 gesetzt.
- `LDR R7, =Primzahlen`: Die Startadresse des Ergebnisfeldes wird in R7 geladen.

Anschließend wird das Siebfeld von Index 2 bis 1000 durchlaufen.

```asm
For_04
Until_04
        CMP     R2, #Obergrenze
        BGT     endFor_04

DoFor_04
if_02
        LDRB    R6, [R1, R2]
        CMP     R6, #1
        BNE     endIf_02

then_02
        STRH    R2, [R7], #2
        ADD     R8, #1

endIf_02
Step_04
        ADD     R2, #1
        B       For_04

endFor_04
```

### 18.1 Eintrag im Siebfeld überprüfen

```asm
LDRB    R6, [R1, R2]
CMP     R6, #1
BNE     endIf_02
```

`LDRB` liest ein Byte aus dem Siebfeld. Die Speicheradresse wird aus der Startadresse in R1 und dem aktuellen Index in R2 gebildet. Der gelesene Wert wird in R6 gespeichert.

Mit `CMP R6, #1` wird geprüft, ob der Eintrag den Wert 1 besitzt.

- Wenn R6 gleich 1 ist, wird der IF-Block ausgeführt und die Zahl gespeichert.
- Wenn R6 ungleich 1 ist, springt `BNE endIf_02` zum Ende der Fallunterscheidung. Die Zahl wird nicht gespeichert.

### 18.2 Primzahl speichern

```asm
STRH    R2, [R7], #2
ADD     R8, #1
```

`STRH` bedeutet „Store Register Halfword“. Der aktuelle Zahlenwert aus R2 wird mit 16 Bit beziehungsweise 2 Byte an der Speicheradresse gespeichert, auf die R7 zeigt.

Durch das Post-Indexing `[R7], #2` wird R7 nach dem Speichern automatisch um 2 Byte erhöht. Dadurch zeigt R7 auf den nächsten freien Speicherplatz.

Anschließend wird R8 um 1 erhöht. R8 zählt die Anzahl der gefundenen und gespeicherten Primzahlen. Der Zähler wird nur erhöht, wenn tatsächlich ein Eintrag mit dem Wert 1 gefunden und gespeichert wurde.

### 18.3 Nächsten Index überprüfen

```asm
Step_04
        ADD     R2, #1
        B       For_04
```

Nach der Prüfung wird R2 um 1 erhöht. Mit dem unbedingten Sprung `B For_04` beginnt der nächste Schleifendurchlauf.

Sobald R2 größer als 1000 ist, wird die Schleife über `BGT endFor_04` beendet.

## 19. Kontrollstrukturen und verwendete Sprunglabels

| Label | Funktion |
|---|---|
| `For_04` | Beginn der Schleife zum Durchlaufen des Siebfeldes |
| `Until_04` | Prüfung der Obergrenze |
| `DoFor_04` | Ausführung des Schleifeninhalts |
| `if_02` | Beginn der Fallunterscheidung für den Siebwert |
| `then_02` | Speichern einer gefundenen Primzahl |
| `endIf_02` | Ende der Fallunterscheidung |
| `Step_04` | Erhöhung des Indexes für den nächsten Durchlauf |
| `endFor_04` | Ende der Speicher-Schleife |
| `Stop` | Endlosschleife nach Abschluss des Programms |

## 20. Erwartetes Ergebnis und Speicherbedarf

Nach erfolgreicher Ausführung enthält das Feld `Primzahlen` alle Primzahlen von 2 bis 1000 in aufsteigender Reihenfolge.

- Anzahl der Primzahlen: 168
- Erste Primzahl: 2
- Letzte Primzahl: 997
- Größe pro gespeicherter Primzahl: 2 Byte
- Tatsächlich verwendeter Speicher: 168 × 2 = 336 Byte
- Reservierter Speicher für `Primzahlen`: 500 × 2 = 1000 Byte

Der Registerwert R8 soll nach der Speicher-Schleife 168 betragen.

## 21. Überprüfung im Debugger

Die Ergebnisse können im Debugger überprüft werden:

1. Nach dem Ende der Speicher-Schleife den Wert von R8 kontrollieren. Erwartet wird R8 = 168.
2. Den Inhalt des Feldes `Primzahlen` im Memory Inspector beziehungsweise Watch-Fenster untersuchen.
3. Da jede Primzahl als 16-Bit-Wert gespeichert wird, kann im Watch-Fenster folgender Ausdruck verwendet werden:

```c
*((uint16_t *)&Primzahlen)@200
```

Die ersten 168 Einträge enthalten die berechneten Primzahlen. Die restlichen reservierten Einträge werden für dieses Ergebnis nicht benötigt.

## 22. Ergebnis und Abschluss

Mit Aufgabe 6 wird das Programm um das Abspeichern der gefundenen Primzahlen ergänzt. Dazu wird das Siebfeld nach dem Siebvorgang von Index 2 bis 1000 durchlaufen. Alle Einträge mit dem Wert 1 werden als 16-Bit-Werte in das separate Feld `Primzahlen` übertragen.

R7 zeigt dabei auf die aktuelle Speicherposition im Ergebnisfeld und wird nach jedem Speichervorgang um 2 Byte erhöht. R8 zählt die gespeicherten Primzahlen.

Das erwartete Ergebnis sind 168 Primzahlen. Die erste Primzahl ist 2 und die letzte Primzahl ist 997. Für die 168 gespeicherten Werte werden 336 Byte benötigt. Im Programm sind dafür 1000 Byte reserviert.

## 23. Überprüfung und offene Punkte

Für die vollständige Überprüfung werden die Ausführung auf dem ITS-Board und das Ergebnis im Debugger kontrolliert.

Dabei sind insbesondere folgende Punkte zu überprüfen:

- R8 hat nach der Speicher-Schleife den Wert 168.
- Der erste Eintrag im Feld `Primzahlen` ist 2.
- Der letzte gespeicherte Primzahlwert ist 997.
- Die gespeicherten Werte liegen im Ergebnisfeld als 16-Bit-Werte vor.

Die erwarteten Werte beschreiben das korrekte Ergebnis des Algorithmus. Sie gelten erst dann als praktisch verifiziert, wenn sie im Debugger kontrolliert wurden.
