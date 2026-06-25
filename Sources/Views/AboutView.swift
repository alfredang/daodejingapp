import SwiftUI

/// About tab (house style): app card, developer + link, optional source, version.
struct AboutView: View {
    private let developerURL = URL(string: "https://www.tertiaryinfotech.com")!

    private var versionString: String {
        let i = Bundle.main.infoDictionary
        let s = i?["CFBundleShortVersionString"] as? String ?? "1.0"
        let b = i?["CFBundleVersion"] as? String ?? "1"
        return "\(s) (\(b))"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // App card
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 12) {
                            Text("道")
                                .font(.system(size: 34, design: .serif).bold())
                                .foregroundStyle(.white)
                                .frame(width: 60, height: 60)
                                .background(Theme.accent, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                            VStack(alignment: .leading, spacing: 2) {
                                Text("道德经").font(.title2.bold())
                                Text("老子 · 通行本选讲").font(.subheadline).foregroundStyle(.secondary)
                            }
                        }
                        Text("《道德经》原文诵读与白话讲解。内置普通话语音朗读（离线，基于 Apple 语音合成），收录道经与德经的核心章节，分六大主题阅读。")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineSpacing(6)
                            .padding(.top, 4)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .cardSurface()

                    // Developer card
                    Text("开发者").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                    VStack(alignment: .leading, spacing: 0) {
                        Label("Tertiary Infotech Academy Pte Ltd", systemImage: "building.2.fill")
                            .padding(.vertical, 14).padding(.horizontal, 16)
                        Divider()
                        Link(destination: developerURL) {
                            Label("tertiaryinfotech.com", systemImage: "globe")
                        }
                        .padding(.vertical, 14).padding(.horizontal, 16)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .cardSurface()

                    // Source card
                    Text("内容来源").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                    VStack(alignment: .leading, spacing: 0) {
                        Label("《道德经》通行本（公有领域）", systemImage: "text.book.closed.fill")
                            .padding(.vertical, 14).padding(.horizontal, 16)
                        Divider()
                        HStack {
                            Label("语音", systemImage: "waveform")
                            Spacer()
                            Text("Apple 语音合成 · 离线").foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 14).padding(.horizontal, 16)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .cardSurface()

                    // Version row
                    HStack {
                        Text("版本")
                        Spacer()
                        Text(versionString).foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 4)
                }
                .padding(20)
            }
            .background(Theme.background)
            .navigationTitle("关于")
        }
    }
}

#Preview {
    AboutView()
}
