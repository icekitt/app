import Foundation

/// One key on the keyboard.
struct Key: Codable, Identifiable, Hashable {
    var id: String
    /// What is drawn on the key (an emoji, a kaomoji, a short word...)
    var label: String
    /// What gets typed when the key is pressed
    var insert: String
    /// Optional asset-catalog image name; when set the image is drawn instead of `label`
    var imageName: String?

    init(_ label: String, insert: String? = nil, image: String? = nil) {
        self.id = label + "|" + (image ?? "")
        self.label = label
        self.insert = insert ?? label
        self.imageName = image
    }

    init(id: String, label: String, insert: String, image: String? = nil) {
        self.id = id
        self.label = label
        self.insert = insert
        self.imageName = image
    }
}

/// A full keyboard layout + its colors, glow and sound pack.
struct KeyTheme: Codable, Identifiable, Hashable {
    var id: String
    var name: String
    var subtitle: String
    var rows: [[Key]]
    var backgroundHex: String
    var keyHex: String
    var keyHighlightHex: String
    var textHex: String

    // MARK: Sickness

    /// Color of the emissive halo around every key.
    var glowHex: String = "#3FA9FF"
    /// Lightning texture stamped over every key (additive / "plusLighter").
    var lightningAsset: String? = nil
    /// Lightning texture used for the moving wallpaper behind the keys.
    var backdropAsset: String? = nil
    /// Which sounds the keys fire: "volt" (gunshots) or "samurai" (heavier).
    var soundPack: String = "volt"
    /// Extra-neon treatment: glow + flicker + image blending on the key art.
    var emissive: Bool = false

    func keyCount() -> Int { rows.reduce(0) { $0 + $1.count } }
}
