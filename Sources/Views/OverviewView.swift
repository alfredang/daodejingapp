import SwiftUI

/// 导读: introduces the book, its core ideas (核心思想总结) and modern value (当代价值).
struct OverviewView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {

                VStack(alignment: .leading, spacing: 12) {
                    Text("《道德经》")
                        .font(.system(.largeTitle, design: .serif).bold())
                    Text("又称《老子》，春秋末期老子（李耳）著，五千余字，分上下两篇：道经 37 章、德经 44 章。核心是道为本体、无为治国、上善修身、辩证处世，被称为“万经之王”。")
                        .font(.body)
                        .lineSpacing(7)
                        .foregroundStyle(.secondary)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()

                groupCard(title: "核心思想总结", icon: "circle.hexagongrid.fill", items: DaoDeJing.coreIdeas)
                groupCard(title: "当代价值", icon: "sparkles", items: DaoDeJing.modernValue)
            }
            .padding(20)
        }
        .background(Theme.background)
        .navigationTitle("导读")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func groupCard(title: String, icon: String, items: [(title: String, body: String)]) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Label(title, systemImage: icon)
                .font(.headline)
                .foregroundStyle(Theme.accent)
            ForEach(items, id: \.title) { item in
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title).font(.subheadline.weight(.semibold))
                    Text(item.body).font(.subheadline).foregroundStyle(.secondary).lineSpacing(5)
                }
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}

#Preview {
    NavigationStack { OverviewView() }
}
