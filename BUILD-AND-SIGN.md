# How to compile and sign ImageKeys

Short version: **it has to be compiled on macOS**, then **signed with your own Apple ID**.
There is no way around either step — iOS will not install an unsigned app, and Xcode's
compiler only runs on macOS. Below are three working routes. Pick one.

---

## Route A — you have access to a Mac (easiest, ~10 minutes)

You need: a Mac with **Xcode 15+** (free from the App Store), an iPhone, a Lightning/USB-C cable.

### 1. Open the project

Unzip `ImageKeys-Volt-Samurai-Keyboard.zip`, then **double-click `ImageKeys.xcodeproj`**.

### 2. Set a team on BOTH targets

1. In the left sidebar click the blue **ImageKeys** project icon at the top.
2. Select the target **ImageKeys** → tab **Signing & Capabilities**.
3. Tick **Automatically manage signing**.
4. **Team** → *Add an Account…* → sign in with your Apple ID (a free Apple ID is fine).
5. **Bundle Identifier** → change `com.imagekeys.app` to something unique, e.g.
   `com.yourname.imagekeys` (Apple rejects duplicates).
6. Now select the target **ImageKeysKeyboard** and repeat steps 3–5, but the bundle ID
   **must** be the app's ID plus a suffix: `com.yourname.imagekeys.keyboard`.

> The keyboard will simply not appear in Settings if the two bundle IDs don't nest like that.

### 3. Run it on the phone

1. Plug the iPhone in, tap **Trust** on the phone.
2. Top bar of Xcode: select your iPhone as the destination.
3. Press **⌘R**. First build takes a couple of minutes.

### 4. Trust the app

On the phone: **Settings → General → VPN & Device Management → Developer App →
your Apple ID → Trust**.

### 5. Turn the keyboard on

**Settings → General → Keyboard → Keyboards → Add New Keyboard… → ImageKeys**
Then in any text field tap 🌐 until ImageKeys appears.

### 6. If the sounds are silent

**Settings → General → Keyboard → Keyboards → ImageKeys → Allow Full Access** → ON.
(Some iOS versions gate audio playback inside keyboard extensions behind that switch.
The keyboard does not use the access to read anything.)

### 7. Expiry

A free Apple ID certificate lasts **7 days**. When it stops, plug in and press ⌘R again.
A paid Apple Developer Program membership ($99/year) makes it 1 year.

---

## Route B — no Mac (Windows/Linux + GitHub Actions + Sideloadly)

The repo ships `.github/workflows/build-ipa.yml`, which builds an **unsigned** `.ipa`
on a free macOS runner. You then sign it with your Apple ID using a free tool.

### 1. Get the build

1. Create a **private** repository on github.com (e.g. `imagekeys`).
2. Upload the unzipped folder contents (drag-and-drop in the browser works; keep the
   hidden `.github` folder — on Windows use GitHub Desktop or `git push` so it isn't lost).
3. Repo → **Actions** tab → allow workflows → **Build unsigned IPA** → **Run workflow**.
4. Wait ~5 min, open the finished run, download the artifact **ImageKeys-unsigned-ipa**,
   unzip it → `ImageKeys-unsigned.ipa`.

### 2. Sign + install it

**Windows or macOS — Sideloadly** (free):
1. Install **Sideloadly** (sideloadly.io) and **iTunes** (Windows, for the device drivers).
2. Plug in the iPhone, open Sideloadly, drag `ImageKeys-unsigned.ipa` into it.
3. Enter your Apple ID in the *Apple account* field (use an **app-specific password** if
   you have 2FA — generate one at appleid.apple.com).
4. Click **Start**. It signs, installs, and prints a 7-day expiry.
5. Trust the developer cert in **Settings → General → VPN & Device Management**.

**AltStore / SideStore** does the same thing and can auto-refresh every 7 days over Wi-Fi.

> **TrollStore** (only on iOS versions with the CoreTrust bug) installs unsigned IPAs
> permanently with no Apple ID — if your iOS version is supported, that is the zero-hassle
> route.

### 3. Notarization / TestFlight

Only with a **paid** developer account: Xcode → *Product → Archive* → *Distribute App* →
*TestFlight & App Store* (needs App Store review for public release) or *Ad Hoc* with your
device's UDID registered (installs for 1 year, no weekly re-sign).

---

## Route C — paid account, permanent (recommended if you'll actually use it)

$99/year at developer.apple.com. Same as Route A but:
* certificates last 1 year, up to 100 devices
* no weekly re-signing
* you can export an `.ipa` (Xcode → Archive → *Distribute App → Ad Hoc*) and install it
  with Apple Configurator, or send it to TestFlight
* you may use App Groups — which is what you'd need to feed *your own* photos from the
  host app into the keyboard. Free accounts cannot use App Groups at all.

---

## Troubleshooting

| Symptom | Fix |
|---|---|
| `The app identifier cannot be registered` | Bundle ID already used. Change it on both targets (parent + `.keyboard`). |
| Keyboard doesn't show in Settings | The extension wasn't embedded or its bundle ID isn't `<app>.keyboard`. Clean build folder (⇧⌘K) and re-run. |
| `Unable to install "ImageKeys"` | Free account: delete the app, re-sign with Sideloadly, or check the device is trusted. |
| Keyboard appears but is blank | Extension crashed — usually a huge image in the asset catalog. Keep key art ≤ 512 px. |
| No sound | Allow Full Access (step 6), and check the 🔊/🔇 button in the keyboard's top bar. |
| "Untrusted Developer" | Settings → General → VPN & Device Management → Trust. |
| Crashes when pressing RETURN | That path now plays 3 sounds at once; on very old devices it's fine, but if it dies, comment out one `SoundBoard.play` in `insertNewline`. |

## What you can change without touching code

Nothing enforced — but the fastest knobs are in `Shared/ThemeLibrary.swift`
(colors, glow, lightning asset, sound pack), `Sounds/*.wav` (drop in your own audio with
the same filenames) and `KeyboardViewController.insertNewline` (what RETURN unlocks).
