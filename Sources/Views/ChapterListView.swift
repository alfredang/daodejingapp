import SwiftUI

/// Home tab: the table of contents, grouped into the book's six sections,
/// with an overview header introducing 《道德经》.
struct ChapterListView: View {
    @EnvironmentObject private var speech: SpeechManager
    @State private var path: [Chapter] = []

    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section {
                    NavigationLink {
                        OverviewView()
                    } label: {
                        OverviewRow()
                    }
                }

                ForEach(DaoDeJing.sections) { section in
                    Section {
                        ForEach(section.chapters) { chapter in
                            NavigationLink(value: chapter) {
                                ChapterRow(chapter: chapter)
                            }
                        }
                    } header: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(section.title)
                            Text(section.range)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .textCase(nil)
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("道德经")
            .navigationDestination(for: Chapter.self) { chapter in
                ChapterDetailView(chapter: chapter)
            }
            .onAppear {
                // Screenshot affordance: SHOT_CHAPTER=<n> deep-links to that chapter.
                if let n = ProcessInfo.processInfo.environment["SHOT_CHAPTER"].flatMap(Int.init),
                   let ch = DaoDeJing.allChapters.first(where: { $0.number == n }), path.isEmpty {
                    path = [ch]
                }
            }
        }
    }
}

private struct ChapterRow: View {
    @EnvironmentObject private var speech: SpeechManager
    let chapter: Chapter

    var body: some View {
        HStack(spacing: 14) {
            Text("\(chapter.number)")
                .font(.system(.headline, design: .serif))
                .foregroundStyle(Theme.accent)
                .frame(width: 34, height: 34)
                .background(Theme.accent.opacity(0.12), in: Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(chapter.subtitle)
                    .font(.headline)
                Text(chapter.original)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 4)

            if speech.isSpeaking(chapter.number) {
                let icon = Image(systemName: "speaker.wave.2.fill")
                    .foregroundStyle(Theme.accent)
                if #available(iOS 17.0, *) {
                    icon.symbolEffect(.variableColor.iterative, options: .repeating)
                } else {
                    icon
                }
            }
        }
        .padding(.vertical, 4)
    }
}

private struct OverviewRow: View {
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "book.closed.fill")
                .font(.title3)
                .foregroundStyle(Theme.accent)
                .frame(width: 34, height: 34)
                .background(Theme.accent.opacity(0.12), in: Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text("导读 · 核心思想").font(.headline)
                Text("五千余字，万经之王").font(.subheadline).foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ChapterListView().environmentObject(SpeechManager())
}
