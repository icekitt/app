import Foundation

/// All keyboard themes. Fully offline — nothing is downloaded, nothing needs Full Access.
enum ThemeLibrary {

    static let all: [KeyTheme] = [voltSkulls, samuraiSkulls, loudTyping, skulls, skullArt, creatureFaces, kaomoji, animals, cosmic, quickPhrases]



    // MARK: - Real letters (this is where 6-7 and G live)

    static let loudTyping = KeyTheme(
        id: "typing",
        name: "LOUD TYPING",
        subtitle: "Numbers + letters. 6 then 7 screams. G says G.",
        rows: [
            [Key("1"), Key("2"), Key("3"), Key("4"), Key("5"),
             Key("6"), Key("7"), Key("8"), Key("9"), Key("0")],
            [Key("q"), Key("w"), Key("e"), Key("r"), Key("t"),
             Key("y"), Key("u"), Key("i"), Key("o"), Key("p")],
            [Key("a"), Key("s"), Key("d"), Key("f"), Key("g"),
             Key("h"), Key("j"), Key("k"), Key("l")],
            [Key("z"), Key("x"), Key("c"), Key("v"), Key("b"),
             Key("n"), Key("m"), Key("?"), Key("!")]
        ],
        backgroundHex: "#050A18",
        keyHex: "#132347",
        keyHighlightHex: "#1E3A78",
        textHex: "#F2FAFF",
        glowHex: "#2E8BFF",
        lightningAsset: "lightning_blue",
        backdropAsset: "lightning_blue",
        soundPack: "volt",
        emissive: true
    )

    // MARK: - BLUE. LIGHTNING. LOUD.

    static let voltSkulls = KeyTheme(
        id: "volt",
        name: "VOLT SKULLS",
        subtitle: "Blue skulls, maximum lightning, gunshots",
        rows: [
            [Key("💀"), Key("☠️"), Key("⚡"), Key("🌀"), Key("🩻"), Key("🥶"), Key("🔵")],
            [Key("v1", insert: "💀💀", image: "volt_skull"),
             Key("v2", insert: "⚡💀", image: "volt_skull"),
             Key("v3", insert: "☠️", image: "volt_skull"),
             Key("v4", insert: "🦴", image: "volt_skull"),
             Key("v5", insert: "⚡⚡", image: "volt_skull"),
             Key("v6", insert: "🧟", image: "volt_skull"),
             Key("v7", insert: "💀⚡", image: "volt_skull")],
            [Key("ZAP", insert: "ZAP"), Key("BZZT", insert: "BZZT"),
             Key("SHOCK", insert: "SHOCK"), Key("VOLT", insert: "VOLT"),
             Key("⚡⚡⚡", insert: "⚡⚡⚡"), Key("HIGH\nVOLTAGE", insert: "HIGH VOLTAGE"),
             Key("TESLA", insert: "TESLA")],
            [Key("💥"), Key("🔌"), Key("🔋"), Key("💀⚡💀", insert: "💀⚡💀"),
             Key("🩸"), Key("🧊"), Key("⚡💀⚡", insert: "⚡💀⚡")]
        ],
        backgroundHex: "#00081F",
        keyHex: "#0A2CC4",
        keyHighlightHex: "#1E63FF",
        textHex: "#EAF8FF",
        glowHex: "#38B6FF",
        lightningAsset: "lightning_blue",
        backdropAsset: "lightning_blue",
        soundPack: "volt",
        emissive: true
    )

    // MARK: - RED SAMURAI (unlocked by RETURN)

    static let samuraiSkulls = KeyTheme(
        id: "samurai",
        name: "RED SAMURAI",
        subtitle: "Kabuto skulls, blood lightning, heavier shells",
        rows: [
            [Key("s1", insert: "⚔️", image: "samurai_skull"),
             Key("s2", insert: "💀", image: "samurai_skull"),
             Key("s3", insert: "🗡️", image: "samurai_skull"),
             Key("s4", insert: "🔥", image: "samurai_skull"),
             Key("s5", insert: "⛩️", image: "samurai_skull"),
             Key("s6", insert: "👹", image: "samurai_skull"),
             Key("s7", insert: "🩸", image: "samurai_skull")],
            [Key("🗡️"), Key("⛩️"), Key("🏮"), Key("🔥"), Key("🩸"), Key("☠️"), Key("🐉")],
            [Key("SEPPUKU", insert: "SEPPUKU"), Key("KATANA", insert: "KATANA"),
             Key("BUSHIDO", insert: "BUSHIDO"), Key("RONIN", insert: "RONIN"),
             Key("HONOR", insert: "HONOR"), Key("切腹", insert: "切腹"),
             Key("鬼", insert: "鬼")],
            [Key("🥷"), Key("👺"), Key("🌋"), Key("🩸🗡️", insert: "🩸🗡️"),
             Key("⚔️"), Key("🏯"), Key("⚡")]
        ],
        backgroundHex: "#180000",
        keyHex: "#8C0A0A",
        keyHighlightHex: "#D41414",
        textHex: "#FFEDEA",
        glowHex: "#FF3B1F",
        lightningAsset: "lightning_red",
        backdropAsset: "lightning_red",
        soundPack: "samurai",
        emissive: true
    )

    // MARK: - Skull keys (the main event)

    static let skulls = KeyTheme(
        id: "skulls",
        name: "Skull Keys",
        subtitle: "Bone-white skulls, coffins and spiders",
        rows: [
            [Key("💀"), Key("☠️"), Key("🦴"), Key("⚰️"), Key("🪦"), Key("🕷️"), Key("🕸️")],
            [Key("🧟"), Key("🧛"), Key("👻"), Key("🎃"), Key("🩻"), Key("🖤"), Key("🥀")],
            [Key("💀💀"), Key("☠️☠️"), Key("🗡️"), Key("🔪"), Key("⚡"), Key("🌙"), Key("🔥")],
            [Key("skull", insert: "skull"), Key("bones", insert: "bones"), Key("dead", insert: "dead"),
             Key("creep", insert: "creepy"), Key("dead 💀", insert: "dead 💀"),
             Key("💀 RIP", insert: "💀 RIP"), Key("😈", insert: "😈")]
        ],
        backgroundHex: "#0D0D12",
        keyHex: "#24242E",
        keyHighlightHex: "#3A3A48",
        textHex: "#F5F2EA"
    )

    // MARK: - Image keys (drawn from the asset catalog)

    static let skullArt = KeyTheme(
        id: "skullart",
        name: "Skull Art",
        subtitle: "Painted skull keys",
        rows: [
            [Key("kes1", insert: "💀", image: "skull1"),
             Key("kes2", insert: "💀", image: "skull2"),
             Key("kes3", insert: "☠️", image: "skull3"),
             Key("keb4", insert: "💀💀", image: "skull1"),
             Key("keb5", insert: "🦴", image: "skull2"),
             Key("keb6", insert: "⚰️", image: "skull3"),
             Key("keb7", insert: "😈", image: "skull1")],
            [Key("kes8", insert: "☠️", image: "skull2"),
             Key("kes9", insert: "💀", image: "skull3"),
             Key("kes10", insert: "🕷️", image: "skull1"),
             Key("kes11", insert: "🕸️", image: "skull2"),
             Key("kes12", insert: "🩻", image: "skull3"),
             Key("kes13", insert: "🎃", image: "skull1"),
             Key("kes14", insert: "👻", image: "skull2")],
            [Key("kes15", insert: "💀", image: "skull3"),
             Key("kes16", insert: "☠️", image: "skull1"),
             Key("kes17", insert: "🦴", image: "skull2"),
             Key("kes18", insert: "⚰️", image: "skull3"),
             Key("kes19", insert: "🪦", image: "skull1"),
             Key("kes20", insert: "🧟", image: "skull2"),
             Key("kes21", insert: "🧛", image: "skull3")]
        ],
        backgroundHex: "#14060A",
        keyHex: "#2A0F16",
        keyHighlightHex: "#41161F",
        textHex: "#FFE9E4"
    )

    // MARK: - Faces

    static let creatureFaces = KeyTheme(
        id: "faces",
        name: "Faces",
        subtitle: "Every mood, one tap",
        rows: [
            [Key("😀"), Key("😂"), Key("🥹"), Key("😎"), Key("🤯"), Key("🥳"), Key("😭")],
            [Key("😅"), Key("🙃"), Key("🫠"), Key("🤔"), Key("😴"), Key("🤢"), Key("🤡")],
            [Key("😈"), Key("👽"), Key("🤖"), Key("💩"), Key("👻"), Key("🔥"), Key("✨")],
            [Key("lol", insert: "lol"), Key("omg", insert: "omg"), Key("bruh", insert: "bruh"),
             Key("no way", insert: "no way"), Key("💯", insert: "💯"), Key("🙏", insert: "🙏"),
             Key("❤️", insert: "❤️")]
        ],
        backgroundHex: "#101826",
        keyHex: "#22304A",
        keyHighlightHex: "#2E4062",
        textHex: "#F2F6FF"
    )

    // MARK: - Kaomoji

    static let kaomoji = KeyTheme(
        id: "kaomoji",
        name: "Kaomoji",
        subtitle: "Text faces that hit different",
        rows: [
            [Key("(ʘ‿ʘ)"), Key("ಠ_ಠ"), Key("(•_•)"), Key("(╯°□°）╯"), Key("¯\\_(ツ)_/¯"), Key("(◕‿◕)"), Key("( ͡° ͜ʖ ͡°)")],
            [Key("(づ｡◕‿‿◕｡)づ"), Key("(ノಠ益ಠ)ノ"), Key("ಥ_ಥ"), Key("(•̀ᴗ•́)و"), Key("(⌐■_■)"), Key("ʕ•ᴥ•ʔ"), Key("(¬‿¬)")],
            [Key("(＾▽＾)"), Key("(T_T)"), Key("(๑•́ ₃ •̀๑)"), Key("ᕕ( ᐛ )ᕗ"), Key("(ง'̀-'́)ง"), Key("(☞ﾟヮﾟ)☞"), Key("☜(ﾟヮﾟ☜)")],
            [Key("(•_•)\n( •_•)>⌐■-■\n(⌐■_■)", insert: "( •_•)\n( •_•)>⌐■-■\n(⌐■_■)"),
             Key("shrug", insert: "¯\\_(ツ)_/¯"),
             Key("table flip", insert: "(╯°□°）╯︵ ┻━┻"),
             Key("unflip", insert: "┬─┬ノ( º _ ºノ)"),
             Key("hug", insert: "(づ｡◕‿‿◕｡)づ"),
             Key("cry", insert: "ಥ_ಥ"),
             Key("lenny", insert: "( ͡° ͜ʖ ͡°)")]
        ],
        backgroundHex: "#161020",
        keyHex: "#2A1F3D",
        keyHighlightHex: "#3B2C55",
        textHex: "#F6EEFF"
    )

    // MARK: - Animals

    static let animals = KeyTheme(
        id: "animals",
        name: "Critters",
        subtitle: "Small chaotic creatures",
        rows: [
            [Key("🐶"), Key("🐱"), Key("🦊"), Key("🐻"), Key("🐼"), Key("🐨"), Key("🐯")],
            [Key("🦁"), Key("🐮"), Key("🐷"), Key("🐸"), Key("🐵"), Key("🐔"), Key("🦉")],
            [Key("🦄"), Key("🐝"), Key("🦋"), Key("🐙"), Key("🦖"), Key("🦕"), Key("🐢")],
            [Key("puppy", insert: "puppy 🐶"), Key("kitty", insert: "kitty 🐱"),
             Key("snek", insert: "snek 🐍"), Key("frog", insert: "frog 🐸"),
             Key("rawr", insert: "rawr 🦖"), Key("owo", insert: "owo"),
             Key("🫶", insert: "🫶")]
        ],
        backgroundHex: "#122019",
        keyHex: "#1F3A2C",
        keyHighlightHex: "#2B4E3C",
        textHex: "#EEFFF5"
    )

    // MARK: - Cosmic

    static let cosmic = KeyTheme(
        id: "cosmic",
        name: "Cosmic",
        subtitle: "Stars, moons and pretty symbols",
        rows: [
            [Key("✦"), Key("✧"), Key("★"), Key("☆"), Key("☾"), Key("☽"), Key("☀︎")],
            [Key("♡"), Key("♥︎"), Key("❀"), Key("✿"), Key("❖"), Key("⁂"), Key("⁂⁂")],
            [Key("⚡"), Key("🪐"), Key("🌙"), Key("⭐️"), Key("🌌"), Key("☄️"), Key("🔮")],
            [Key("┊"), Key("┆"), Key("〜"), Key("₊˚⊹"), Key("✩°｡⋆"), Key("⋆｡°✩"), Key("✦•✦")]
        ],
        backgroundHex: "#0B1020",
        keyHex: "#1B2440",
        keyHighlightHex: "#28345A",
        textHex: "#EAF0FF"
    )

    // MARK: - Quick phrases

    static let quickPhrases = KeyTheme(
        id: "phrases",
        name: "Quick Text",
        subtitle: "Whole messages in one tap",
        rows: [
            [Key("On my way!", insert: "On my way!"), Key("Running late", insert: "Running a bit late, sorry!"),
             Key("Can't talk", insert: "Can't talk right now, I'll text you later."),
             Key("Sounds good", insert: "Sounds good 👍")],
            [Key("Thank you!", insert: "Thank you so much!"), Key("No worries", insert: "No worries at all!"),
             Key("See you soon", insert: "See you soon ✨"),
             Key("One sec", insert: "One sec…")],
            [Key("What's up?", insert: "What's up?"), Key("Haha", insert: "hahaha 😂"),
             Key("Send me the address", insert: "Send me the address please"),
             Key("Call me?", insert: "Can you call me?")],
            [Key("Good morning", insert: "Good morning ☀️"), Key("Good night", insert: "Good night 🌙"),
             Key("Love you", insert: "Love you ❤️"), Key("💀", insert: "💀")]
        ],
        backgroundHex: "#1A1614",
        keyHex: "#332B25",
        keyHighlightHex: "#4A3E34",
        textHex: "#FFF6EC"
    )

    static func theme(id: String) -> KeyTheme {
        all.first { $0.id == id } ?? skulls
    }

    static func index(of id: String) -> Int {
        all.firstIndex { $0.id == id } ?? 0
    }
}
