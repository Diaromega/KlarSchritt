import Foundation
@main struct Console {
    static func main() {
        print("KlarSchritt · Aufgaben eingeben, mit leerer Zeile beenden")
        while let line = readLine(), !line.isEmpty {
            let ids = detect(line)
            if ids.isEmpty { print("Kein Treffer. Probiere eines dieser Wörter\n" + guides.map{$0.title}.joined(separator:", ")) }
            for i in ids {
                let guide = guides[i]
                print("\n" + guide.title + " · " + guide.en + " · " + guide.fa)
                for step in guide.steps { print("☐ " + step) }
            }
            print("\nNächste Aufgabe?")
        }
    }
}
