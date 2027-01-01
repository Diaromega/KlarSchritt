# KlarSchritt

[🇩🇪 Deutsch](#deutsch) · [🇬🇧 English](#english)

## Deutsch

Offline-Lernhilfe für Macs mit Apple Silicon ab macOS 14.

KlarSchritt hilft dir, deutsche Schulaufgaben zu verstehen und Schritt für Schritt zu bearbeiten.

### Erste Schritte

1. Baue die App mit `bash build.sh`.
2. Öffne `KlarSchritt.app`.
3. Gib deine Aufgabe ein.
4. Bearbeite die angezeigten Arbeitsschritte.
5. Hake erledigte Schritte ab.

Zum Ausprobieren ist bereits eine Deutschaufgabe eingetragen.

### Beispiel

> Berechne die mittlere Geschwindigkeit und erläutere dein Ergebnis.

Die App erkennt automatisch die Aufgabenwörter „Berechnen“ und „Erläutern“.

Die Karten zeigen die Bedeutung der Aufgabenwörter auf Englisch und Persisch sowie Arbeitsschritte auf Deutsch.

Mit „Plan kopieren“ kannst du deinen Arbeitsplan in deine Notizen übertragen.

### Funktionen

- 29 verschiedene Aufgabenwörter
- Automatische Erkennung von Aufgabenwörtern
- Einfache Schritt-für-Schritt-Anleitungen
- Deutsche und türkische Benutzeroberfläche
- Englische und persische Übersetzungen auf den Karten
- Interaktive Checklisten
- Fortschrittsanzeige
- Persönliche Notizen
- Automatische lokale Speicherung
- Offline-Nutzung
- Terminalversion

### Datenschutz

KlarSchritt speichert einen Entwurf lokal in den macOS-Einstellungen.

- Keine Internetverbindung erforderlich
- Keine Datenübertragung an einen Server
- Kein Benutzerkonto erforderlich

Beim Korrigieren bleiben die Häkchen für weiterhin vorhandene Aufgabenwörter erhalten.

Für eine neue Aufgabe wähle „Neu“ (⌘N).

Dabei werden nach Bestätigung der aktuelle Entwurf und die Notizen gelöscht.

### Einschränkungen

Die Wortliste erkennt häufige deutsche Schulaufträge anhand fester Wortformen.

Mehrfach genannte Aufgabenwörter erscheinen nur einmal.

Die App versteht keine Verneinungen und löst keine Aufgaben.

Über das Kreuz und das Auswahlmenü kannst du die Karten manuell korrigieren.

### Entwicklung

Voraussetzungen

- macOS 14 oder neuer
- Mac mit Apple Silicon
- Xcode Command Line Tools

App im Projektordner erstellen

```bash
bash build.sh
```

Automatische Tests ausführen

```bash
swiftc Planner.swift Tests.swift -o /tmp/KlarSchrittTests && /tmp/KlarSchrittTests
```

### Projektstruktur

| Datei | Beschreibung |
|---|---|
| `App.swift` | Grafische Benutzeroberfläche |
| `Planner.swift` | Aufgabenwörter, Übersetzungen und Erkennung |
| `Console.swift` | Terminalversion |
| `Tests.swift` | Automatische Tests |
| `build.sh` | Build-Skript |
| `README.md` | Dokumentation |
| `LICENSE` | Lizenz |

Die lokale App ist ad hoc signiert und nicht von Apple notarisiert.

### Terminalversion

Öffne nach dem Bauen `KlarSchritt.command` per Doppelklick oder führe folgenden Befehl im Projektordner aus.

```bash
./KlarSchritt.command
```

Gib eine deutsche Aufgabe pro Zeile ein.

Die Terminalversion zeigt die Arbeitsschritte an und speichert keine Eingaben.

Mit einer leeren Zeile beendest du das Programm.

### Mitmachen

Hilfe ist willkommen!

- Fehler melden
- Weitere Aufgabenwörter ergänzen
- Übersetzungen verbessern
- Neue Tests schreiben
- Dokumentation verbessern

Bitte führe vor einem Pull Request die automatischen Tests aus.

### Lizenz

MIT-Lizenz, siehe [LICENSE](LICENSE).

---

## English

KlarSchritt is an offline study assistant for Apple silicon Macs running macOS 14 or later.

It helps students understand German school assignments and complete them step by step.

### Getting Started

1. Build the application using `bash build.sh`.
2. Open `KlarSchritt.app`.
3. Enter your assignment in German.
4. Follow the suggested steps.
5. Tick off completed steps.

A sample German assignment is included so you can try the app immediately.

### Example

> Berechne die mittlere Geschwindigkeit und erläutere dein Ergebnis.

English translation

> Calculate the average speed and explain your result using an example.

The application automatically detects two instruction verbs.

- **Berechnen** – Calculate
- **Erläutern** – Explain using an example

Each card displays the English and Persian translations of the instruction verb, followed by step-by-step guidance in German.

Click **Plan kopieren** (Copy plan) to copy your checklist and paste it into your notes.

### Features

- 29 different instruction verbs
- Automatic instruction verb detection
- Simple step-by-step guidance
- German and Turkish user interfaces
- English and Persian translations on the cards
- Interactive checklists
- Progress tracking
- Personal notes
- Automatic local saving
- Offline functionality
- Terminal version

### Interface Guide

| German | English |
|---|---|
| Aufgabenstellung | Assignment |
| Dein Arbeitsplan | Your study plan |
| Meine Notizen | My notes |
| Neu | New |
| Plan kopieren | Copy plan |
| Kopiert | Copied |
| Alles erledigt! | All done! |
| Aufgabenwort hinzufügen | Add an instruction verb |
| Aus dem Plan entfernen | Remove from plan |
| Alles leeren | Clear everything |
| Abbrechen | Cancel |

### Privacy

KlarSchritt saves one draft locally in macOS preferences.

- No internet connection required
- No data sent to a server
- No user account required

When you edit an assignment, completed steps remain checked for instruction verbs that are still present.

To start a new assignment, select **Neu** (⌘N).

After confirmation, the current draft and notes will be deleted.

### Limitations

KlarSchritt recognises common German school instructions using predefined word forms.

Repeated instruction verbs appear only once.

The application cannot interpret negations or solve assignments.

You can manually remove incorrect cards using the × button or add missing cards using the selection menu.

### Development

Requirements

- macOS 14 or later
- Mac with Apple silicon
- Xcode Command Line Tools

Build the application from the project directory.

```bash
bash build.sh
```

Run the automated tests.

```bash
swiftc Planner.swift Tests.swift -o /tmp/KlarSchrittTests && /tmp/KlarSchrittTests
```

### Project Structure

| File | Description |
|---|---|
| `App.swift` | Graphical user interface |
| `Planner.swift` | Instruction verbs, translations and detection logic |
| `Console.swift` | Terminal version |
| `Tests.swift` | Automated tests |
| `build.sh` | Build script |
| `README.md` | Documentation |
| `LICENSE` | Licence |

The locally built application uses an ad hoc signature and has not been notarised by Apple.

### Terminal Version

After building the application, double-click `KlarSchritt.command` or run the following command from the project directory.

```bash
./KlarSchritt.command
```

Enter one German assignment per line.

The terminal version displays the suggested steps without saving your input.

Press Return on an empty line to exit.

### Contributing

Contributions are welcome!

- Report bugs
- Add new instruction verbs
- Improve translations
- Write additional tests
- Improve the documentation

Please run the automated tests before submitting a pull request.

### Licence

Released under the MIT Licence.

See [LICENSE](LICENSE) for details.
