# 道德经 · Dao De Jing

A native **iOS / iPhone** reading app for Laozi's **《道德经》(Tao Te Ching)** — the original
classical-Chinese text with plain-language explanations and **offline Mandarin text-to-speech**.

Built with **SwiftUI**, fully offline, collects no data, no account required.

## Download

**[Download 道德经 · Dao De Jing on the App Store](https://apps.apple.com/app/dao-de-jing-%E9%81%93%E5%BE%B7%E7%BB%8F/id6784239162)**

<a href="https://apps.apple.com/app/dao-de-jing-%E9%81%93%E5%BE%B7%E7%BB%8F/id6784239162">
  <img src="https://developer.apple.com/assets/elements/badges/download-on-the-app-store.svg" alt="Download on the App Store" height="52">
</a>

![Dao De Jing — chapter list](screenshot.png)

## Features

- **诵读 / Read** — core chapters of the 通行本 (received text), grouped into the book's six
  themes: 核心总纲 · 道之特性 · 修身境界 · 德之根基 · 治国用兵 · 处世智慧.
- **原文 + 讲解** — each chapter shows the classical original alongside an easy-to-read
  modern Chinese explanation.
- **朗读 / Read aloud** — built-in **Mandarin (zh-CN) speech** via Apple's on-device
  `AVSpeechSynthesizer`, with an adjustable reading-speed slider. Works entirely offline.
- **导读 / Overview** — a guided introduction to the book's core ideas (核心思想) and its
  modern-day value (当代价值).
- **House-style bottom navigation** — 阅读 (Read) · 反馈 (Feedback, via WhatsApp) ·
  关于 (About).

## Screenshots

| Read | Chapter (read-aloud) | Chapter | About |
|------|----------------------|---------|-------|
| ![Read](screenshots/iphone67/01-home.png) | ![Chapter 1](screenshots/iphone67/02-chapter1.png) | ![Chapter 8](screenshots/iphone67/03-chapter8.png) | ![About](screenshots/iphone67/04-about.png) |

## Tech Stack

- **SwiftUI** (iOS 16+), `TabView` + `NavigationStack`
- **AVFoundation** — `AVSpeechSynthesizer` for offline Mandarin TTS
- **XcodeGen** — the Xcode project is generated from [`project.yml`](project.yml)
- A central `Theme` of semantic color tokens for automatic light/dark mode

## Project Structure

```
Sources/
  DaoDeJingApp.swift      App entry point
  MainTabView.swift       Root bottom-tab navigation (Read / Feedback / About)
  Theme.swift             Semantic color tokens + card surface
  Models.swift            Chapter & BookSection models
  ChapterData.swift       The 道德经 content (original text + explanations)
  SpeechManager.swift     AVSpeechSynthesizer wrapper (zh-CN, speed/pitch)
  Views/                  ChapterList, ChapterDetail, Overview, Feedback, About
Resources/                Info.plist, Assets, PrivacyInfo.xcprivacy
scripts/                  App Store Connect submission tooling (signing, upload, metadata)
```

## Build & Run

Requires Xcode 16+ and [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`).

```bash
xcodegen generate
open DaoDeJing.xcodeproj
# ⌘R on an iPhone simulator or device
```

Or build from the command line:

```bash
xcodegen generate
xcodebuild -scheme DaoDeJing -destination 'platform=iOS Simulator,name=iPhone 17' build
```

## Content & Privacy

- The 《道德经》 text is in the **public domain**; the explanations are original editorial content.
- The app **collects no data**, requires **no account**, and runs **fully offline**
  (declared via [`Resources/PrivacyInfo.xcprivacy`](Resources/PrivacyInfo.xcprivacy)).

## Acknowledgements

Developed by **[Tertiary Infotech Academy Pte Ltd](https://www.tertiaryinfotech.com)**.
