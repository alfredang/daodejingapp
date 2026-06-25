import Foundation

/// 《道德经》通行本选讲 — organised into the book's six thematic sections.
/// Content faithfully transcribed from the provided 全书讲解 document.
enum DaoDeJing {

    static let sections: [BookSection] = [
        BookSection(
            title: "一、核心总纲",
            range: "道经 1–3 章",
            chapters: [
                Chapter(
                    number: 1,
                    subtitle: "道之本源",
                    original: "道可道，非常道；名可名，非常名。无名天地之始，有名万物之母。故常无欲，以观其妙；常有欲，以观其徼。此两者同出而异名，同谓之玄，玄之又玄，众妙之门。",
                    explanation: "道不可言说，可言说的非永恒之道；“无”是天地本源，“有”是万物之母。有无相生、同源异名，是宇宙奥秘的总门。"
                ),
                Chapter(
                    number: 2,
                    subtitle: "辩证对立",
                    original: "天下皆知美之为美，斯恶矣；皆知善之为善，斯不善已。有无相生，难易相成，长短相形，高下相倾，音声相和，前后相随。是以圣人处无为之事，行不言之教。",
                    explanation: "美丑、善恶、有无皆相对而生，矛盾相互依存转化。圣人无为而治、不言施教，顺应自然不妄为。"
                ),
                Chapter(
                    number: 3,
                    subtitle: "无为治国",
                    original: "不尚贤，使民不争；不贵难得之货，使民不为盗；不见可欲，使民心不乱。是以圣人之治，虚其心，实其腹，弱其志，强其骨。为无为，则无不治。",
                    explanation: "不推崇名利、不激发贪欲，让百姓温饱、无欲无争。统治者无为而治，天下安定。"
                ),
            ]
        ),
        BookSection(
            title: "二、道之特性",
            range: "道经 4–13 章",
            chapters: [
                Chapter(
                    number: 4,
                    subtitle: "道之渊深",
                    original: "道冲而用之，或不盈。渊兮似万物之宗。",
                    explanation: "道空虚无形、作用无穷，是万物的本源与归宿，深邃难测。"
                ),
                Chapter(
                    number: 5,
                    subtitle: "天地不仁",
                    original: "天地不仁，以万物为刍狗；圣人不仁，以百姓为刍狗。",
                    explanation: "天地、圣人无偏爱、不干预，任万物、百姓自然生长，无为即大仁。"
                ),
                Chapter(
                    number: 8,
                    subtitle: "上善若水",
                    original: "上善若水。水善利万物而不争，处众人之所恶，故几于道。",
                    explanation: "最高的善像水，滋养万物、处下不争，最接近道的品格。"
                ),
                Chapter(
                    number: 9,
                    subtitle: "功成身退",
                    original: "持而盈之，不如其已；揣而锐之，不可长保。富贵而骄，自遗其咎。功成身退，天之道。",
                    explanation: "满则损、锐必折，富贵骄纵招祸；功成身退，符合天道自然。"
                ),
            ]
        ),
        BookSection(
            title: "三、修身境界",
            range: "道经 14–37 章",
            chapters: [
                Chapter(
                    number: 10,
                    subtitle: "抱一守柔",
                    original: "载营魄抱一，能无离乎？专气致柔，能如婴儿乎？",
                    explanation: "身心合一、守道不离；凝聚精气、至柔至和，回归婴儿般纯粹质朴。"
                ),
                Chapter(
                    number: 16,
                    subtitle: "致虚守静",
                    original: "致虚极，守静笃。万物并作，吾以观复。夫物芸芸，各复归其根。归根曰静，静曰复命。复命曰常，知常曰明。",
                    explanation: "极致虚空、坚守宁静，观察万物循环归根。归根是静，静归本性，知规律方为明智。"
                ),
                Chapter(
                    number: 22,
                    subtitle: "曲则全",
                    original: "曲则全，枉则直，洼则盈，敝则新，少则得，多则惑。是以圣人抱一为天下式。",
                    explanation: "委曲求全、低洼充盈、旧物更新，少取多得、贪多则迷。圣人守道（抱一），为天下准则。"
                ),
                Chapter(
                    number: 37,
                    subtitle: "无为自化",
                    original: "道常无为而无不为。侯王若能守之，万物将自化。",
                    explanation: "道无为而无所不为，顺应自然则万物自化、天下自定（道经收尾，点出无为核心）。"
                ),
            ]
        ),
        BookSection(
            title: "四、德之根基",
            range: "德经 38–44 章",
            chapters: [
                Chapter(
                    number: 38,
                    subtitle: "上德不德",
                    original: "上德不德，是以有德；下德不失德，是以无德。上德无为而无以为；下德无为而有以为。",
                    explanation: "上德之人不刻意求德，反而有德；下德刻意守德，实则无德。上德无为，下德有为。"
                ),
                Chapter(
                    number: 40,
                    subtitle: "反者道之动",
                    original: "反者道之动，弱者道之用。天下万物生于有，有生于无。",
                    explanation: "道的运动是循环往复（反），作用是柔弱不争（弱）；万物生于有，有生于无。"
                ),
                Chapter(
                    number: 44,
                    subtitle: "知足不辱",
                    original: "名与身孰亲？身与货孰多？得与亡孰病？甚爱必大费，多藏必厚亡。知足不辱，知止不殆，可以长久。",
                    explanation: "名利轻、生命重，贪爱破财、积财招祸。知足不辱、知止不危，方能长久。"
                ),
            ]
        ),
        BookSection(
            title: "五、治国用兵",
            range: "德经 45–67 章",
            chapters: [
                Chapter(
                    number: 45,
                    subtitle: "大成若缺",
                    original: "大成若缺，其用不弊。大盈若冲，其用不穷。大直若屈，大巧若拙，大辩若讷。",
                    explanation: "完美似残缺、充盈似空虚，最直似曲、最巧似拙、最辩似讷，内敛守拙方为大用。"
                ),
                Chapter(
                    number: 57,
                    subtitle: "以正治国",
                    original: "以正治国，以奇用兵，以无事取天下。吾何以知其然哉？以此：天下多忌讳，而民弥贫；民多利器，国家滋昏；人多伎巧，奇物滋起；法令滋彰，盗贼多有。",
                    explanation: "正道治国、奇术用兵、无为取天下。禁忌多则民贫、利器多则国乱、法令严则盗多，无为是根本。"
                ),
                Chapter(
                    number: 60,
                    subtitle: "治大国若烹小鲜",
                    original: "治大国，若烹小鲜。以道莅天下，其鬼不神；非其鬼不神，其神不伤人；非其神不伤人，圣人亦不伤人。",
                    explanation: "治大国如煎小鱼，不可频繁翻动（扰民）。以道治天下，鬼神不害、圣人不扰，百姓自安。"
                ),
                Chapter(
                    number: 67,
                    subtitle: "我有三宝",
                    original: "我有三宝，持而保之：一曰慈，二曰俭，三曰不敢为天下先。慈故能勇，俭故能广，不敢为天下先，故能成器长。",
                    explanation: "圣人有三宝：慈爱、节俭、谦下不争。慈爱则勇、节俭则广、谦下则为万物之长。"
                ),
            ]
        ),
        BookSection(
            title: "六、处世智慧",
            range: "德经 68–81 章",
            chapters: [
                Chapter(
                    number: 71,
                    subtitle: "知不知",
                    original: "知不知，尚矣；不知知，病也。圣人不病，以其病病。夫唯病病，是以不病。",
                    explanation: "知而不自满（知不知）是高明；无知却自以为知是弊病。圣人正视弊病，故无弊病。"
                ),
                Chapter(
                    number: 78,
                    subtitle: "柔弱胜刚强",
                    original: "天下莫柔弱于水，而攻坚强者莫之能胜，以其无以易之。弱之胜强，柔之胜刚，天下莫不知，莫能行。",
                    explanation: "水至柔却能克刚，柔弱胜刚强是普遍规律，知易行难，贵在践行。"
                ),
                Chapter(
                    number: 80,
                    subtitle: "小国寡民",
                    original: "小国寡民，使有什伯之器而不用，使民重死而不远徙。虽有舟舆，无所乘之；虽有甲兵，无所陈之。使民复结绳而用之。甘其食，美其服，安其居，乐其俗。",
                    explanation: "理想社会：国家小、人口少，器具不用、百姓安居、民风淳朴，回归自然简朴生活。"
                ),
                Chapter(
                    number: 81,
                    subtitle: "全书总结",
                    original: "信言不美，美言不信。善者不辩，辩者不善。知者不博，博者不知。圣人不积，既以为人，己愈有；既以与人，己愈多。天之道，利而不害；圣人之道，为而不争。",
                    explanation: "真话不华丽、善辩非善人、智者不炫耀。圣人不积私，助人愈有、予人愈多。天道利万物而不害，圣人顺道而为、不争名利（全书核心收尾）。"
                ),
            ]
        ),
    ]

    /// Flat list of every chapter, ordered.
    static let allChapters: [Chapter] = sections.flatMap(\.chapters)

    /// 核心思想总结 — bullet themes for the reader's overview.
    static let coreIdeas: [(title: String, body: String)] = [
        ("道为本体", "道是宇宙本源、万物规律，无形无名、无为无不为。"),
        ("无为而治", "治国、修身皆顺应自然、不妄为、不扰民，无为即大作为。"),
        ("上善若水", "处下不争、柔而克刚、滋养万物，是处世最高境界。"),
        ("辩证思维", "有无、难易、强弱相互转化，曲全、洼盈、少得，守柔守拙方长久。"),
        ("知足不辱", "轻名利、重生命、知止不贪，方能安身立命、长治久安。"),
    ]

    /// 当代价值 — how the text applies today.
    static let modernValue: [(title: String, body: String)] = [
        ("个人", "放下执念、心态平和、不争不抢、知足常乐，缓解焦虑、回归本心。"),
        ("企业", "顺势而为、低调务实、以人为本、不贪扩张，行稳致远。"),
        ("社会", "简政放权、减少干预、尊重规律、和谐共生，实现可持续发展。"),
    ]
}
