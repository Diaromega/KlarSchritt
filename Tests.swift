import Foundation

@main
struct Tests {

    static func main() {

        let cases: [(String, [Int])] = [

            // MARK: - Bisherige Tests

            ("Vergleiche A und B. Begründe deine Meinung.", [1, 2]),

            ("Fassen Sie den Text zusammen!", [7]),

            ("Berechne s und berechne t.", [4]),

            ("Die Berechnung", []),

            ("Leiten Sie die Formel her und prüfen Sie die Einheiten.", [19, 20]),

            ("Charakterisiere Michael und belege deine Aussagen.", [15, 18]),

            ("Untersuche und interpretiere die Szene.", [16, 12]),

            ("Zeichne den Graphen.", [17]),

            ("Ein Vergleich der Figuren", []),

            ("Fasse den Ball. Wir gehen zusammen.", []),

            ("Berechne die Geschwindigkeit und erläutere dein Ergebnis.", [4, 6]),

            ("Erörtere die These.", [10]),

            ("", []),

            // MARK: - Alle 29 Aufgabenwörter

            ("Analysiere die Sprache des Gedichts.", [0]),

            ("Vergleicht die beiden Texte.", [1]),

            ("Begründe deine Entscheidung.", [2]),

            ("Beschreibe das Bild.", [3]),

            ("Berechnet den Umfang.", [4]),

            ("Erkläre den Wasserkreislauf.", [5]),

            ("Erläutre die Regel an einem Beispiel.", [6]),

            ("Fasse den Inhalt kurz zusammen.", [7]),

            ("Beurteile die Zuverlässigkeit der Quelle.", [8]),

            ("Bewerte die Entscheidung der Figur.", [9]),

            ("Erörtert die Vor- und Nachteile.", [10]),

            ("Nenne drei Ursachen.", [11]),

            ("Interpretiere die letzte Strophe.", [12]),

            ("Bestimme die Nullstellen.", [13]),

            ("Skizziere den Verlauf der Kurve.", [14]),

            ("Charakterisiere die Hauptfigur.", [15]),

            ("Untersucht die Wasserprobe.", [16]),

            ("Zeichnet ein Dreieck.", [17]),

            ("Belege deine These mit einem Zitat.", [18]),

            ("Leite die Gleichung her.", [19]),

            ("Prüft die Aussage.", [20]),

            ("Definiere den Begriff Energie.", [21]),

            ("Stelle die Ergebnisse grafisch dar.", [22]),

            ("Nimm dazu Stellung.", [23]),

            ("Erschließe die Bedeutung aus dem Kontext.", [24]),

            ("Entwickle eine Lösung.", [25]),

            ("Gib die Einheit an.", [26]),

            ("Ordne die Bilder den Texten zu.", [27]),

            ("Ordne die Quelle zeitlich ein.", [28]),

            // MARK: - Weitere Verbformen

            ("Stellen Sie den Ablauf dar.", [22]),

            ("Die Werte sind darzustellen.", [22]),

            ("Nehmt kritisch Stellung!", [23]),

            ("Nehmen Sie zur Aussage Stellung.", [23]),

            ("Versuche, dazu Stellung zu nehmen.", [23]),

            ("Erschliesse den Sinn des Satzes.", [24]),

            ("Entwickele einen Plan.", [25]),

            ("Gebt das Ergebnis an.", [26]),

            ("Die Länge ist anzugeben.", [26]),

            ("Ordnen Sie ein Bild zu.", [27]),

            ("Die Begriffe sind zuzuordnen.", [27]),

            ("Ordnet die Quelle historisch ein.", [28]),

            ("Das Werk ist zeitlich einzuordnen.", [28]),

            // MARK: - Mehrere Aufgabenwörter

            ("Ordne den Text ein und ordne die Bilder zu.", [28, 27]),

            ("Ordne die Bilder zu und ordne den Text ein.", [27, 28]),

            ("Gib den Wert an und begründe deine Wahl.", [26, 2]),

            ("Nenne, beschreibe und erkläre die Ursachen.", [11, 3, 5]),

            // MARK: - Doppelte Aufgabenwörter

            ("Prüfe das Ergebnis. Berechne es erneut. Prüfe es!", [20, 4]),

            // MARK: - Großschreibung und Formatierung

            ("  ERKLÄRE die Regel!  ", [5]),

            ("1. Analysiere den Text.\n2. Bewerte ihn.", [0, 9]),

            ("Stell das Ergebnis dar. Stelle es erneut dar.", [22]),

            // MARK: - Keine Treffer

            ("   \n\t", []),

            ("123 + 456 = 579", []),

            ("Die Beschreibung und die Bewertung", []),

            ("Die Stellung der Figuren", []),

            ("Nimm das Buch.", []),

            ("Gib mir das Heft.", []),

            ("Ordne die Zahlen nach Größe.", []),

            ("Stelle eine Frage. Darauf folgt eine Antwort.", []),

            ("Gib mir das Buch! An wen?", []),

            ("Ordne die Zahlen. Zu welchem Zweck?", []),

            ("Leite die Gruppe; her mit dem Ball!", [])
        ]

        // MARK: - Testfunktion

        func check(_ input: String, _ expected: [Int]) {

            let actual = detect(input)

            precondition(
                actual == expected,
                """
                Test fehlgeschlagen!

                Eingabe: \(input.debugDescription)
                Erwartet: \(expected)
                Erhalten: \(actual)
                """
            )
        }

        // MARK: - Grundformen prüfen

        for (i, guide) in guides.enumerated() {
            check(guide.title, [i])
        }

        // MARK: - Testsätze prüfen

        for (input, expected) in cases {
            check(input, expected)
        }

        // MARK: - Ergebnis

        print("\(guides.count + cases.count) Prüfungen bestanden")
    }
}
