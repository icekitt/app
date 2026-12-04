import UIKit

/// Full-throttle image keyboard: blue lightning skulls by default, red samurai
/// skulls when you hit RETURN. Every key fires a gunshot.
final class KeyboardViewController: UIInputViewController {

    private let defaults = UserDefaults.standard
    private var themeIndex = 0
    private var theme: KeyTheme { ThemeLibrary.all[themeIndex] }
    private var muted = false

    private let root = UIStackView()
    private let topBar = UIStackView()
    private let themeButton = UIButton(type: .system)
    private let muteButton = UIButton(type: .system)
    private let gridStack = UIStackView()
    private let bottomBar = UIStackView()
    private let globeButton = UIButton(type: .system)
    private var heightConstraint: NSLayoutConstraint!

    private var lastTyped = ""
    private var backdrop: LightningBackdrop?
    private let flashView = UIView()

    // MARK: Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        muted = defaults.bool(forKey: "muted")
        themeIndex = min(max(defaults.integer(forKey: "themeIndex"), 0), ThemeLibrary.all.count - 1)
        SoundBoard.shared.warmUp()
        buildChrome()
        applyTheme()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        applyTheme()
        SoundBoard.shared.warmUp()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let target: CGFloat = view.bounds.width > 400 ? 300 : 272
        if heightConstraint.constant != target {
            heightConstraint.constant = target
            view.setNeedsUpdateConstraints()
        }
    }

    // MARK: Chrome

    private func buildChrome() {
        // backdrop lives behind everything
        let bg = LightningBackdrop(asset: theme.backdropAsset, glow: UIColor(hex: theme.glowHex))
        bg.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bg)
        NSLayoutConstraint.activate([
            bg.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bg.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bg.topAnchor.constraint(equalTo: view.topAnchor),
            bg.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        backdrop = bg

        root.axis = .vertical
        root.spacing = 6
        root.alignment = .fill
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)
        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 6),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -6),
            root.topAnchor.constraint(equalTo: view.topAnchor, constant: 6),
            root.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])

        heightConstraint = view.heightAnchor.constraint(equalToConstant: 272)
        heightConstraint.priority = .defaultHigh
        heightConstraint.isActive = true

        topBar.axis = .horizontal
        topBar.distribution = .fill
        topBar.alignment = .center
        topBar.spacing = 4
        topBar.heightAnchor.constraint(equalToConstant: 30).isActive = true

        let prev = miniButton("‹")
        prev.addTarget(self, action: #selector(previousTheme), for: .touchUpInside)
        let next = miniButton("›")
        next.addTarget(self, action: #selector(nextTheme), for: .touchUpInside)

        themeButton.titleLabel?.font = .systemFont(ofSize: 13, weight: .heavy)
        themeButton.contentHorizontalAlignment = .center
        themeButton.addTarget(self, action: #selector(nextTheme), for: .touchUpInside)

        muteButton.titleLabel?.font = .systemFont(ofSize: 15)
        muteButton.widthAnchor.constraint(equalToConstant: 34).isActive = true
        muteButton.addTarget(self, action: #selector(toggleMute), for: .touchUpInside)

        let dismiss = UIButton(type: .system)
        dismiss.setImage(UIImage(systemName: "keyboard.chevron.compact.down"), for: .normal)
        dismiss.addTarget(self, action: #selector(hideKeyboard), for: .touchUpInside)
        dismiss.widthAnchor.constraint(equalToConstant: 30).isActive = true

        topBar.addArrangedSubview(prev)
        topBar.addArrangedSubview(themeButton)
        topBar.addArrangedSubview(next)
        topBar.addArrangedSubview(muteButton)
        topBar.addArrangedSubview(dismiss)

        gridStack.axis = .vertical
        gridStack.distribution = .fillEqually
        gridStack.spacing = 6

        bottomBar.axis = .horizontal
        bottomBar.distribution = .fill
        bottomBar.spacing = 6
        bottomBar.heightAnchor.constraint(equalToConstant: 46).isActive = true

        globeButton.setTitle("🌐", for: .normal)
        globeButton.titleLabel?.font = .systemFont(ofSize: 20)
        globeButton.widthAnchor.constraint(equalToConstant: 44).isActive = true
        globeButton.addTarget(self, action: #selector(advanceToNextInputMode), for: .touchUpInside)

        let space = flatButton("⚡  space  ⚡", font: .systemFont(ofSize: 15, weight: .heavy))
        space.addTarget(self, action: #selector(insertSpace), for: .touchUpInside)

        let del = flatButton("⌫", font: .systemFont(ofSize: 22))
        del.widthAnchor.constraint(equalToConstant: 46).isActive = true
        del.addTarget(self, action: #selector(deleteBackward), for: .touchUpInside)

        let ret = flatButton("RETURN", font: .systemFont(ofSize: 14, weight: .black))
        ret.widthAnchor.constraint(equalToConstant: 82).isActive = true
        ret.addTarget(self, action: #selector(insertNewline), for: .touchUpInside)

        bottomBar.addArrangedSubview(globeButton)
        bottomBar.addArrangedSubview(space)
        bottomBar.addArrangedSubview(del)
        bottomBar.addArrangedSubview(ret)

        root.addArrangedSubview(topBar)
        root.addArrangedSubview(gridStack)
        root.addArrangedSubview(bottomBar)

        // white-out flash for RETURN
        flashView.backgroundColor = .white
        flashView.alpha = 0
        flashView.isUserInteractionEnabled = false
        flashView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(flashView)
        NSLayoutConstraint.activate([
            flashView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            flashView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            flashView.topAnchor.constraint(equalTo: view.topAnchor),
            flashView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func miniButton(_ title: String) -> UIButton {
        let b = UIButton(type: .system)
        b.setTitle(title, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 22, weight: .heavy)
        b.widthAnchor.constraint(equalToConstant: 30).isActive = true
        return b
    }

    private func flatButton(_ title: String, font: UIFont) -> UIButton {
        let b = UIButton(type: .system)
        b.setTitle(title, for: .normal)
        b.titleLabel?.font = font
        b.layer.cornerRadius = 10
        b.layer.cornerCurve = .continuous
        return b
    }

    // MARK: Theme

    private func applyTheme() {
        themeIndex = min(max(themeIndex, 0), ThemeLibrary.all.count - 1)
        view.backgroundColor = UIColor(hex: theme.backgroundHex)
        backdrop?.update(asset: theme.backdropAsset, glow: UIColor(hex: theme.glowHex))
        rebuildKeys()
    }

    private func applyColors() {
        let accent = UIColor(hex: theme.textHex)
        let glow = UIColor(hex: theme.glowHex)

        themeButton.setTitle("\(theme.name)", for: .normal)
        themeButton.setTitleColor(accent, for: .normal)
        themeButton.layer.shadowColor = glow.cgColor
        themeButton.layer.shadowRadius = 5
        themeButton.layer.shadowOpacity = 0.9
        themeButton.layer.shadowOffset = .zero

        muteButton.setTitle(muted ? "🔇" : "🔊", for: .normal)

        for button in topBar.arrangedSubviews.compactMap({ $0 as? UIButton }) {
            button.tintColor = accent
        }
        globeButton.tintColor = accent
        globeButton.setTitleColor(accent, for: .normal)

        for b in bottomBar.arrangedSubviews.compactMap({ $0 as? UIButton }) where b !== globeButton {
            b.backgroundColor = UIColor(hex: theme.keyHex)
            b.setTitleColor(accent, for: .normal)
            b.layer.borderWidth = theme.emissive ? 1 : 0
            b.layer.borderColor = glow.withAlphaComponent(0.7).cgColor
            b.layer.shadowColor = glow.cgColor
            b.layer.shadowRadius = theme.emissive ? 5 : 0
            b.layer.shadowOpacity = theme.emissive ? 0.9 : 0
            b.layer.shadowOffset = .zero
        }
        globeButton.alpha = needsInputModeSwitchKey ? 1 : 0
        globeButton.isUserInteractionEnabled = needsInputModeSwitchKey
    }

    private func rebuildKeys() {
        gridStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        for (rowIndex, row) in theme.rows.enumerated() {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.distribution = .fillEqually
            rowStack.spacing = 5

            for (keyIndex, key) in row.enumerated() {
                let fontSize: CGFloat = key.label.count > 8 ? 11 : (key.imageName != nil ? 12 : 24)
                let keyButton = KeycapButton(key: key, theme: theme, fontSize: fontSize)
                keyButton.tag = rowIndex * 100 + keyIndex
                keyButton.addTarget(self, action: #selector(insertKey(_:)), for: .touchUpInside)
                rowStack.addArrangedSubview(keyButton)
            }
            gridStack.addArrangedSubview(rowStack)
        }
        applyColors()
    }

    // MARK: Typing

    @objc private func insertKey(_ sender: KeycapButton) {
        let row = sender.tag / 100
        let col = sender.tag % 100
        guard theme.rows.indices.contains(row), theme.rows[row].indices.contains(col) else { return }
        let typed = theme.rows[row][col].insert
        textDocumentProxy.insertText(typed)
        respond(to: typed)
    }

    /// 6 → 7 screams "SIXTY SEVEN". G says "G". Everything else is gunfire.
    private func respond(to typed: String) {
        let previous = lastTyped
        lastTyped = typed
        guard !muted else { return }

        let lower = typed.lowercased()
        let context = textDocumentProxy.documentContextBeforeInput ?? ""
        let isSeven = lower == "7"
        let screamed67 = isSeven && (previous == "6" || context.hasSuffix("67"))

        if screamed67 {
            scream()
            return
        }
        if lower == "g" {
            sayLetterG()
            return
        }
        fire(theme.soundPack == "samurai" ? .samurai : .volt)
    }

    private func scream() {
        SoundBoard.shared.play("scream_67", rate: 1.0, volume: 1.0)
        SoundBoard.shared.play("shot1", rate: 0.8, volume: 0.9)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            SoundBoard.shared.play("powerup2", rate: 0.9, volume: 0.7)
        }
        flash(color: UIColor(red: 1, green: 0.15, blue: 0.1, alpha: 1), strength: 0.85)
        // little killer shake
        UIView.animate(withDuration: 0.05, animations: {
            self.gridStack.transform = CGAffineTransform(translationX: -6, y: 0)
        }, completion: { _ in
            UIView.animate(withDuration: 0.05, animations: {
                self.gridStack.transform = CGAffineTransform(translationX: 6, y: 0)
            }, completion: { _ in
                UIView.animate(withDuration: 0.08) { self.gridStack.transform = .identity }
            })
        })
    }

    private func sayLetterG() {
        SoundBoard.shared.play("voice_g", rate: 1.0, volume: 1.0)
        SoundBoard.shared.play("shot3", rate: 1.3, volume: 0.45)
        flash(color: UIColor(red: 0.2, green: 0.7, blue: 1, alpha: 1), strength: 0.45)
    }

    private func flash(color: UIColor, strength: CGFloat) {
        flashView.backgroundColor = color
        flashView.alpha = strength
        UIView.animate(withDuration: 0.3, delay: 0, options: [.curveEaseOut]) {
            self.flashView.alpha = 0
        }
    }

    private enum Blast { case volt, samurai }

    private func fire(_ kind: Blast) {
        guard !muted else { return }
        switch kind {
        case .volt:
            SoundBoard.shared.fireGunshot(loudness: 1.0)
        case .samurai:
            SoundBoard.shared.fireGunshot(loudness: 1.0)
            if Float.random(in: 0...1) < 0.3 { SoundBoard.shared.play("shot2", rate: 0.7, volume: 1.0) }
        }
    }

    @objc private func nextTheme() {
        themeIndex = (themeIndex + 1) % ThemeLibrary.all.count
        persistAndApply(playSwitch: true)
    }

    @objc private func previousTheme() {
        themeIndex = (themeIndex - 1 + ThemeLibrary.all.count) % ThemeLibrary.all.count
        persistAndApply(playSwitch: true)
    }

    private func persistAndApply(playSwitch: Bool) {
        defaults.set(themeIndex, forKey: "themeIndex")
        applyTheme()
        guard playSwitch, !muted else { return }
        let isRed = theme.id == "samurai"
        SoundBoard.shared.play(isRed ? "switch_red" : "switch_blue", rate: 1.0, volume: 1.0)
        SoundBoard.shared.play("powerup1", rate: isRed ? 0.85 : 1.15, volume: 0.9)
    }

    /// RETURN: types a newline, blows the room apart, and flips to RED SAMURAI.
    @objc private func insertNewline() {
        textDocumentProxy.insertText("\n")

        let goingRed = theme.id != "samurai"
        let target = goingRed ? ThemeLibrary.index(of: "samurai") : ThemeLibrary.index(of: "volt")
        themeIndex = target
        defaults.set(themeIndex, forKey: "themeIndex")

        if !muted {
            SoundBoard.shared.play("enter", rate: 1.0, volume: 1.0)
            SoundBoard.shared.play("shot2", rate: 0.75, volume: 1.0)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                SoundBoard.shared.play(goingRed ? "switch_red" : "switch_blue", rate: 1.0, volume: 1.0)
                SoundBoard.shared.play("powerup2", rate: goingRed ? 0.9 : 1.2, volume: 1.0)
            }
        }

        // white-out, then the new theme slams in
        lastTyped = ""
        flash(color: goingRed ? UIColor(red: 1, green: 0.25, blue: 0.15, alpha: 1) : .white, strength: 0.9)
        rebuildKeysAfterFlash()
    }

    private func rebuildKeysAfterFlash() {
        gridStack.alpha = 0
        gridStack.transform = CGAffineTransform(scaleX: 1.06, y: 1.06)
        applyTheme()
        UIView.animate(withDuration: 0.22, delay: 0.03, options: [.curveEaseOut]) {
            self.gridStack.alpha = 1
            self.gridStack.transform = .identity
        }
    }

    @objc private func toggleMute() {
        muted.toggle()
        defaults.set(muted, forKey: "muted")
        applyColors()
        if !muted { SoundBoard.shared.play("powerup1", rate: 1.05, volume: 1.0) }
    }

    @objc private func hideKeyboard() {
        dismissKeyboard()
    }

    @objc private func insertSpace() {
        textDocumentProxy.insertText(" ")
        lastTyped = " "
        guard !muted else { return }
        SoundBoard.shared.play("shot3", rate: Float.random(in: 1.0...1.3), volume: 0.85)
    }

    @objc private func deleteBackward() {
        textDocumentProxy.deleteBackward()
        lastTyped = ""
        guard !muted else { return }
        SoundBoard.shared.play("shot1", rate: Float.random(in: 1.25...1.55), volume: 0.8)
    }
}

// MARK: - Backdrop

/// The moving lightning wallpaper behind the keys. Two additive copies flicker
/// out of phase: cheap, gaudy, exactly the brief.
final class LightningBackdrop: UIView {

    private let gradient = CAGradientLayer()
    private var bolts: [UIImageView] = []
    private let tintLayer = CALayer()

    init(asset: String?, glow: UIColor) {
        super.init(frame: .zero)
        backgroundColor = .clear
        isUserInteractionEnabled = false
        clipsToBounds = true

        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 0, y: 1)
        layer.addSublayer(gradient)

        tintLayer.backgroundColor = glow.withAlphaComponent(0.22).cgColor
        layer.addSublayer(tintLayer)

        guard let asset, let image = UIImage(named: asset) else { return }
        for index in 0..<2 {
            let view = UIImageView(image: image)
            view.contentMode = .scaleAspectFill
            view.clipsToBounds = true
            view.layer.compositingFilter = "lightenBlendMode"
            view.alpha = index == 0 ? 0.55 : 0.35
            addSubview(view)
            bolts.append(view)

            let flicker = CAKeyframeAnimation(keyPath: "opacity")
            flicker.values = [0.25, 0.85, 0.35, 1.0, 0.45, 0.7]
            flicker.keyTimes = [0, 0.15, 0.3, 0.45, 0.7, 1]
            flicker.duration = index == 0 ? 0.9 : 1.35
            flicker.repeatCount = .infinity
            flicker.timeOffset = index == 0 ? 0 : 0.4
            view.layer.add(flicker, forKey: "flicker")

            let drift = CABasicAnimation(keyPath: "transform.scale")
            drift.fromValue = 1.0
            drift.toValue = 1.08
            drift.duration = index == 0 ? 7 : 9
            drift.autoreverses = true
            drift.repeatCount = .infinity
            view.layer.add(drift, forKey: "drift")
        }
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func update(asset: String?, glow: UIColor) {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        tintLayer.backgroundColor = glow.withAlphaComponent(0.22).cgColor
        gradient.colors = [UIColor.black.withAlphaComponent(0.35).cgColor,
                           UIColor.black.withAlphaComponent(0.72).cgColor]
        CATransaction.commit()
        guard let asset, let image = UIImage(named: asset) else { return }
        for view in bolts { view.image = image }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        gradient.frame = bounds
        tintLayer.frame = bounds
        for (i, view) in bolts.enumerated() {
            view.frame = bounds.insetBy(dx: i == 0 ? -20 : -6, dy: i == 0 ? -20 : -6)
        }
        CATransaction.commit()
    }
}
