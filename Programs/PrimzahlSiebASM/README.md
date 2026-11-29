# PrimzahlSieb – Aufgabe 4 und Aufgabe 5.i

**Modul:** Grundlagen der Technischen Programmierung (GTP)  
**Hochschule:** HAW Hamburg  
**Autor:** Khaled

---

# Teil 1: Aufgabe 4 – Sieb des Eratosthenes

## 1. Analyse der Aufgabenstellung

Ziel dieser Aufgabe ist die Entwicklung eines Assemblerprogramms, das alle Primzahlen im Zahlenbereich von 2 bis 1000 ermittelt. Dafür wird das Sieb des Eratosthenes verwendet.

Das Verfahren basiert darauf, zunächst alle Zahlen des betrachteten Bereichs als mögliche Primzahlen zu behandeln. Anschließend werden die Vielfachen der bereits ermittelten Primzahlen gestrichen. Diese Zahlen können keine Primzahlen sein, da sie durch eine andere Zahl als 1 und sich selbst teilbar sind.

Das Verfahren beginnt mit der Zahl 2. Ihre Vielfachen werden aus dem Zahlenbereich entfernt. Danach wird mit der nächsten noch nicht gestrichenen Zahl fortgefahren. Auf diese Weise werden beispielsweise zuerst die Vielfachen von 2, danach die von 3, 5, 7 und weiteren Primzahlen markiert.

Das Markieren der Vielfachen beginnt jeweils beim Quadrat der betrachteten Zahl. Kleinere Vielfache wurden bereits bei der Bearbeitung ihrer kleineren Primfaktoren berücksichtigt. Dadurch werden unnötige Wiederholungen vermieden.

Das Verfahren endet, sobald das Quadrat der aktuell betrachteten Zahl größer als 1000 ist. Die nicht gestrichenen Zahlen im Siebfeld sind anschließend die gesuchten Primzahlen.

Das Programm wird in folgende Teilfunktionen aufgeteilt:

- Initialisierung des Siebfeldes
- Ermittlung der Primzahlen durch das Sieb
- Abspeichern der gefundenen Primzahlen in einem separaten Ergebnisfeld

## 2. Programmaufbau und Algorithmus

Das Programm wird in mehrere Funktionen unterteilt. Dadurch können die einzelnen Arbeitsschritte getrennt bearbeitet werden.

### 2.1 Hauptprogramm

Das Hauptprogramm steuert den Ablauf und ruft die benötigten Funktionen in der richtigen Reihenfolge auf.

```text
HAUPTPROGRAMM

    Initialisierung des Siebfeldes

    Funktion Sieb aufrufen

    Funktion Abspeichern aufrufen

ENDE
```

### 2.2 Initialisierung des Siebfeldes

Zu Beginn werden alle 1001 Elemente des Siebfeldes (Index 0 bis 1000) auf 0 gesetzt.

Anschließend werden die Elemente von Index 2 bis 1000 auf 1 gesetzt. Dadurch gelten alle Zahlen ab 2 zunächst als mögliche Primzahlen.

Die Indizes 0 und 1 bleiben auf 0, da diese keine Primzahlen sind.

```text
FUNKTION INITIALISIERUNG

    FÜR i = 0 BIS 1000:

        Siebfeld[i] = 0

    ENDE FÜR

    FÜR i = 2 BIS 1000:

        Siebfeld[i] = 1

    ENDE FÜR

ENDE FUNKTION
```

### 2.3 Funktion Sieb

Die Funktion überprüft das Siebfeld und markiert die Vielfachen der noch nicht gestrichenen Zahlen.

Es werden nur Zahlen bearbeitet, deren Eintrag im Siebfeld noch den Wert 1 besitzt.

Das Streichen beginnt jeweils beim Quadrat der betrachteten Zahl. Die weiteren Vielfachen werden durch Addition von p erreicht.

Der Vorgang endet, sobald p * p größer als 1000 ist. Dadurch müssen nur Zahlen bis zur Quadratwurzel der Obergrenze als mögliche Primfaktoren überprüft werden.

```text
FUNKTION SIEB

    p = 2

    SOLANGE p * p <= 1000:

        WENN Siebfeld[p] = 1:

            i = p * p

            SOLANGE i <= 1000:

                Siebfeld[i] = 0

                i = i + p

            ENDE SOLANGE

        ENDE WENN

        p = p + 1

    ENDE SOLANGE

ENDE FUNKTION
```

### 2.4 Funktion Abspeichern

Nach dem Siebvorgang werden alle nicht gestrichenen Zahlen in das Ergebnisfeld übertragen.

Dazu wird das Siebfeld von Index 2 bis 1000 durchlaufen. Wenn ein Eintrag den Wert 1 besitzt, wird der entsprechende Index im Ergebnisfeld gespeichert.

Nach jedem gespeicherten Wert wird der Ergebniszähler erhöht.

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

Das Siebfeld enthält 1001 Elemente und bildet den Zahlenbereich von 0 bis 1000 ab. Der Index eines Elements entspricht dabei direkt der zugehörigen Zahl.

Jedes Element wird als Byte (8 Bit) gespeichert.

- Wert 0: Die Zahl ist keine Primzahl.
- Wert 1: Die Zahl ist eine mögliche Primzahl beziehungsweise nach Abschluss des Siebvorgangs eine Primzahl.

Die Indizes 0 und 1 werden von Anfang an auf 0 gesetzt.

### 3.2 Ergebnisfeld

Das Ergebnisfeld speichert die tatsächlich gefundenen Primzahlen. Dafür werden 16-Bit-Wörter verwendet, da alle Zahlen im betrachteten Bereich problemlos in 16 Bit dargestellt werden können.

Zwischen 2 und 1000 gibt es insgesamt 168 Primzahlen. Daher werden 168 Elemente benötigt.

Ein Ergebniszähler speichert die Anzahl der eingetragenen Primzahlen.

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

Der Ergebniszähler hat am Ende den Wert 168.

### 3.5 Speicherbedarf

| Speicherfeld | Elemente | Elementgröße | Gesamtgröße |
|---|---:|---:|---:|
| Siebfeld | 1001 | 1 Byte | 1001 Byte |
| Ergebnisfeld | 168 | 2 Byte | 336 Byte |
| **Gesamt** | | | **1337 Byte** |

Der angegebene Speicherbedarf bezieht sich auf die Nutzdaten der beiden Felder ohne zusätzliche Ausrichtungs- oder Verwaltungsbytes.

## 4. Erwartetes Ergebnis

Nach der vollständigen Ausführung des Algorithmus enthält das Ergebnisfeld alle Primzahlen zwischen 2 und 1000.

Die Gesamtanzahl der gefundenen Primzahlen beträgt 168.

Die letzte Primzahl in diesem Zahlenbereich ist 997.

## 5. Offene Aufgaben und Schwierigkeiten

Die grundlegende Funktionsweise des Siebs des Eratosthenes wurde erarbeitet und in einzelne Teilfunktionen unterteilt.

Die Aufgabenstellung wurde analysiert und der geplante Programmablauf durch Pseudocode beschrieben. Auch der Aufbau der benötigten Speicherfelder und deren Datentypen wurden festgelegt.

In dieser Vorbereitungsphase wurde noch kein ausführbarer Assembler-Code erstellt, da zunächst die Funktionalität und der Speicheraufbau geplant werden sollten.

Die Umsetzung der beschriebenen Funktionen in Assembler sowie deren Überprüfung auf dem ITS-Board standen zu diesem Zeitpunkt noch aus.

Bisher konnten alle Anforderungen des konzeptionellen Entwurfs bearbeitet werden. Weitere Schwierigkeiten sollten während der Implementierung dokumentiert werden.

---

# Teil 2: Aufgabe 5.i – Effektive Nutzung von Kontrollstrukturen II

## 6. Ziel der Aufgabe

Das Ziel dieser Aufgabe ist die Implementierung des Siebverfahrens des Eratosthenes in ARM-Assembler.

Mit diesem Algorithmus werden alle Primzahlen im Zahlenbereich von 2 bis 1000 ermittelt.

Der Schwerpunkt liegt auf der Umsetzung der Kontrollstrukturen, insbesondere der äußeren und inneren Schleife, den Vergleichsfunktionen und den Sprungbefehlen.

## 7. Aufbau des Siebfelds

Für das Sieb wird ein Feld mit 1001 Byte angelegt.

```asm
Siebfeld SPACE 1001
```

Jedes Feldelement benötigt ein Byte. Der Index entspricht dabei direkt der Zahl, deren Primzahleigenschaft gespeichert wird.

Beispiele:

- Index 0: Information über die Zahl 0
- Index 1: Information über die Zahl 1
- Index 2: Information über die Zahl 2
- Index 1000: Information über die Zahl 1000

Die Werte im Siebfeld haben folgende Bedeutung:

| Wert | Bedeutung |
|---|---|
| 0 | Keine Primzahl bzw. gestrichen |
| 1 | Möglicher Primzahlkandidat |

Während der Initialisierung werden zunächst alle Elemente auf 0 gesetzt. Anschließend werden die Elemente von Index 2 bis 1000 auf 1 gesetzt. Somit sind 0 und 1 bereits ausgeschlossen.

## 8. Verwendete Register

| Register | Funktion |
|---|---|
| R0 | Aktueller Primzahlkandidat |
| R1 | Aktuelles Vielfaches |
| R2 | Startadresse des Siebfelds |
| R3 | Gelesener Wert bzw. zu speichernder Wert |
| R4 | Berechnete Speicheradresse des aktuellen Elements |

## 9. Äußere Schleife

Die äußere Schleife überprüft die Primzahlkandidaten von 2 bis 31.

Zunächst wird R0 mit 2 initialisiert.

```asm
MOV R0, #2

for_01

ADD R4, R2, R0
LDRB R3, [R4]

CMP R3, #0
BEQ step_01

MUL R1, R0, R0
```

**Beschreibung:**

1. `MOV R0, #2`: Initialisierung des aktuellen Primzahlkandidaten mit 2.
2. `ADD R4, R2, R0`: Berechnung der Speicheradresse des aktuellen Elements.
3. `LDRB R3, [R4]`: Lesen des Wertes aus dem Siebfeld.
4. `CMP R3, #0`: Überprüfung, ob der aktuelle Kandidat bereits gestrichen wurde.
5. `BEQ step_01`: Wenn der Wert 0 ist, wird die innere Schleife übersprungen.
6. `MUL R1, R0, R0`: Wenn der Kandidat noch nicht gestrichen wurde, wird sein Quadrat berechnet. Dieses Ergebnis ist der Startpunkt für das Streichen seiner Vielfachen.

## 10. Innere Schleife

Die innere Schleife streicht die Vielfachen des aktuellen Primzahlkandidaten.

Sie beginnt beim Quadrat des aktuellen Kandidaten und erhöht den Index anschließend jeweils um den Kandidaten selbst.

```asm
for_02

ADD R4, R2, R1
MOV R3, #0
STRB R3, [R4]

ADD R1, R1, R0

CMP R1, #1000
BGT enddo_02

B for_02

enddo_02
```

**Beschreibung:**

1. `ADD R4, R2, R1`: Berechnung der Speicheradresse des aktuellen Vielfachen.
2. `MOV R3, #0`: Laden des Wertes 0 in R3.
3. `STRB R3, [R4]`: Speichern der 0 im Siebfeld. Das entsprechende Vielfache wird damit gestrichen.
4. `ADD R1, R1, R0`: Erhöhung des aktuellen Vielfachen um den Primzahlkandidaten.
5. `CMP R1, #1000`: Überprüfung, ob die Obergrenze überschritten wurde.
6. `BGT enddo_02`: Wenn R1 größer als 1000 ist, wird die innere Schleife beendet.
7. `B for_02`: Andernfalls wird die innere Schleife erneut ausgeführt.

**Beispiel für den Primzahlkandidaten 2:**

Die Schleife beginnt bei 2 × 2 = 4.

Anschließend werden die Vielfachen 4, 6, 8, 10, 12 usw. im Siebfeld auf 0 gesetzt.

## 11. Übergang zum nächsten Primzahlkandidaten

Nachdem die innere Schleife beendet wurde oder ein Kandidat bereits gestrichen war, wird der nächste Kandidat überprüft.

```asm
step_01

ADD R0, R0, #1

CMP R0, #31
BGT enddo_01

B for_01

enddo_01
```

**Beschreibung:**

1. `ADD R0, R0, #1`: Erhöhung des aktuellen Primzahlkandidaten um 1.
2. `CMP R0, #31`: Vergleich des aktuellen Kandidaten mit der Grenze 31.
3. `BGT enddo_01`: Wenn R0 größer als 31 ist, wird die äußere Schleife beendet.
4. `B for_01`: Andernfalls springt das Programm zurück zum Anfang der äußeren Schleife.

Die Obergrenze 31 ergibt sich daraus, dass die Quadratwurzel von 1000 ungefähr 31,62 beträgt. Daher müssen nur Kandidaten bis 31 überprüft werden.

## 12. Verwendete Sprungbefehle und Kontrollstrukturen

| Befehl | Bedeutung | Verwendung |
|---|---|---|
| `CMP` | Compare | Vergleich zweier Werte |
| `BEQ` | Branch if Equal | Sprung, wenn zwei Werte gleich sind |
| `BGT` | Branch if Greater Than | Sprung, wenn ein Wert größer ist |
| `B` | Unbedingter Sprung | Rücksprung zum Anfang einer Schleife |

**Verwendete Sprunglabels:**

- `for_01`: Beginn der äußeren Schleife
- `for_02`: Beginn der inneren Schleife
- `step_01`: Übergang zum nächsten Primzahlkandidaten
- `enddo_02`: Ende der inneren Schleife
- `enddo_01`: Ende der äußeren Schleife

## 13. Ergebnis und Abschluss

Nach dem Durchlaufen des Siebverfahrens enthält das Siebfeld die Information über die Primzahlen zwischen 2 und 1000.

- Ein Wert von 1 bedeutet, dass die entsprechende Zahl eine Primzahl ist.
- Ein Wert von 0 bedeutet, dass die entsprechende Zahl keine Primzahl ist und gestrichen wurde.

Die Teilfunktion zum Abspeichern der Ergebnisse muss laut Aufgabenstellung in dieser Aufgabe noch nicht implementiert werden.

## 14. Offene Aufgaben und Schwierigkeiten

Die Implementierung der Kontrollstrukturen und des Siebverfahrens wurde bearbeitet.

Die Funktionsweise der Schleifen, Vergleichsfunktionen, Sprungbefehle und Sprunglabels wurde nachvollzogen und kann erläutert werden.

Die Teilfunktion zum Abspeichern der Ergebnisse ist für diese Praktikumsaufgabe noch nicht erforderlich.