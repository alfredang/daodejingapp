import Foundation
import AVFoundation
import Combine

/// Reads Chinese text aloud with Apple's on-device speech synthesizer (Mandarin, zh-CN).
/// Fully offline, free, and supports Classical Chinese — no network or model download.
final class SpeechManager: NSObject, ObservableObject {

    /// The chapter id currently being spoken, or nil when idle.
    @Published private(set) var speakingChapter: Int?
    @Published var rate: Float = 0.42          // 0...1, AVSpeechUtteranceDefaultSpeechRate ≈ 0.5
    @Published var pitch: Float = 1.0          // 0.5...2.0

    private let synthesizer = AVSpeechSynthesizer()

    override init() {
        super.init()
        synthesizer.delegate = self
        configureAudioSession()
    }

    var isSpeaking: Bool { speakingChapter != nil }

    func isSpeaking(_ chapterID: Int) -> Bool { speakingChapter == chapterID }

    /// Toggle playback for a chapter: speak it, or stop if it is already speaking.
    func toggle(_ text: String, chapterID: Int) {
        if speakingChapter == chapterID {
            stop()
        } else {
            speak(text, chapterID: chapterID)
        }
    }

    func speak(_ text: String, chapterID: Int) {
        synthesizer.stopSpeaking(at: .immediate)

        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = Self.mandarinVoice()
        utterance.rate = rate
        utterance.pitchMultiplier = pitch
        utterance.postUtteranceDelay = 0.1

        speakingChapter = chapterID
        synthesizer.speak(utterance)
    }

    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        speakingChapter = nil
    }

    // MARK: - Helpers

    /// Best available Mandarin voice, preferring an enhanced/premium quality voice if installed.
    private static func mandarinVoice() -> AVSpeechSynthesisVoice? {
        let zh = AVSpeechSynthesisVoice.speechVoices().filter {
            $0.language.hasPrefix("zh-CN") || $0.language.hasPrefix("zh-Hans")
        }
        if let premium = zh.first(where: { $0.quality == .premium }) { return premium }
        if let enhanced = zh.first(where: { $0.quality == .enhanced }) { return enhanced }
        return zh.first ?? AVSpeechSynthesisVoice(language: "zh-CN")
    }

    private func configureAudioSession() {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
        try? session.setActive(true)
    }
}

extension SpeechManager: AVSpeechSynthesizerDelegate {
    func speechSynthesizer(_ s: AVSpeechSynthesizer, didFinish u: AVSpeechUtterance) {
        DispatchQueue.main.async { self.speakingChapter = nil }
    }
    func speechSynthesizer(_ s: AVSpeechSynthesizer, didCancel u: AVSpeechUtterance) {
        DispatchQueue.main.async { self.speakingChapter = nil }
    }
}
