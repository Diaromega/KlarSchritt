import SwiftUI
import AppKit

@main
struct KlarSchritt: App {
    var body: some Scene {
        Window("KlarSchritt", id: "main") {
            Desk()
                .preferredColorScheme(.light)
        }
        .defaultSize(width: 990, height: 680)
    }
}

let demo = "Vergleiche die Ziele der beiden Figuren und begründe, welche Entscheidung du überzeugender findest."

let teal = Color(red: 0.03, green: 0.39, blue: 0.35)
let ink = Color(red: 0.09, green: 0.17, blue: 0.22)

struct Desk: View {

    // MARK: - Sprache

    @AppStorage("interfaceLanguage")
    private var language = "de"

    private func ui(_ de: String, _ tr: String) -> String {
        language == "tr" ? tr : de
    }

    private var progressText: String {
        if checks.count == total {
            return ui(
                "Alles erledigt!",
                "Tüm adımlar tamamlandı!"
            )
        }

        return ui(
            "\(checks.count) von \(total) erledigt",
            "\(total) adımdan \(checks.count) tanesi tamamlandı"
        )
    }

    // MARK: - Gespeicherte Daten

    @AppStorage("question") var question = demo
    @AppStorage("plan") var plan = "1,2"
    @AppStorage("done") var done = ""
    @AppStorage("memo") var memo = ""

    @SceneStorage("copied") var copied = false
    @SceneStorage("confirm") var confirm = false

    // MARK: - Arbeitsplan

    var ids: [Int] {
        plan.split(separator: ",")
            .compactMap { Int($0) }
            .filter { guides.indices.contains($0) }
    }

    var checks: Set<String> {
        Set(done.split(separator: ",").map(String.init))
    }

    var total: Int {
        ids.reduce(0) {
            $0 + guides[$1].steps.count
        }
    }

    func select(_ items: [Int]) {
        plan = items.map(String.init)
            .joined(separator: ",")

        done = checks.filter {
            items.contains(
                Int($0.split(separator: "-").first ?? "") ?? -1
            )
        }
        .joined(separator: ",")
    }

    // MARK: - Plan kopieren

    func copyPlan() {
        var lines = [question]

        for i in ids {
            lines.append("\n" + guides[i].title)

            for (j, s) in guides[i].steps.enumerated() {
                lines.append(
                    (checks.contains("\(i)-\(j)") ? "☑ " : "☐ ") + s
                )
            }
        }

        lines.append("\n" + memo)

        NSPasteboard.general.clearContents()

        copied = NSPasteboard.general.setString(
            lines.joined(separator: "\n"),
            forType: .string
        )

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            copied = false
        }
    }

    // MARK: - Hauptansicht

    var body: some View {
        HStack(spacing: 0) {

            sidebar

            VStack(alignment: .leading, spacing: 16) {

                HStack {
                    Text(
                        ui(
                            "Dein Arbeitsplan",
                            "Çalışma planın"
                        )
                    )
                    .font(
                        .system(
                            size: 26,
                            weight: .bold,
                            design: .rounded
                        )
                    )

                    Spacer()

                    Button(action: copyPlan) {
                        Label(
                            copied
                            ? ui("Kopiert", "Kopyalandı")
                            : ui("Plan kopieren", "Planı kopyala"),
                            systemImage: copied
                            ? "checkmark"
                            : "doc.on.doc"
                        )
                    }
                }

                // Fortschrittsanzeige

                if total > 0 {
                    HStack {
                        ProgressView(
                            value: Double(checks.count),
                            total: Double(total)
                        )
                        .tint(teal)

                        Text(progressText)
                            .bold()
                            .foregroundStyle(teal)
                            .fixedSize(
                                horizontal: false,
                                vertical: true
                            )
                    }
                }

                // Aufgaben und Arbeitsschritte

                ScrollView {
                    VStack(spacing: 14) {

                        if ids.isEmpty {
                            Text(
                                question.isEmpty
                                ? ui(
                                    "Gib links deine Aufgabe ein oder wähle ein Aufgabenwort.",
                                    "Soldaki alana Almanca soruyu yaz veya aşağıdan bir yönerge seç."
                                )
                                : ui(
                                    "Kein Aufgabenwort im Plan. Wähle unten selbst eines aus.",
                                    "Planda henüz bir yönerge yok. Aşağıdan bir tane seç."
                                )
                            )
                            .padding()
                        }

                        ForEach(ids, id: \.self) { i in
                            section(i)
                        }

                        Menu {
                            ForEach(guides.indices, id: \.self) { i in
                                Button(guides[i].title) {
                                    select(ids + [i])
                                }
                                .disabled(ids.contains(i))
                            }
                        } label: {
                            Label(
                                ui(
                                    "Aufgabenwort hinzufügen",
                                    "Yönerge ekle"
                                ),
                                systemImage: "plus.circle"
                            )
                        }
                        .fixedSize()
                        .padding(.bottom)
                    }
                    .padding(.trailing, 10)
                }
            }
            .padding(28)
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .topLeading
            )
            .background(
                Color(
                    red: 0.95,
                    green: 0.96,
                    blue: 0.95
                )
            )
        }
        .foregroundStyle(ink)
        .tint(teal)
        .frame(minWidth: 815, minHeight: 560)
    }

    // MARK: - Seitenleiste

    var sidebar: some View {
        VStack(alignment: .leading, spacing: 14) {

            Label(
                "KlarSchritt",
                systemImage: "checkmark.square.fill"
            )
            .font(
                .system(
                    size: 23,
                    weight: .bold,
                    design: .rounded
                )
            )
            .foregroundStyle(teal)

            // Sprachauswahl

            Picker(
                ui("Sprache", "Dil"),
                selection: $language
            ) {
                Text("Deutsch").tag("de")
                Text("Türkçe").tag("tr")
            }
            .pickerStyle(.segmented)
            .labelsHidden()

            Divider()

            // Aufgabenstellung

            HStack {
                Text(
                    ui(
                        "Aufgabenstellung",
                        "Soru metni"
                    )
                )
                .font(.headline)

                Spacer()

                Button(ui("Neu", "Yeni")) {
                    confirm = true
                }
                .keyboardShortcut("n")
                .confirmationDialog(
                    ui(
                        "Aufgabe und Notizen löschen?",
                        "Soru ve notlar silinsin mi?"
                    ),
                    isPresented: $confirm,
                    titleVisibility: .visible
                ) {
                    Button(
                        ui("Alles leeren", "Tümünü sil"),
                        role: .destructive
                    ) {
                        question = ""
                        memo = ""
                        select([])
                    }

                    Button(
                        ui("Abbrechen", "İptal"),
                        role: .cancel
                    ) {}
                }
            }

            // Eingabefeld

            TextEditor(text: $question)
                .font(.system(size: 16))
                .padding(8)
                .frame(
                    minHeight: 110,
                    maxHeight: 175
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(.gray.opacity(0.35))
                )
                .accessibilityLabel(
                    ui("Aufgabenstellung", "Soru metni")
                )
                .onChange(of: question) { previous, value in
                    if detect(value) != detect(previous) {
                        select(detect(value))
                    }
                }

            // Hinweis

            Text(
                ui(
                    "Der Plan aktualisiert sich beim Schreiben. „Neu“ startet eine leere Aufgabe.",
                    "Soruyu Almanca yaz. Sen yazdıkça plan güncellenir. Yeni bir soru için “Yeni”ye tıkla."
                )
            )
            .font(.callout)
            .foregroundStyle(.secondary)

            // Notizen

            Text(
                ui(
                    "Meine Notizen",
                    "Notlarım"
                )
            )
            .font(.headline)

            TextEditor(text: $memo)
                .font(.system(size: 15))
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(.gray.opacity(0.35))
                )
                .accessibilityLabel(
                    ui("Meine Notizen", "Notlarım")
                )

            // Speicherhinweis

            Label(
                ui(
                    "Auf diesem Mac gespeichert",
                    "Bu Mac’e kaydedildi"
                ),
                systemImage: "internaldrive"
            )
            .font(.callout)
            .foregroundStyle(teal)
        }
        .padding(24)
        .frame(width: 315)
        .background(.white)
    }

    // MARK: - Aufgabenkarten

    func section(_ i: Int) -> some View {
        let g = guides[i]

        return VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text(g.title)
                    .font(
                        .system(
                            size: 20,
                            weight: .semibold
                        )
                    )
                    .foregroundStyle(teal)

                Spacer()

                Button {
                    select(ids.filter { $0 != i })
                } label: {
                    Image(systemName: "xmark.circle")
                }
                .buttonStyle(.plain)
                .help(
                    ui(
                        "Aus dem Plan entfernen",
                        "Plandan kaldır"
                    )
                )
                .accessibilityLabel(
                    ui(
                        "Aus dem Plan entfernen",
                        "Plandan kaldır"
                    )
                )
            }

            // Englische und persische Übersetzungen

            HStack {
                Text(g.en)

                Text("·")

                Text(g.fa)
                    .font(.system(size: 16))
            }
            .foregroundStyle(.secondary)

            Divider()

            // Checkliste

            ForEach(g.steps.indices, id: \.self) { j in
                let key = "\(i)-\(j)"
                let checked = checks.contains(key)

                Button {
                    var set = checks

                    if checked {
                        set.remove(key)
                    } else {
                        set.insert(key)
                    }

                    done = set.joined(separator: ",")

                } label: {
                    HStack(alignment: .top, spacing: 11) {

                        Image(
                            systemName: checked
                            ? "checkmark.circle.fill"
                            : "circle"
                        )
                        .font(.system(size: 19))
                        .foregroundStyle(
                            checked ? teal : .gray
                        )

                        Text(g.steps[j])
                            .font(.system(size: 15))
                            .strikethrough(checked)
                            .fixedSize(
                                horizontal: false,
                                vertical: true
                            )

                        Spacer()
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityValue(
                    checked
                    ? ui("Erledigt", "Tamamlandı")
                    : ui("Offen", "Tamamlanmadı")
                )
            }
        }
        .padding(20)
        .background(
            .white,
            in: RoundedRectangle(cornerRadius: 16)
        )
    }
}
