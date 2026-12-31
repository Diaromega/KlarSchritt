import Foundation
@main struct Tests {
 static func main() {
 for (i,g) in guides.enumerated(){ precondition(detect(g.title) == [i]) }
 precondition(detect("Vergleiche A und B. Begründe deine Meinung.") == [1,2])
 precondition(detect("Fassen Sie den Text zusammen!") == [7])
 precondition(detect("Berechne s und berechne t.") == [4])
 precondition(detect("Die Berechnung") == [])
 let cases:[(String,[Int])] = [
 ("Leiten Sie die Formel her und prüfen Sie die Einheiten.",[19,20]),
 ("Charakterisiere Michael und belege deine Aussagen.",[15,18]),
 ("Untersuche und interpretiere die Szene.",[16,12]),
 ("Zeichne den Graphen.",[17]),
 ("Ein Vergleich der Figuren",[]),
 ("Fasse den Ball. Wir gehen zusammen.",[]),
 ("Berechne die Geschwindigkeit und erläutere dein Ergebnis.",[4,6]),
 ("Erörtere die These.",[10]),
 ("",[])]
 for (input,expected) in cases { precondition(detect(input) == expected, input) }
 print("\(guides.count + 4 + cases.count) Prüfungen bestanden")
 }
}
