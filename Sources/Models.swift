import Foundation

/// One chapter of the 道德经 with original text and a plain-language explanation.
struct Chapter: Identifiable, Hashable {
    let number: Int          // 1...81
    let subtitle: String     // e.g. "道之本源"
    let original: String     // 原文
    let explanation: String  // 讲解

    var id: Int { number }
    var title: String { "第\(number)章" }
}

/// A thematic grouping of chapters (the six sections of the book).
struct BookSection: Identifiable, Hashable {
    let id = UUID()
    let title: String        // e.g. "一、核心总纲"
    let range: String        // e.g. "道经 1–3 章"
    let chapters: [Chapter]
}
