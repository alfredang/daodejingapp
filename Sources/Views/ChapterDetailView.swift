import SwiftUI

/// Detail screen: original text (原文) on a paper surface with a read-aloud button,
/// followed by the plain-language explanation (讲解).
struct ChapterDetailView: View {
    @EnvironmentObject private var speech: SpeechManager
    let chapter: Chapter

    private var isSpeaking: Bool { speech.isSpeaking(chapter.number) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {

                // Header
                VStack(alignment: .leading, spacing: 6) {
                    Text(chapter.title)
                        .font(.system(.largeTitle, design: .serif).bold())
                    Text(chapter.subtitle)
                        .font(.title3)
                        .foregroundStyle(Theme.accent)
                }

                // 原文 card with read-aloud control
                VStack(alignment: .leading, spacing: 16) {
                    Label("原文", systemImage: "text.quote")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Text(chapter.original)
                        .font(.system(.title3, design: .serif))
                        .lineSpacing(10)
                        .textSelection(.enabled)

                    Button {
                        speech.toggle(chapter.original, chapterID: chapter.number)
                    } label: {
                        Label(isSpeaking ? "停止朗读" : "朗读原文",
                              systemImage: isSpeaking ? "stop.circle.fill" : "play.circle.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.scroll, in: RoundedRectangle(cornerRadius: Theme.cardCorner, style: .continuous))

                // 讲解 card
                VStack(alignment: .leading, spacing: 12) {
                    Label("讲解", systemImage: "lightbulb")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text(chapter.explanation)
                        .font(.body)
                        .lineSpacing(7)
                        .textSelection(.enabled)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()

                // Reading speed control
                VStack(alignment: .leading, spacing: 8) {
                    Label("朗读语速", systemImage: "gauge.with.dots.needle.50percent")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)
                    HStack {
                        Image(systemName: "tortoise.fill").foregroundStyle(.secondary)
                        Slider(value: $speech.rate, in: 0.30...0.60)
                            .tint(Theme.accent)
                        Image(systemName: "hare.fill").foregroundStyle(.secondary)
                    }
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()
            }
            .padding(20)
        }
        .background(Theme.background)
        .navigationTitle(chapter.title)
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear { if isSpeaking { speech.stop() } }
    }
}

#Preview {
    NavigationStack {
        ChapterDetailView(chapter: DaoDeJing.allChapters[0])
            .environmentObject(SpeechManager())
    }
}
