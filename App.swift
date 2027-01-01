import SwiftUI
import AppKit
import UniformTypeIdentifiers

@main
struct KlarSchritt: App {
    var body: some Scene {
        Window("KlarSchritt", id: "main") {
            Desk()
        }
        .defaultSize(width: 990, height: 680)
    }
}

let demo = "Vergleiche die Ziele der beiden Figuren und begründe, welche Entscheidung du überzeugender findest."

struct Desk: View {

    @AppStorage("appearance") private var appearance = "system"
    @AppStorage("readingSize") private var readingSize = 15
    @Environment(\.colorScheme) private var scheme
    @SceneStorage("showSettings") private var showSettings = false
    @SceneStorage("resetRequested") private var resetRequested = false
    @SceneStorage("saveError") private var saveError: String?

    private var size: CGFloat { CGFloat(readingSize) }
    private var teal: Color {
        scheme == .dark ? Color(red: 0.39, green: 0.87, blue: 0.78)
                        : Color(red: 0.03, green: 0.39, blue: 0.35)
    }
    private var paper: Color {
        scheme == .dark ? Color(white: 0.16) : .white
    }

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

    var planText: String {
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

        return lines.joined(separator: "\n")
    }

    private func savePlan() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.plainText]
        panel.nameFieldStringValue = "KlarSchritt.txt"
        panel.canCreateDirectories = true
        guard panel.runModal() == .OK, let url = panel.url else { return }
        do {
            try planText.write(to: url, atomically: true, encoding: .utf8)
        } catch {
            saveError = error.localizedDescription
        }
    }

    func copyPlan() {
        NSPasteboard.general.clearContents()

        copied = NSPasteboard.general.setString(
            planText,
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
            .background(scheme == .dark ? Color(white: 0.10) : Color(red: 0.95, green: 0.96, blue: 0.95))
        }
        .foregroundStyle(Color.primary)
        .tint(teal)
        .frame(minWidth: 815, minHeight: 560)
        .preferredColorScheme(appearance == "system" ? nil : (appearance == "dark" ? .dark : .light))
        .toolbar {
            ToolbarItemGroup {
                Button(action: savePlan) {
                    Label(ui("Plan speichern", "Planı kaydet"), systemImage: "square.and.arrow.down")
                }
                .help(ui("Plan als Textdatei speichern", "Planı metin dosyası olarak kaydet"))
                .keyboardShortcut("s")
                Button { resetRequested = true } label: {
                    Label(ui("Häkchen zurücksetzen", "İşaretleri kaldır"), systemImage: "arrow.counterclockwise")
                }
                .help(ui("Häkchen zurücksetzen", "İşaretleri kaldır"))
                .disabled(checks.isEmpty)
                .confirmationDialog(ui("Alle Häkchen entfernen?", "Tüm işaretler kaldırılsın mı?"),
                                    isPresented: $resetRequested, titleVisibility: .visible) {
                    Button(ui("Zurücksetzen", "Sıfırla"), role: .destructive) { done = "" }
                    Button(ui("Abbrechen", "İptal"), role: .cancel) {}
                } message: {
                    Text(ui("Aufgabe, Karten und Notizen bleiben erhalten.", "Soru, kartlar ve notlar korunur."))
                }
                Button { showSettings.toggle() } label: {
                    Label(ui("Darstellung", "Görünüm"), systemImage: "textformat.size")
                }
                .help(ui("Design und Schriftgröße", "Tema ve yazı boyutu"))
                .popover(isPresented: $showSettings) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(ui("Darstellung", "Görünüm")).font(.headline)
                        Picker(ui("Design", "Tema"), selection: $appearance) {
                            Text(ui("System", "Sistem")).tag("system")
                            Text(ui("Hell", "Açık")).tag("light")
                            Text(ui("Dunkel", "Koyu")).tag("dark")
                        }.pickerStyle(.segmented).labelsHidden()
                        Stepper(ui("Schriftgröße", "Yazı boyutu") + " · \(readingSize) pt",
                                value: $readingSize, in: 13...24)
                        Text(ui("Dein Arbeitsplan", "Çalışma planın")).font(.system(size: size))
                        Button(ui("Standardgröße", "Varsayılan boyut")) { readingSize = 15 }
                    }.frame(width: 260).padding(20)
                }
            }
        }
        .alert(ui("Speichern fehlgeschlagen", "Kaydedilemedi"),
               isPresented: Binding(get: { saveError != nil }, set: { if !$0 { saveError = nil } })) {
            Button(ui("OK", "Tamam")) { saveError = nil }
        } message: { Text(saveError ?? "") }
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
                .font(.system(size: size))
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
                .frame(minHeight: 60)
                .font(.system(size: size))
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
        .background(paper)
    }

    // MARK: - Aufgabenkarten

    func section(_ i: Int) -> some View {
        let g = guides[i]

        return VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text(g.title)
                    .font(
                        .system(
                            size: size + 5,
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

            VStack(alignment: .leading, spacing: 4) {
                Text(g.en).font(.system(size: size))



                Text(g.fa)
                    .font(.system(size: size))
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
                            .font(.system(size: size))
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
            paper,
            in: RoundedRectangle(cornerRadius: 16)
        )
    }
}
