import Foundation

struct Guide {
    let title: String
    let en: String
    let fa: String
    let steps: [String]
    init(_ title:String,_ en:String,_ fa:String,_ steps:String) {
        self.title = title
        self.en = en
        self.fa = fa
        self.steps = steps.components(separatedBy:"|")
    }
}

let guides = [
    Guide("Analysieren","Analyse","تحلیل کردن","Markiere eine auffällige Stelle. Notiere die Zeile.|Benenne das sprachliche Mittel, zum Beispiel eine Wiederholung.|Erkläre, wie es wirkt und warum das für die Aufgabe wichtig ist."),
    Guide("Vergleichen","Compare","مقایسه کردن","Wähle aus, was du vergleichen willst, etwa Ziele oder Verhalten.|Vergleiche beide Seiten Punkt für Punkt.|Nenne die wichtigste Gemeinsamkeit und den größten Unterschied."),
    Guide("Begründen","Justify your answer","دلیل آوردن","Schreibe auf, was du behauptest.|Nenne einen Grund und einen Beleg dafür.|Erkläre, wie der Beleg deine Aussage stützt."),
    Guide("Beschreiben","Describe","توصیف کردن","Nenne das Thema und gib einen kurzen Überblick.|Beschreibe die Einzelheiten der Reihe nach.|Prüfe, ob du nur beschreibst, was du siehst."),
    Guide("Berechnen","Calculate","محاسبه کردن","Notiere, was gegeben und was gesucht ist. Schreibe die Einheiten dazu.|Wähle eine Formel. Stelle sie nach der gesuchten Größe um.|Prüfe die Einheiten. Setze die Werte ein und rechne.|Prüfe, ob das Ergebnis ungefähr stimmen kann. Schreibe einen Antwortsatz."),
    Guide("Erklären","Explain","توضیح دادن","Sage kurz, was passiert.|Zeige Schritt für Schritt, wie es dazu kommt.|Verbinde Ursache und Folge mit „weil“ oder „deshalb“."),
    Guide("Erläutern","Explain using an example","با مثال توضیح دادن","Erkläre den Zusammenhang in eigenen Worten.|Nenne ein passendes Beispiel.|Zeige, wie das Beispiel zu deiner Erklärung passt."),
    Guide("Zusammenfassen","Summarise","خلاصه کردن","Markiere in jedem Abschnitt die wichtigste Aussage.|Ordne die Aussagen und lass Einzelheiten weg.|Schreibe in eigenen Worten. Lass deine Meinung weg."),
    Guide("Beurteilen","Assess","بر اساس شواهد داوری کردن","Lege fest, worauf du bei deinem Urteil achtest.|Prüfe dazu die Fakten.|Wäge die Fakten ab und begründe dein Urteil."),
    Guide("Bewerten","Evaluate","بر اساس معیارها ارزیابی کردن","Sage, was dir wichtig ist und warum.|Betrachte Vor- und Nachteile aus verschiedenen Blickwinkeln.|Gib dein Urteil ab. Erkläre, was für dich am meisten zählt."),
    Guide("Erörtern","Discuss both sides","دیدگاه‌های مختلف را بررسی کردن","Schreibe die Frage auf, über die man streiten kann.|Sammle Gründe dafür und dagegen. Finde Beispiele.|Vergleiche die Gründe und begründe deine Meinung."),
    Guide("Nennen","List","نام بردن","Prüfe, wie viele Antworten gefragt sind.|Liste die passenden Begriffe kurz auf."),
    Guide("Interpretieren","Interpret","تفسیر کردن","Schreibe auf, was der Text bedeuten könnte.|Zeige an Textstellen und an der Sprache, was dafür spricht.|Prüfe deine Idee und fasse deine Deutung zusammen."),
    Guide("Bestimmen","Determine","تعیین کردن","Schreibe auf, was du herausfinden sollst.|Wähle einen Lösungsweg und zeige jeden Schritt.|Prüfe, ob dein Ergebnis alle Vorgaben erfüllt."),
    Guide("Skizzieren","Sketch","طرح کلی کشیدن","Wähle die wichtigsten Teile aus.|Zeichne grob, wo sie liegen und wie sie zusammenhängen.|Beschrifte die Teile und alle vorhandenen Achsen."),
    Guide("Charakterisieren","Analyse a character","ویژگی‌های شخصیت داستان را شرح دادن","Stelle die Figur und ihre Rolle kurz vor.|Was verraten ihre Worte und ihr Verhalten gegenüber anderen über sie?|Belege jede wichtige Eigenschaft mit einer Textstelle.|Zeige, ob und wie sich die Figur verändert."),
    Guide("Untersuchen","Examine","بررسی کردن","Kläre, was du untersuchen sollst.|Notiere, was dir auffällt, und sammle Belege.|Beschreibe, was sich wiederholt und was das bedeutet."),
    Guide("Zeichnen","Draw","رسم کردن","Prüfe, was du zeichnen sollst.|Wähle einen Maßstab und teile die Zeichnung ein.|Zeichne genau. Ergänze Namen und Einheiten."),
    Guide("Belegen","Support your claim with evidence","برای ادعا شواهد آوردن","Schreibe die Aussage auf, die du belegen willst.|Finde einen passenden Beleg. Gib an, wo du ihn gefunden hast.|Erkläre, wie der Beleg deine Aussage stützt."),
    Guide("Herleiten","Derive","رابطه‌ای را مرحله‌به‌مرحله به دست آوردن","Notiere, was du zeigen willst und was du schon weißt.|Starte mit einer bekannten Gleichung. Begründe jeden Rechenschritt.|Prüfe, ob die Formel die gewünschte Form hat und die Einheiten stimmen."),
    Guide("Prüfen","Test a claim","درستی یک ادعا را بررسی کردن","Notiere die Behauptung und ihre Bedingungen.|Prüfe sie mit Belegen, Rechnungen oder einem Gegenbeispiel.|Gib an, ob und wann die Behauptung stimmt."),
    Guide("Definieren","Define","تعریف کردن","Nenne den Begriff und die Gruppe, zu der er gehört.|Was unterscheidet ihn von anderen Begriffen dieser Gruppe?|Teste deine Definition an einem Beispiel."),
    Guide("Darstellen", "Present", "مطالب را منظم ارائه دادن", "Wähle die wichtigsten Informationen aus.|Ordne sie nach Thema oder Zeit.|Zeige, wie sie zusammenhängen, etwa in einem Text, einer Tabelle oder einem Diagramm."),
    Guide("Stellung nehmen", "State and justify your position", "نظر خود را با دلیل بیان کردن", "Schreibe deine Meinung in einem Satz auf.|Begründe sie und nenne passende Beispiele.|Gehe auf einen Einwand ein. Erkläre, was für dich am meisten zählt."),
    Guide("Erschließen", "Infer", "از روی نشانه‌ها نتیجه گرفتن", "Kläre, was du herausfinden sollst.|Markiere Hinweise und überlege, wie sie zusammenpassen.|Erkläre, was du aus den Hinweisen schließt und warum."),
    Guide("Entwickeln", "Develop", "ایده‌ای را پرورش دادن یا راه‌حلی طراحی کردن", "Kläre das Ziel und die Vorgaben.|Sammle Ideen. Arbeite die beste Idee Schritt für Schritt aus.|Prüfe, ob du alle Vorgaben erfüllst. Verbessere dein Ergebnis, wenn nötig."),
    Guide("Angeben", "State", "ذکر کردن", "Prüfe, welche Angaben gefragt sind.|Nenne sie kurz und genau.|Schreibe bei Messwerten die Einheit dazu."),
    Guide("Zuordnen", "Match", "موارد را با هم تطبیق دادن", "Prüfe, was du zuordnen sollst.|Vergleiche die Merkmale und verbinde, was zusammenpasst.|Prüfe, ob alles richtig zugeordnet ist und nichts fehlt."),
    Guide("Einordnen", "Put into context", "موضوع را در چارچوب مناسب قرار دادن", "Kläre, wonach du einordnen sollst, etwa nach Epoche oder Textsorte.|Suche typische Merkmale.|Sage, wo das Thema hingehört. Begründe das mit den Merkmalen.")
]
// Nur die verneinte Rechenanweisung überspringen, nicht den ganzen Satz.
private func negatedCalculations(in sentence: String) -> Set<Int> {
    let boundaries: Set<String> = ["und", "oder", "aber", "sondern", "jedoch", "danach", "dann"]
    let commands: Set<String> = ["berechne", "berechnet", "berechnen"]
    let modifiers: Set<String> = ["zu", "selbst", "selber", "direkt", "genau", "erneut", "noch", "einmal", "mehr", "ausdrücklich", "bitte"]
    var ignored = Set<Int>()
    var offset = 0

    for clause in sentence.components(separatedBy: CharacterSet(charactersIn: ",:\n")) {
        let tokens = clause.components(separatedBy: CharacterSet.letters.inverted).filter { !$0.isEmpty }
        defer { offset += tokens.count }
        for i in tokens.indices where tokens[i] == "nicht" {
            let after = tokens.dropFirst(i + 1)
            if let next = after.first, ["nur", "bloß", "allein", "ausschließlich"].contains(next) {
                continue
            }
            if let j = after.firstIndex(where: { !modifiers.contains($0) }), commands.contains(tokens[j]) {
                ignored.insert(offset + j)
                continue
            }
            // Auch „Berechne den Wert nicht“ und „Berechnen Sie ihn nicht“.
            if let j = tokens[..<i].lastIndex(where: { commands.contains($0) || boundaries.contains($0) }),
               commands.contains(tokens[j]),
               after.first.map({ boundaries.contains($0) || $0 == "mehr" }) ?? true {
                ignored.insert(offset + j)
            }
        }
    }
    return ignored
}

func detect(_ text:String) -> [Int] {
    var result = [Int]()
    for sentence in text.lowercased().components(separatedBy: CharacterSet(charactersIn: ".?!;")) {
        let words = sentence.components(separatedBy: CharacterSet.letters.inverted).filter { !$0.isEmpty }
        let ignored = words.contains("nicht") ? negatedCalculations(in: sentence) : []
        for (i,word) in words.enumerated() where !ignored.contains(i) {
            for (j,g) in guides.enumerated() where !result.contains(j) {
                let base = String(g.title.lowercased().dropLast(2))
                var forms = [base,base+"e",base+"en",base+"t",base+"et"]
                switch g.title {
                case "Erläutern": forms = ["erläutern","erläutere","erläutre","erläutert"]
                case "Erörtern": forms = ["erörtern","erörtere","erörtre","erörtert"]
                case "Vergleichen": forms = ["vergleiche","vergleichen","vergleicht"]
                case "Zusammenfassen":
                    if words[i...].contains("zusammen") { forms += ["fass","fasse","fasst","fassen"] }
                case "Herleiten":
                    if words[i...].contains("her") { forms += ["leite","leitet","leiten"] }
                case "Darstellen":
                    forms += ["darzustellen"]
                    if words[i...].contains("dar") {
                        forms += ["stell", "stelle", "stellt", "stellen"]
                    }
                case "Stellung nehmen":
                    let following = words.dropFirst(i + 1)
                    if word == "stellung" {
                        guard following.first == "nehmen" || following.starts(with: ["zu", "nehmen"]) else { continue }
                    } else {
                        guard ["nimm", "nehmt", "nehmen", "nimmt", "nehme", "nimmst"].contains(word),
                              following.contains("stellung") else { continue }
                    }
                    result.append(j)
                    continue
                case "Erschließen":
                    forms += ["erschließt", "erschloss", "erschlossen", "erschliesse", "erschliessen", "erschliesst"]
                case "Entwickeln":
                    forms = ["entwickeln", "entwickle", "entwickele", "entwickelt", "entwickel", "entwickelst"]
                case "Angeben":
                    forms = ["angeben", "angebe", "angebt", "angibst", "angibt", "anzugeben"]
                    if words.dropFirst(i + 1).contains("an") {
                        forms += ["gib", "gebt", "geben", "gebe", "gibst", "gibt"]
                    }
                case "Zuordnen", "Einordnen":
                    let prefix = g.title == "Einordnen" ? "ein" : "zu"
                    forms += [prefix + "zuordnen", prefix + "ordnest"]
                    let verbs = ["ordne", "ordnet", "ordnen", "ordnest"]
                    if verbs.contains(word) {
                        let rest = words.dropFirst(i + 1).prefix { !verbs.contains($0) }
                        if rest.last(where: { $0 == "ein" || $0 == "zu" }) == prefix {
                            forms.append(word)
                        }
                    }
                default: break
                }
                if forms.contains(word) { result.append(j) }
            }
        }
    }
    return result
}

extension Guide {
    var tr: String {
        switch title {
        case "Analysieren": return "Analiz et"
        case "Vergleichen": return "Karşılaştır"
        case "Begründen": return "Gerekçelendir"
        case "Beschreiben": return "Betimle"
        case "Berechnen": return "Hesapla"
        case "Erklären": return "Açıkla"
        case "Erläutern": return "Örnek vererek açıkla"
        case "Zusammenfassen": return "Özetle"
        case "Beurteilen": return "Kanıtlara dayanarak yargıya var"
        case "Bewerten": return "Ölçütlere göre değerlendir"
        case "Erörtern": return "Farklı görüşleri tartış"
        case "Nennen": return "Sırala"
        case "Interpretieren": return "Yorumla"
        case "Bestimmen": return "Belirle"
        case "Skizzieren": return "Ana hatlarıyla çiz"
        case "Charakterisieren": return "Karakterin özelliklerini açıkla"
        case "Untersuchen": return "İncele"
        case "Zeichnen": return "Çiz"
        case "Belegen": return "İddianı kanıtlarla destekle"
        case "Herleiten": return "Formülü adım adım türet"
        case "Prüfen": return "İddianın doğruluğunu kontrol et"
        case "Definieren": return "Tanımla"
        case "Darstellen": return "Bilgileri düzenli bir şekilde sun"
        case "Stellung nehmen": return "Görüşünü gerekçeleriyle belirt"
        case "Erschließen": return "İpuçlarından çıkarım yap"
        case "Entwickeln": return "Geliştir"
        case "Angeben": return "Belirt"
        case "Zuordnen": return "Eşleştir"
        case "Einordnen": return "Uygun bağlama yerleştir"
        default: return title
        }
    }
}
