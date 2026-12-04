# ImageKeys — a picture keyboard for iPhone

A custom iOS keyboard made of images, skull keys, emoji, kaomoji and quick phrases.
Everything is local: no network, no Full Access, no tracking.

<table>
<tr>
<td align="center"><img src="docs/volt_skull.png" width="140"><br><b>VOLT SKULLS</b><br><sub>blue + lightning + gunshots</sub></td>
<td align="center"><img src="docs/samurai_skull.png" width="140"><br><b>RED SAMURAI</b><br><sub>hit RETURN to switch</sub></td>
<td align="center"><img src="docs/lightning_blue.png" width="140"><br><b>backdrop</b><br><sub>live lightning wallpaper</sub></td>
</tr>
</table>

## The loud mode

The default theme **VOLT SKULLS** is deliberately obnoxious:

* electric blue keycaps with a **glow halo** and a **lightning texture stamped on every key**
  that flickers at a different rhythm per key
* a **moving lightning wallpaper** behind the keys
* every key press fires a **gunshot** — three different muffled 12-gauge samples at random
  pitch, a second shot ~45% of the time, and a **power-up** roughly every fifth tap
* space = shotgun, ⌫ = pistol pop, pressing a key flashes the key white and slams it down

**Press RETURN** and the whole keyboard white-flashes, fires a sub-drop boom and flips to
**RED SAMURAI**: crimson kabuto skull keys, red lightning, heavier shells. Press RETURN
again to flip back to blue.

Tap the **🔊 / 🔇** button in the top bar to silence it; the choice is remembered
(sound is routed through the `.playback` audio category, so it plays even with the
ring/silent switch on — that is on purpose).


## What you get

| Theme | What it types |
|---|---|
| **VOLT SKULLS** ⚡ | blue skull art keys, lightning, gunshot sounds (default) |
| **RED SAMURAI** 🗡️ | red kabuto skull keys, red lightning, unlocked by RETURN |
| **LOUD TYPING** ⌨️ | numbers + letters; 6→7 screams, G says G |
| **Skull Keys** | 💀 ☠️ 🦴 ⚰️ 🪦 🕷️ 🧟 🩻 — skulls and graveyard kit |
| **Skull Art** | the painted/sugar-skull key images as keys |
| **Faces** | 😀 😂 🥹 😎 🤯 🥳 😭 … |
| **Kaomoji** | ¯\_(ツ)_/¯ (╯°□°）╯︵ ┻━┻ ʕ•ᴥ•ʔ … |
| **Critters** | 🐶 🦊 🐼 🦖 … |
| **Cosmic** | ✦ ✧ ☾ ♡ ❀ ⁂ … |
| **Quick Text** | "On my way!", "Running a bit late, sorry!" … whole messages in one tap |

Switch theme *inside the keyboard* with `‹` / `›` next to the theme name — no need to
leave the message you are typing. The choice is remembered.

## Build it

**Full step-by-step compile + sign guide: [BUILD-AND-SIGN.md](BUILD-AND-SIGN.md).**

You need macOS + Xcode 15 or newer (a Mac, a friend's Mac, or a cloud Mac).
There is **no way** to compile an iOS app on Windows or Linux — the IPA has to be
built by Apple's toolchain, then signed with your own Apple ID.

### Option A — build + sign in Xcode (fastest if you have a Mac)

1. Unzip this folder, double-click `ImageKeys.xcodeproj`.
2. Select the **ImageKeys** target → *Signing & Capabilities* → tick
   *Automatically manage signing* → choose your Apple ID team.
3. Do the same for the **ImageKeysKeyboard** target (same team).
4. Plug in your iPhone (trust it), pick it as the run destination, press ⌘R.
5. On the phone: *Settings → General → VPN & Device Management* → trust your developer cert.
6. *Settings → General → Keyboard → Keyboards → Add New Keyboard → ImageKeys*.

Free Apple ID = app expires after **7 days**, re-run ⌘R to renew.
Paid Developer Program ($99/yr) = 1 year, and you can install from an exported IPA.

### Option B — GitHub Actions builds the IPA, you sign it on Windows/Mac

This repo already contains `.github/workflows/build-ipa.yml`.

1. Push this folder to a new **private** GitHub repo.
2. Actions → *Build unsigned IPA* → Run workflow (or just push to `main`).
3. Download the `ImageKeys-unsigned-ipa` artifact.
4. Sign + install with **Sideloadly**, **AltStore**, **TrollStore** (if supported) or
   **ESign**, using your Apple ID. Free Apple ID → 7-day certificate, re-sign weekly.

> An unsigned `.ipa` will **not** install on its own. iOS only runs signed code —
> no tool can skip that step. Sideloadly/AltStore do the signing for you with your
> Apple ID for free.

### Option C — local unsigned build then sign

```bash
./build.sh          # needs macOS + Xcode → ImageKeys-unsigned.ipa
```

Then feed that file to Sideloadly / AltStore.

## Turn it on (once installed)

1. Settings → General → Keyboard → Keyboards → **Add New Keyboard** → *ImageKeys*
2. In any text field tap 🌐 until ImageKeys shows up
3. Tap `‹` `›` or the theme name to change layouts
4. `🌐` switches to another keyboard, `⌫` deletes, `return` and `space` work as usual

**Full Access is not required** and not requested — the keyboard never reads what
you type into other apps or sends anything anywhere.

## Voice tricks

* Type **6** then **7** → the keyboard **screams "SIXTY SEVEN"** (a distorted, layered
  scream), flashes red and shakes the whole key grid.
* Type **g** → it **says "G"** out loud, every time.
* Both live in the new **LOUD TYPING** theme (numbers + letters); the trick also fires
  from any theme, and it watches the text field, so a "67" typed with any keyboard
  still screams.

The vocal samples are generated by a formant speech synth inside this project's build
scripts and then pitched, distorted and limited — `Sounds/scream_67.wav` and
`Sounds/voice_g.wav`.

## Sounds

All eight `.wav` files in `Sounds/` are synthesized (no samples, no licensing issues):

| File | What it is |
|---|---|
| `shot1/2/3.wav` | three gunshots — noise crack + pitch-dropping low thump + room tail, hard-clipped to be loud |
| `powerup1/2.wav` | rising saw+square charge sweep with tremolo and a final ping |
| `enter.wav` | sub-drop boom layered with a charge sweep (the RETURN sound) |
| `switch_blue/red.wav` | filtered-noise whoosh for theme flips |
| `scream_67.wav` | layered "SIXTY SEVEN" scream — synthesized voice, pitched up, distorted, limited |
| `voice_g.wav` | the letter G, robot voice |

Swap them for your own takes by dropping replacement WAVs (44.1 kHz, 16-bit, mono)
into `Sounds/` with the same filenames — nothing else to change. Keep them short;
the keyboard extension has a small memory budget.

`SoundBoard` pools 5 players per sound so mashing keys never cuts a shot off.

## Make it yours

* **Add a theme** — `Shared/ThemeLibrary.swift`. Copy the `skulls` block, change
  `rows`, colors (`backgroundHex`, `keyHex`, `keyHighlightHex`, `textHex`), and add
  it to the `all` array. A `Key` can type anything: `Key("💀💀")`,
  `Key("my phrase", insert: "the long text it should type")`.
* **Add image keys** — drop a PNG into `ImageKeys/Assets.xcassets` (Imageset), then
  `Key("x", insert: "text", image: "YourImageName")`. The key draws the image and
  types the text. Use square images around 180–512 px; transparent background is best.
* **Change the glow / lightning** — every theme takes `glowHex`, `lightningAsset`,
  `backdropAsset`, `soundPack` and `emissive`. Set `emissive: false` for flat keys,
  or point `lightningAsset` at any new image in the asset catalog.
* **Change the keyboard height** — `KeyboardViewController.viewDidLayoutSubviews`
  (`272` / `300`). iOS remembers the last height a keyboard used.
* **Add rows** — just add arrays; the grid auto-sizes and every key stretches equally.

## Notes & limits (Apple's rules, not mine)

* iOS **blocks every third-party keyboard** in secure text fields (passwords,
  card numbers) — the system keyboard takes over there.
* The 🌐 / "next keyboard" key only appears when you have more than one keyboard enabled.
* Extensions get a tight memory budget (~60 MB); very large images in the asset
  catalog can make the keyboard get killed. Keep key images small.
* A keyboard is a separate process: the host app cannot read your typed text, and
  the keyboard cannot read the host app's files without an App Group (paid account).
  That is why themes live inside the keyboard and are switched with `‹` `›`.

## Files

```
ImageKeys.xcodeproj/          Xcode project (app + keyboard extension)
ImageKeys/                    host app (onboarding + theme preview)
ImageKeysKeyboard/            the keyboard extension (UICollectionGrid-free, pure UIKit)
Shared/                       theme model, theme library, keycap drawing, SoundBoard
Sounds/                       the eight synthesized WAVs (bundled into the keyboard)
ImageKeys/Assets.xcassets/    app icon + skull key art
.github/workflows/            GitHub Actions: build unsigned IPA
build.sh                      local unsigned IPA builder
```
