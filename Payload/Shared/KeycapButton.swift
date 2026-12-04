import UIKit

/// A single keycap. Emissive themes get a colored halo, a lightning texture stamped
/// over the cap and a lightning flash on every press.
final class KeycapButton: UIButton {

    private let cap = CAGradientLayer()
    private let rim = CALayer()
    private let glyph = UILabel()
    private let art = UIImageView()
    private let bolt = UIImageView()
    private let boltOverlay = UIImageView()
    private let theme: KeyTheme
    private let isSpecial: Bool
    private let baseColor: UIColor

    init(key: Key, theme: KeyTheme, special: Bool = false, fontSize: CGFloat = 26) {
        self.theme = theme
        self.isSpecial = special
        self.baseColor = special ? UIColor(hex: theme.keyHighlightHex) : UIColor(hex: theme.keyHex)
        super.init(frame: .zero)

        translatesAutoresizingMaskIntoConstraints = false
        let radius: CGFloat = 11
        layer.cornerRadius = radius
        layer.cornerCurve = .continuous
        layer.masksToBounds = false
        clipsToBounds = false

        // Cap body
        cap.colors = [
            UIColor.blend(baseColor, .white, 0.28).cgColor,
            baseColor.cgColor,
            UIColor.blend(baseColor, .black, 0.45).cgColor
        ]
        cap.locations = [0, 0.55, 1]
        cap.startPoint = CGPoint(x: 0, y: 0)
        cap.endPoint = CGPoint(x: 0, y: 1)
        cap.cornerRadius = radius
        cap.cornerCurve = .continuous
        layer.insertSublayer(cap, at: 0)

        if theme.emissive {
            layer.shadowColor = UIColor(hex: theme.glowHex).cgColor
            layer.shadowRadius = 6
            layer.shadowOpacity = 0.95
            layer.shadowOffset = .zero
            rim.backgroundColor = UIColor(hex: theme.glowHex).withAlphaComponent(0.85).cgColor
        } else {
            layer.shadowColor = UIColor.black.cgColor
            layer.shadowRadius = 1
            layer.shadowOpacity = 0.28
            layer.shadowOffset = CGSize(width: 0, height: 1)
            rim.backgroundColor = UIColor.white.withAlphaComponent(0.10).cgColor
        }
        rim.cornerRadius = radius
        rim.cornerCurve = .continuous
        layer.addSublayer(rim)

        // Lightning stamped on the key (two copies flickering out of phase)
        if theme.emissive, let asset = theme.lightningAsset, let image = UIImage(named: asset) {
            for view in [bolt, boltOverlay] {
                view.image = image
                view.contentMode = .scaleAspectFill
                view.layer.compositingFilter = "lightenBlendMode"
                view.clipsToBounds = true
                view.layer.cornerRadius = radius
                view.layer.cornerCurve = .continuous
                view.alpha = 0.45
                view.translatesAutoresizingMaskIntoConstraints = false
                view.isUserInteractionEnabled = false
                addSubview(view)
                NSLayoutConstraint.activate([
                    view.leadingAnchor.constraint(equalTo: leadingAnchor),
                    view.trailingAnchor.constraint(equalTo: trailingAnchor),
                    view.topAnchor.constraint(equalTo: topAnchor),
                    view.bottomAnchor.constraint(equalTo: bottomAnchor)
                ])
            }
            bolt.alpha = 0.40
            boltOverlay.alpha = 0.28
            startFlicker(bolt, range: 0.18...0.75, speed: 0.22...0.5)
            startFlicker(boltOverlay, range: 0.10...0.55, speed: 0.13...0.34)
        }

        // Key art (image key) — blended additively so it glows on the cap
        if let imageName = key.imageName, let image = UIImage(named: imageName) {
            art.image = image
            art.contentMode = .scaleAspectFit
            art.isUserInteractionEnabled = false
            art.translatesAutoresizingMaskIntoConstraints = false
            if theme.emissive { art.layer.compositingFilter = "lightenBlendMode" }
            addSubview(art)
            NSLayoutConstraint.activate([
                art.centerXAnchor.constraint(equalTo: centerXAnchor),
                art.centerYAnchor.constraint(equalTo: centerYAnchor),
                art.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.86),
                art.heightAnchor.constraint(equalTo: art.widthAnchor)
            ])
        } else {
            glyph.text = key.label
            glyph.textAlignment = .center
            glyph.adjustsFontSizeToFitWidth = true
            glyph.minimumScaleFactor = 0.35
            glyph.numberOfLines = 1
            glyph.textColor = UIColor(hex: theme.textHex)
            glyph.font = special
                ? .systemFont(ofSize: 19, weight: .heavy)
                : .systemFont(ofSize: fontSize)
            glyph.translatesAutoresizingMaskIntoConstraints = false
            glyph.isUserInteractionEnabled = false
            if theme.emissive {
                glyph.layer.shadowColor = UIColor(hex: theme.glowHex).cgColor
                glyph.layer.shadowRadius = 3
                glyph.layer.shadowOpacity = 0.9
                glyph.layer.shadowOffset = .zero
            }
            addSubview(glyph)
            NSLayoutConstraint.activate([
                glyph.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 3),
                glyph.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -3),
                glyph.centerYAnchor.constraint(equalTo: centerYAnchor)
            ])
        }

        accessibilityLabel = key.label
        addTarget(self, action: #selector(touchDown), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(touchUp), for: [.touchUpInside, .touchUpOutside, .touchCancel, .touchDragExit])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        cap.frame = bounds
        rim.frame = bounds
        CATransaction.commit()
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: 11).cgPath
    }

    private func startFlicker(_ view: UIView, range: ClosedRange<CGFloat>, speed: ClosedRange<Double>) {
        let anim = CAKeyframeAnimation(keyPath: "opacity")
        anim.values = (0..<6).map { _ in CGFloat.random(in: range) }
        anim.keyTimes = [0, 0.17, 0.33, 0.52, 0.74, 1]
        anim.duration = Double.random(in: speed)
        anim.repeatCount = .infinity
        anim.isRemovedOnCompletion = false
        view.layer.add(anim, forKey: "flicker")
    }

    @objc private func touchDown() {
        UIView.animate(withDuration: 0.05, delay: 0, options: [.allowUserInteraction]) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }
        if theme.emissive {
            bolt.layer.removeAnimation(forKey: "flicker")
            bolt.alpha = 1.0
            rim.backgroundColor = UIColor.white.withAlphaComponent(0.95).cgColor
            layer.shadowRadius = 12
            UIKit.UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
        } else {
            alpha = 0.85
        }
    }

    @objc private func touchUp() {
        UIView.animate(withDuration: 0.16, delay: 0, options: [.allowUserInteraction, .beginFromCurrentState]) {
            self.transform = .identity
            self.alpha = 1
        }
        if theme.emissive {
            rim.backgroundColor = UIColor(hex: theme.glowHex).withAlphaComponent(0.85).cgColor
            layer.shadowRadius = 6
            UIView.animate(withDuration: 0.18) { self.bolt.alpha = 0.40 }
            startFlicker(bolt, range: 0.18...0.75, speed: 0.22...0.5)
        }
    }
}
