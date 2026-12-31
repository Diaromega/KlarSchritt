# KlarSchritt

Offline-Lernhilfe für Macs mit Apple Silicon ab macOS 14. Baue die App mit `bash build.sh` (siehe unten) und öffne KlarSchritt.app. Zum Ausprobieren ist eine Deutschaufgabe eingetragen. Mit „Neu“ löschst du den aktuellen Entwurf einschließlich Notizen.

Probiere „Berechne die mittlere Geschwindigkeit und erläutere dein Ergebnis.“ Die Karten zeigen die Bedeutung der Aufgabenwörter auf Englisch und Persisch sowie Arbeitsschritte auf Deutsch. Klicke die Schritte an und übertrage das Ergebnis mit „Plan kopieren“ in deine Notizen.

Die App speichert einen Entwurf lokal in den macOS-Einstellungen. Sie sendet keine Daten an einen Server. Beim Korrigieren bleiben die Häkchen für weiterhin vorhandene Aufgabenwörter erhalten. Für eine andere Aufgabe wähle „Neu“ (⌘N). Notizen bleiben bis zum Löschen erhalten.

Die Wortliste erkennt häufige deutsche Schulaufträge anhand fester Formen. Mehrfach genannte Aufgabenwörter erscheinen einmal. Die App versteht keine Verneinungen und löst keine Aufgaben. Über das Kreuz und das Auswahlmenü kannst du die Karten korrigieren.

## Entwicklung

Mit installierten Xcode Command Line Tools im Projektordner bauen

    bash build.sh

Die Erkennung prüfen

    swiftc Planner.swift Tests.swift -o /tmp/KlarSchrittTests && /tmp/KlarSchrittTests

Planner.swift enthält die Wortliste und Erkennung. App.swift enthält die Oberfläche. Die lokale App ist ad hoc signiert und nicht von Apple notarisiert.

## Terminalversion

Nach dem Bauen: Öffne KlarSchritt.command per Doppelklick oder im Projektordner mit ./KlarSchritt.command. Gib eine Aufgabe pro Zeile ein. Die Terminalversion zeigt die Schritte an und speichert keine Eingaben.

## Mitmachen

Hilfe ist willkommen: Fehler melden, weitere Aufgabenwörter ergänzen, Übersetzungen prüfen oder Tests schreiben. Bitte lass vor einem Pull Request den Test oben laufen.

## Lizenz

MIT, siehe [LICENSE](LICENSE).
