# KlarSchritt

[Deutsch](#deutsch) · [English](#english)

## Deutsch

Offline-Lernhilfe für Macs mit Apple Silicon ab macOS 14. Baue die App mit `bash build.sh` (siehe unten) und öffne KlarSchritt.app. Zum Ausprobieren ist eine Deutschaufgabe eingetragen. Mit „Neu“ löschst du den aktuellen Entwurf einschließlich Notizen.

Probiere „Berechne die mittlere Geschwindigkeit und erläutere dein Ergebnis.“ Die Karten zeigen die Bedeutung der Aufgabenwörter auf Englisch und Persisch sowie Arbeitsschritte auf Deutsch. Klicke die Schritte an und übertrage das Ergebnis mit „Plan kopieren“ in deine Notizen.

Die App speichert einen Entwurf lokal in den macOS-Einstellungen. Sie sendet keine Daten an einen Server. Beim Korrigieren bleiben die Häkchen für weiterhin vorhandene Aufgabenwörter erhalten. Für eine andere Aufgabe wähle „Neu“ (⌘N). Notizen bleiben bis zum Löschen erhalten.

Die Wortliste erkennt häufige deutsche Schulaufträge anhand fester Formen. Mehrfach genannte Aufgabenwörter erscheinen einmal. Die App versteht keine Verneinungen und löst keine Aufgaben. Über das Kreuz und das Auswahlmenü kannst du die Karten korrigieren.

### Beispielaufgaben aus verschiedenen Fächern

Kopiere jeweils eine Aufgabe in das Feld **Aufgabenstellung**. Die letzte Spalte zeigt, welche Karten erscheinen sollten.

| Fach | Aufgabe zum Kopieren | Erwartete Karten |
|---|---|---|
| Deutsch | Charakterisiere die Hauptfigur und belege deine Aussagen mit zwei Zitaten. | Charakterisieren, Belegen |
| Mathematik | Berechne den Flächeninhalt eines Rechtecks mit den Seitenlängen 8 cm und 5 cm. | Berechnen |
| Biologie | Vergleiche eine Pflanzenzelle mit einer Tierzelle und nenne zwei Unterschiede. | Vergleichen, Nennen |
| Physik | Ein Radfahrer fährt 12 km in 30 Minuten. Berechne die mittlere Geschwindigkeit und gib sie in km/h an. | Berechnen, Angeben |
| Chemie | Beschreibe, was beim Schmelzen von Eis passiert, und erkläre den Vorgang mit dem Teilchenmodell. | Beschreiben, Erklären |
| Geschichte | Ordne den Fall der Berliner Mauer in den Kalten Krieg ein und erläutere eine Folge für Deutschland. | Einordnen, Erläutern |
| Geografie | Zeichne den Wasserkreislauf und erkläre die Rolle der Sonne. | Zeichnen, Erklären |
| Englisch | Fasse den englischen Artikel in drei Sätzen zusammen. | Zusammenfassen |
| Kunst | Analysiere die Farbwahl im Bild und beschreibe ihre Wirkung. | Analysieren, Beschreiben |
| Politik | Erörtere die Vor- und Nachteile eines Wahlrechts ab 16 und nimm dazu Stellung. | Erörtern, Stellung nehmen |

### Entwicklung

Mit installierten Xcode Command Line Tools im Projektordner bauen

```bash
bash build.sh
```

Die Erkennung prüfen

```bash
swiftc Planner.swift Tests.swift -o /tmp/KlarSchrittTests && /tmp/KlarSchrittTests
```

Planner.swift enthält die Wortliste und Erkennung. App.swift enthält die Oberfläche. Die lokale App ist ad hoc signiert und nicht von Apple notarisiert.

### Terminalversion

Nach dem Bauen öffne `KlarSchritt.command` per Doppelklick oder im Projektordner mit `./KlarSchritt.command`. Gib eine Aufgabe pro Zeile ein. Die Terminalversion zeigt die Schritte an und speichert keine Eingaben.

### Mitmachen

Hilfe ist willkommen. Du kannst Fehler melden, weitere Aufgabenwörter ergänzen, Übersetzungen prüfen oder Tests schreiben. Bitte lass vor einem Pull Request den Test oben laufen.

### Lizenz

MIT, siehe [LICENSE](LICENSE).

---

## English

KlarSchritt is an offline study aid for Apple silicon Macs running macOS 14 or later. It turns a German school assignment into a checklist. Build the app with `bash build.sh` as described under [Development](#development), then open `KlarSchritt.app`.

### Try it out

The app opens with a sample assignment. The interface is available in German and Turkish. Enter assignments in German, whichever interface language you choose.

1. Paste this example into **Aufgabenstellung** (assignment).

   > Berechne die mittlere Geschwindigkeit und erläutere dein Ergebnis.

2. Look for two cards. **Berechnen** means “calculate” and **Erläutern** means “explain using an example”. Each card shows the instruction in English and Persian, followed by steps in German.
3. Click each step as you complete it. If you edit the assignment, completed steps stay checked for instructions that are still present.
4. Click **Plan kopieren** (copy plan) and paste the checklist into your notes.

**Starting a new assignment** clears the current draft, including your notes. Copy anything you want to keep before choosing **Neu** (New, ⌘N) and confirming.

### Sample assignments by subject

Paste one German example at a time into **Aufgabenstellung** (assignment). The last column lists the German card titles you should see.

| Subject | German assignment to copy | Expected cards |
|---|---|---|
| German | Charakterisiere die Hauptfigur und belege deine Aussagen mit zwei Zitaten. | Charakterisieren, Belegen |
| Maths | Berechne den Flächeninhalt eines Rechtecks mit den Seitenlängen 8 cm und 5 cm. | Berechnen |
| Biology | Vergleiche eine Pflanzenzelle mit einer Tierzelle und nenne zwei Unterschiede. | Vergleichen, Nennen |
| Physics | Ein Radfahrer fährt 12 km in 30 Minuten. Berechne die mittlere Geschwindigkeit und gib sie in km/h an. | Berechnen, Angeben |
| Chemistry | Beschreibe, was beim Schmelzen von Eis passiert, und erkläre den Vorgang mit dem Teilchenmodell. | Beschreiben, Erklären |
| History | Ordne den Fall der Berliner Mauer in den Kalten Krieg ein und erläutere eine Folge für Deutschland. | Einordnen, Erläutern |
| Geography | Zeichne den Wasserkreislauf und erkläre die Rolle der Sonne. | Zeichnen, Erklären |
| English | Fasse den englischen Artikel in drei Sätzen zusammen. | Zusammenfassen |
| Art | Analysiere die Farbwahl im Bild und beschreibe ihre Wirkung. | Analysieren, Beschreiben |
| Civics | Erörtere die Vor- und Nachteile eines Wahlrechts ab 16 und nimm dazu Stellung. | Erörtern, Stellung nehmen |

### Privacy and limits

KlarSchritt saves one draft locally in macOS preferences. Your notes stay there until you delete them. The app sends no data to a server.

KlarSchritt recognises specific forms of common German instruction verbs. It shows each instruction only once, even if it appears several times. It cannot interpret negation or solve assignments. If a card is incorrect, remove it with the × button. Use **Aufgabenwort hinzufügen** (add an instruction) to add a missing card.

### Development

Install the Xcode Command Line Tools. Open Terminal in the project folder and build the app.

```bash
bash build.sh
```

Run the recognition tests from the same folder.

```bash
swiftc Planner.swift Tests.swift -o /tmp/KlarSchrittTests && /tmp/KlarSchrittTests
```

`Planner.swift` contains the word list and recognition logic. `App.swift` contains the user interface. The local build uses an ad hoc signature and has not been notarised by Apple.

### Terminal version

After building, double-click `KlarSchritt.command` or run the following command from the project folder.

```bash
./KlarSchritt.command
```

Enter one German assignment per line. The terminal version displays the steps without saving your input. Press Return on an empty line to exit.

### Contributing

You can report bugs, add instruction verbs, review translations or write tests. Please run the recognition tests above before submitting a pull request.

### Licence

KlarSchritt is released under the [MIT licence](LICENSE).
