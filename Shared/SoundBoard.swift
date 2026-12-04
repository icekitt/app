import AVFoundation

/// Tiny pooled audio player. Every key press fires a fresh, loud, overlapping shot.
final class SoundBoard {

    static let shared = SoundBoard()

    private var pools: [String: [AVAudioPlayer]] = [:]
    private var cursor: [String: Int] = [:]
    private var warmed = false

    static let allSounds = ["shot1", "shot2", "shot3",
                            "powerup1", "powerup2",
                            "enter", "switch_blue", "switch_red",
                            "scream_67", "voice_g"]

    /// Call once when the keyboard appears so the first tap is not silent.
    func warmUp() {
        guard !warmed else { return }
        warmed = true

        let session = AVAudioSession.sharedInstance()
        // .playback ignores the silent switch: this keyboard is meant to be heard.
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)

        for name in SoundBoard.allSounds {
            guard let url = Bundle.main.url(forResource: name, withExtension: "wav") else { continue }
            var pool: [AVAudioPlayer] = []
            // 5 overlapping voices per sound = no cut-offs when you mash keys.
            for _ in 0..<5 {
                if let player = try? AVAudioPlayer(contentsOf: url) {
                    player.enableRate = true
                    player.prepareToPlay()
                    player.volume = 1.0
                    pool.append(player)
                }
            }
            if !pool.isEmpty { pools[name] = pool }
        }
        cursor = pools.mapValues { _ in 0 }
    }

    func play(_ name: String, rate: Float = 1.0, volume: Float = 1.0) {
        guard let pool = pools[name], !pool.isEmpty else { return }
        let index = (cursor[name] ?? 0) % pool.count
        cursor[name] = index + 1
        let player = pool[index]
        player.stop()
        player.rate = min(max(rate, 0.5), 2.0)
        player.volume = min(max(volume, 0), 1)
        player.currentTime = 0
        player.play()
    }

    /// Gunshot + occasional power-up. `loudness` scales with how hard the theme goes.
    func fireGunshot(loudness: Float = 1.0) {
        let shot = ["shot1", "shot2", "shot3"].randomElement()!
        play(shot, rate: Float.random(in: 0.88...1.16), volume: loudness)
        // A second, quieter shot landing a hair later = "a shit ton of gunshots".
        if Float.random(in: 0...1) < 0.45 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 0.035...0.09)) { [weak self] in
                self?.play(["shot2", "shot3"].randomElement()!,
                           rate: Float.random(in: 0.7...0.95),
                           volume: loudness * 0.75)
            }
        }
        if Float.random(in: 0...1) < 0.22 {
            play(["powerup1", "powerup2"].randomElement()!,
                 rate: Float.random(in: 0.95...1.25),
                 volume: loudness * 0.9)
        }
    }

    func firePowerUp(loudness: Float = 1.0) {
        play(["powerup1", "powerup2"].randomElement()!,
             rate: Float.random(in: 0.9...1.2),
             volume: loudness)
        play("shot1", rate: Float.random(in: 0.8...1.0), volume: loudness * 0.6)
    }
}
