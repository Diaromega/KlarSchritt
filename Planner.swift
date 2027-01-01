import Foundation

struct Guide {
    let title: String
    let en: String
    let fa: String
    let steps: [String]

    init(_ title: String, _ en: String, _ fa: String, _ steps: String) {
        self.title = title
        self.en = en
        self.fa = fa
        self.steps = steps.components(separatedBy: "|")
    }
}

let guides = [
    Guide("Analysieren", "Analyse", "تحلیل کردن", "Markiere eine auffällige Stelle und notiere die Zeile.|Benenne das Mittel, etwa eine Wiederholung oder einen Gegensatz.|Erkläre die Wirkung und den Bezug zur Aufgabe."),

    Guide("Vergleichen", "Compare", "مقایسه کردن", "Lege gemeinsame Kriterien fest, etwa Ziele oder Verhalten.|Stelle beide Seiten bei jedem Kriterium direkt gegenüber.|Fasse die wichtigste Gemeinsamkeit und den größten Unterschied zusammen."),

    Guide("Begründen", "Justify your answer", "دلیل آوردن", "Formuliere deine Aussage in einem Satz.|Nenne einen Grund und einen passenden Beleg.|Erkläre, warum der Beleg deine Aussage stützt."),

    Guide("Beschreiben", "Describe", "توصیف کردن", "Nenne das Thema und gib einen Überblick.|Ordne sichtbare Merkmale in einer sinnvollen Reihenfolge.|Prüfe, ob du bei Beobachtungen geblieben bist."),

    Guide("Berechnen", "Calculate", "محاسبه کردن", "Schreibe gegebene Werte und die gesuchte Größe mit Einheiten auf.|Wähle die Formel und stelle sie nach der gesuchten Größe um.|Setze die Werte in passenden Einheiten ein und rechne.|Prüfe die Größenordnung und schreibe einen Antwortsatz."),

    Guide("Erklären", "Explain", "توضیح دادن", "Beschreibe kurz, was passiert.|Zeige die Ursache und die einzelnen Zwischenschritte.|Verbinde Ursache und Folge mit „weil“ oder „deshalb“."),

    Guide("Erläutern", "Explain using an example", "با مثال توضیح دادن", "Formuliere den Zusammenhang in eigenen Worten.|Wähle ein konkretes Beispiel.|Zeige, wie dein Beispiel den Zusammenhang erklärt."),

    Guide("Zusammenfassen", "Summarise", "خلاصه کردن", "Markiere pro Abschnitt eine Kernaussage.|Ordne die wichtigsten Aussagen und lass Details weg.|Schreibe in eigenen Worten und ohne persönliche Wertung."),

    Guide("Beurteilen", "Assess", "بر اساس شواهد داوری کردن", "Lege Kriterien für dein Urteil fest.|Prüfe die Fakten anhand dieser Kriterien.|Wäge die Ergebnisse ab und begründe dein Urteil."),

    Guide("Bewerten", "Evaluate", "بر اساس معیارها ارزیابی کردن", "Nenne deine Maßstäbe und erkläre, warum sie wichtig sind.|Prüfe Vorteile und Nachteile aus mehreren Perspektiven.|Formuliere ein Urteil und begründe deine Gewichtung."),

    Guide("Erörtern", "Discuss both sides", "دیدگاه‌های مختلف را بررسی کردن", "Formuliere die Streitfrage.|Sammle Argumente und Gegenargumente mit Beispielen.|Wäge beide Seiten ab und begründe deine Position."),

    Guide("Nennen", "List", "نام بردن", "Prüfe, wie viele Punkte verlangt werden.|Liste die passenden Begriffe kurz auf."),

    Guide("Interpretieren", "Interpret", "تفسیر کردن", "Formuliere eine Vermutung zur Bedeutung.|Belege sie mit konkreten Textstellen und sprachlichen Beobachtungen.|Überprüfe deine Vermutung und formuliere eine Schlussdeutung."),

    Guide("Bestimmen", "Determine", "تعیین کردن", "Notiere genau, was gesucht ist.|Wähle eine Methode und zeige deine Schritte.|Prüfe, ob dein Ergebnis alle Bedingungen erfüllt."),

    Guide("Skizzieren", "Sketch", "طرح کلی کشیدن", "Wähle die wichtigsten Elemente aus.|Zeichne ihre Lage und Beziehungen grob ein.|Beschrifte alle wichtigen Teile und gegebenenfalls die Achsen."),

    Guide("Charakterisieren", "Analyse a character", "ویژگی‌های شخصیت داستان را شرح دادن", "Ordne die Figur in die Handlung ein.|Leite aus Sprache, Verhalten und Beziehungen Eigenschaften ab.|Belege jede wichtige Eigenschaft mit einer Textstelle.|Zeige, ob und wie sich die Figur verändert."),

    Guide("Untersuchen", "Examine", "بررسی کردن", "Grenze die Fragestellung ein.|Sammle passende Beobachtungen und Belege.|Formuliere, welches Muster du erkennst und was es bedeutet."),

    Guide("Zeichnen", "Draw", "رسم کردن", "Prüfe, welche Größen oder Formen verlangt werden.|Lege Maßstab und Einteilung fest.|Zeichne genau und ergänze Beschriftungen und Einheiten."),

    Guide("Belegen", "Support your claim with evidence", "برای ادعا شواهد آوردن", "Formuliere die zu prüfende Aussage.|Suche eine passende Quelle oder Textstelle und gib die Fundstelle an.|Erkläre, wie der Beleg zur Aussage passt."),

    Guide("Herleiten", "Derive", "رابطه‌ای را مرحله‌به‌مرحله به دست آوردن", "Notiere die gesuchte Beziehung und die Voraussetzungen.|Beginne mit einer bekannten Gleichung und begründe jede Umformung.|Vergleiche das Ergebnis mit der gesuchten Form und prüfe die Einheiten."),

    Guide("Prüfen", "Test a claim", "درستی یک ادعا را بررسی کردن", "Schreibe die Behauptung und ihre Bedingungen auf.|Teste sie mit geeigneten Belegen, Rechnungen oder einem Gegenbeispiel.|Gib an, unter welchen Bedingungen die Behauptung gilt."),

    Guide("Definieren", "Define", "تعریف کردن", "Nenne den Begriff und ordne ihn einer Oberkategorie zu.|Nenne die Merkmale, die ihn von ähnlichen Begriffen unterscheiden.|Prüfe deine Definition an einem Beispiel."),

    Guide("Darstellen", "Present", "مطالب را منظم ارائه دادن", "Wähle die wichtigsten Informationen zur Aufgabe aus.|Ordne sie nach Themen oder in zeitlicher Reihenfolge.|Zeige die Zusammenhänge sachlich und übersichtlich, etwa in einem Text, einer Tabelle oder einem Diagramm."),

    Guide("Stellung nehmen", "State and justify your position", "نظر خود را با دلیل بیان کردن", "Formuliere deine Meinung zur Streitfrage in einem Satz.|Begründe deine Position mit Argumenten und passenden Beispielen.|Gehe auf ein Gegenargument ein und erkläre, was für dich den Ausschlag gibt."),

    Guide("Erschließen", "Infer", "از روی نشانه‌ها نتیجه گرفتن", "Kläre, was du aus dem Material herausfinden sollst.|Markiere Hinweise und überlege, wie sie zusammenpassen.|Formuliere deine Schlussfolgerung und zeige, welche Hinweise sie stützen."),

    Guide("Entwickeln", "Develop", "ایده‌ای را پرورش دادن یا راه‌حلی طراحی کردن", "Kläre das Ziel und die Vorgaben der Aufgabe.|Sammle Ideen und arbeite die passendste Schritt für Schritt aus.|Prüfe, ob dein Ergebnis alle Vorgaben erfüllt, und verbessere es bei Bedarf."),

    Guide("Angeben", "State", "ذکر کردن", "Prüfe, welche Angaben verlangt werden.|Nenne die gesuchten Informationen kurz und genau.|Ergänze bei Messwerten die passende Einheit."),

    Guide("Zuordnen", "Match", "موارد را با هم تطبیق دادن", "Prüfe, welche Elemente du einander zuordnen sollst.|Vergleiche ihre Merkmale und verbinde die passenden Elemente.|Prüfe, ob jede Zuordnung zu den Vorgaben passt und ob etwas fehlt."),

    Guide("Einordnen", "Put into context", "موضوع را در چارچوب مناسب قرار دادن", "Kläre, in welchen Zusammenhang du das Thema einordnen sollst, etwa in eine Epoche oder eine Textsorte.|Suche Merkmale, die für diese Einordnung sprechen.|Nenne den Zusammenhang und begründe deine Einordnung mit den gefundenen Merkmalen.")
]

func detect(_ text: String) -> [Int] {
    var result = [Int]()

    for sentence in text.lowercased().components(
        separatedBy: CharacterSet(charactersIn: ".?!;")
    ) {
        let words = sentence
            .components(separatedBy: CharacterSet.letters.inverted)
            .filter { !$0.isEmpty }

        for (i, word) in words.enumerated() {
            for (j, g) in guides.enumerated() where !result.contains(j) {

                let base = String(g.title.lowercased().dropLast(2))

                var forms = [
                    base,
                    base + "e",
                    base + "en",
                    base + "t",
                    base + "et"
                ]

                switch g.title {

                case "Erläutern":
                    forms = [
                        "erläutern",
                        "erläutere",
                        "erläutre",
                        "erläutert"
                    ]

                case "Erörtern":
                    forms = [
                        "erörtern",
                        "erörtere",
                        "erörtre",
                        "erörtert"
                    ]

                case "Vergleichen":
                    forms = [
                        "vergleiche",
                        "vergleichen",
                        "vergleicht"
                    ]

                case "Zusammenfassen":
                    if words[i...].contains("zusammen") {
                        forms += [
                            "fass",
                            "fasse",
                            "fasst",
                            "fassen"
                        ]
                    }

                case "Herleiten":
                    if words[i...].contains("her") {
                        forms += [
                            "leite",
                            "leitet",
                            "leiten"
                        ]
                    }

                case "Darstellen":
                    forms += ["darzustellen"]

                    if words[i...].contains("dar") {
                        forms += [
                            "stell",
                            "stelle",
                            "stellt",
                            "stellen"
                        ]
                    }

                case "Stellung nehmen":
                    let following = words.dropFirst(i + 1)

                    if word == "stellung" {
                        guard following.first == "nehmen" ||
                              following.starts(with: ["zu", "nehmen"])
                        else {
                            continue
                        }
                    } else {
                        guard [
                            "nimm",
                            "nehmt",
                            "nehmen",
                            "nimmt",
                            "nehme",
                            "nimmst"
                        ].contains(word),
                        following.contains("stellung")
                        else {
                            continue
                        }
                    }

                    result.append(j)
                    continue

                case "Erschließen":
                    forms += [
                        "erschließt",
                        "erschloss",
                        "erschlossen",
                        "erschliesse",
                        "erschliessen",
                        "erschliesst"
                    ]

                case "Entwickeln":
                    forms = [
                        "entwickeln",
                        "entwickle",
                        "entwickele",
                        "entwickelt",
                        "entwickel",
                        "entwickelst"
                    ]

                case "Angeben":
                    forms = [
                        "angeben",
                        "angebe",
                        "angebt",
                        "angibst",
                        "angibt",
                        "anzugeben"
                    ]

                    if words.dropFirst(i + 1).contains("an") {
                        forms += [
                            "gib",
                            "gebt",
                            "geben",
                            "gebe",
                            "gibst",
                            "gibt"
                        ]
                    }

                case "Zuordnen", "Einordnen":
                    let prefix = g.title == "Einordnen" ? "ein" : "zu"

                    forms += [
                        prefix + "zuordnen",
                        prefix + "ordnest"
                    ]

                    let verbs = [
                        "ordne",
                        "ordnet",
                        "ordnen",
                        "ordnest"
                    ]

                    if verbs.contains(word) {
                        let rest = words
                            .dropFirst(i + 1)
                            .prefix { !verbs.contains($0) }

                        if rest.last(where: {
                            $0 == "ein" || $0 == "zu"
                        }) == prefix {
                            forms.append(word)
                        }
                    }

                default:
                    break
                }

                if forms.contains(word) {
                    result.append(j)
                }
            }
        }
    }

    return result
}
