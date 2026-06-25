import SwiftUI

/// Feedback tab (house style): Title + Message → "Send via WhatsApp".
struct FeedbackView: View {
    private let whatsAppNumber = "6588666375"   // +65 8866 6375, country code, no "+"/spaces

    @State private var title = ""
    @State private var message = ""

    private var canSend: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            || !message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Text("欢迎提出您的建议或反馈，我们会通过 WhatsApp 收到您的留言。")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    // Title field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("标题").font(.subheadline.weight(.semibold)).foregroundStyle(.secondary)
                        TextField("例如：朗读语速建议", text: $title)
                            .textFieldStyle(.plain)
                            .padding(14)
                            .cardSurface()
                    }

                    // Message field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("内容").font(.subheadline.weight(.semibold)).foregroundStyle(.secondary)
                        ZStack(alignment: .topLeading) {
                            if message.isEmpty {
                                Text("请输入您的反馈内容…")
                                    .foregroundStyle(.secondary)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 22)
                            }
                            TextEditor(text: $message)
                                .scrollContentBackground(.hidden)
                                .frame(minHeight: 170)
                                .padding(10)
                        }
                        .cardSurface()
                    }

                    Button(action: send) {
                        Label("通过 WhatsApp 发送", systemImage: "paperplane.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)
                    .disabled(!canSend)
                }
                .padding(20)
            }
            .background(Theme.background)
            .navigationTitle("反馈")
        }
    }

    private func send() {
        var text = ""
        let t = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let m = message.trimmingCharacters(in: .whitespacesAndNewlines)
        if !t.isEmpty { text += "*\(t)*\n" }
        text += m

        var comps = URLComponents()
        comps.scheme = "https"
        comps.host = "wa.me"
        comps.path = "/\(whatsAppNumber)"
        comps.queryItems = [URLQueryItem(name: "text", value: text)]
        if let url = comps.url { UIApplication.shared.open(url) }
    }
}

#Preview {
    FeedbackView()
}
