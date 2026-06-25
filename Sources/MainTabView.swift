import SwiftUI

/// Root bottom-tab navigation: 阅读 (reading) · 反馈 (feedback) · 关于 (about).
struct MainTabView: View {
    @StateObject private var speech = SpeechManager()
    // Screenshot affordance: SHOT_TAB=0|1|2 selects the initial tab (harmless in production).
    @State private var selection = Int(ProcessInfo.processInfo.environment["SHOT_TAB"] ?? "0") ?? 0

    var body: some View {
        TabView(selection: $selection) {
            ChapterListView()
                .tabItem { Label("阅读", systemImage: "book.fill") }
                .tag(0)

            FeedbackView()
                .tabItem { Label("反馈", systemImage: "bubble.left.and.bubble.right.fill") }
                .tag(1)

            AboutView()
                .tabItem { Label("关于", systemImage: "info.circle.fill") }
                .tag(2)
        }
        .tint(Theme.accent)
        .environmentObject(speech)
    }
}

#Preview {
    MainTabView()
}
