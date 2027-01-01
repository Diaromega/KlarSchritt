import Foundation

@main
struct Console {
    static func main() {

        // Sprache auswählen
        let turkish = !CommandLine.arguments
            .dropFirst()
            .contains("--de")

        func ui(_ de: String, _ tr: String) -> String {
            turkish ? tr : de
        }

        // Begrüßung
        print(
            ui(
                "KlarSchritt · Aufgaben eingeben, mit leerer Zeile beenden",
                "KlarSchritt · Soruyu Almanca yaz. Çıkmak için satırı boş bırakıp Enter’a bas."
            )
        )

        // Aufgaben einlesen
        while let line = readLine(), !line.isEmpty {

            let ids = detect(line)

            // Kein Aufgabenwort gefunden
            if ids.isEmpty {
                print(
                    ui(
                        "Kein Treffer. Probiere eines dieser Wörter",
                        "Yönerge bulunamadı. Şu Almanca ifadelerden birini dene:"
                    )
                )

                print(
                    guides.map { $0.title }
                        .joined(separator: ", ")
                )
            }

            // Erkannte Aufgaben anzeigen
            for i in ids {
                let guide = guides[i]

                print(
                    "\n\(guide.title) · \(guide.en) · \(guide.fa)"
                )

                // Arbeitsschritte anzeigen
                for step in guide.steps {
                    print("☐ " + step)
                }
            }

            // Nächste Aufgabe
            print(
                ui(
                    "\nNächste Aufgabe?",
                    "\nSıradaki soru nedir?"
                )
            )
        }
    }
}
