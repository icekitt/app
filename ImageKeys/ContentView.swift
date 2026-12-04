import SwiftUI

struct ContentView: View {
    @State private var selected = 0

    private var theme: KeyTheme { ThemeLibrary.all[selected] }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(hex: theme.backgroundHex).ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        header
                        preview
                        themePicker
                        steps
                        footer
                    }
                    .padding(20)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("ImageKeys")
                .font(.system(size: 34, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(hex: theme.textHex))
            Text("A keyboard made of pictures, skulls and vibes.")
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Color(hex: theme.textHex).opacity(0.65))
        }
    }

    private var preview: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(theme.name.uppercased())
                .font(.system(size: 11, weight: .bold))
                .tracking(1.6)
                .foregroundStyle(Color(hex: theme.textHex).opacity(0.55))

            VStack(spacing: 5) {
                ForEach(Array(theme.rows.prefix(3).enumerated()), id: \.offset) { _, row in
                    HStack(spacing: 5) {
                        ForEach(Array(row.enumerated()), id: \.element.id) { _, key in
                            KeycapView(key: key, theme: theme)
                        }
                    }
                }
            }
            .padding(8)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(hex: theme.backgroundHex))
                    .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(.white.opacity(0.08)))
            )
        }
    }

    private var themePicker: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("PICK A THEME")
                .font(.system(size: 11, weight: .bold))
                .tracking(1.6)
                .foregroundStyle(Color(hex: theme.textHex).opacity(0.55))

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                ForEach(Array(ThemeLibrary.all.enumerated()), id: \.element.id) { index, item in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) { selected = index }
                    } label: {
                        VStack(alignment: .leading, spacing: 3) {
                            Text(item.name)
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(Color(hex: item.textHex))
                            Text(item.subtitle)
                                .font(.system(size: 11))
                                .foregroundStyle(Color(hex: item.textHex).opacity(0.6))
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color(hex: item.backgroundHex))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .strokeBorder(index == selected ? Color(hex: item.textHex).opacity(0.8) : .white.opacity(0.07),
                                                      lineWidth: index == selected ? 1.6 : 1)
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var steps: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("TURN IT ON")
                .font(.system(size: 11, weight: .bold))
                .tracking(1.6)
                .foregroundStyle(Color(hex: theme.textHex).opacity(0.55))

            step(1, "Settings → General → Keyboard → Keyboards → Add New Keyboard")
            step(2, "Choose ImageKeys")
            step(3, "Open any text field, tap 🌐 until ImageKeys appears")
            step(4, "Tap ‹ or › (or the theme name) to switch layouts, mid-message")
            step(5, "No Full Access needed — the keyboard never leaves your device")
        }
    }

    private func step(_ n: Int, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Text("\(n)")
                .font(.system(size: 12, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(hex: theme.backgroundHex))
                .frame(width: 22, height: 22)
                .background(Circle().fill(Color(hex: theme.textHex)))
            Text(text)
                .font(.system(size: 13))
                .foregroundStyle(Color(hex: theme.textHex).opacity(0.85))
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var footer: some View {
        Text("Keys insert emoji, text faces, quick phrases or images. Theme choice is remembered for the keyboard.")
            .font(.system(size: 11))
            .foregroundStyle(Color(hex: theme.textHex).opacity(0.4))
            .padding(.top, 6)
    }
}

/// Static keycap renderer used by the in-app preview (mirrors the real key appearance).
struct KeycapView: View {
    let key: Key
    let theme: KeyTheme

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 9, style: .continuous)
                .fill(
                    LinearGradient(colors: [Color(hex: theme.keyHex).opacity(0.9), Color(hex: theme.keyHex)],
                                   startPoint: .top, endPoint: .bottom)
                )
                .overlay(RoundedRectangle(cornerRadius: 9).strokeBorder(.white.opacity(0.1)))

            if let name = key.imageName, let ui = UIImage(named: name) {
                Image(uiImage: ui).resizable().scaledToFit().padding(4)
            } else {
                Text(key.label)
                    .font(.system(size: key.label.count > 8 ? 9 : 17))
                    .minimumScaleFactor(0.4)
                    .lineLimit(1)
                    .foregroundStyle(Color(hex: theme.textHex))
                    .padding(.horizontal, 2)
            }
        }
        .frame(height: 38)
    }
}

extension Color {
    init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        var value: UInt64 = 0
        Scanner(string: s).scanHexInt64(&value)
        self.init(.sRGB,
                  red: Double((value & 0xFF0000) >> 16) / 255,
                  green: Double((value & 0x00FF00) >> 8) / 255,
                  blue: Double(value & 0x0000FF) / 255)
    }
}
