# Ledger Live — Capacitor iOS Project

## ⚡ Quick Start (Mac only)

```bash
chmod +x setup.sh
./setup.sh
npx cap open ios
```

Then in Xcode: **Product → Archive → Distribute App → Export .ipa**

---

## 📁 Project Structure

```
ledger-live-capacitor/
├── src/
│   ├── LedgerLiveV5.jsx     ← Your app component
│   ├── index.js             ← React entry point
│   └── index.css            ← Mobile-optimized reset
├── public/
│   ├── index.html           ← HTML shell
│   └── manifest.json        ← App manifest
├── capacitor.config.json    ← Capacitor settings
├── package.json             ← Dependencies
├── setup.sh                 ← Auto-setup script
└── README.md
```

---

## 🛠️ Manual Step-by-Step

### 1 — Install dependencies
```bash
npm install
```

### 2 — Build the React app
```bash
npm run build
```

### 3 — Add iOS platform (first time only)
```bash
npx cap add ios
```

### 4 — Sync to Xcode
```bash
npx cap sync ios
```
> Run this every time you change your JSX component

### 5 — Open Xcode
```bash
npx cap open ios
```

### 6 — Configure Signing in Xcode
1. Click project name in left panel
2. Select **App** target
3. Go to **Signing & Capabilities**
4. Check **Automatically manage signing**
5. Set **Team** → add your Apple ID (free account works)
6. Bundle ID is already set to `com.ledgerlive.app`

### 7 — Export the .ipa

**For Sideloadly / AltStore (no paid account needed):**
1. `Product → Archive`
2. Organizer opens → click **Distribute App**
3. Choose **Development**
4. Click **Export**
5. You get a folder with your `.ipa` ✅

**Then install with Sideloadly:**
- Download Sideloadly from https://sideloadly.io
- Plug iPhone via USB
- Drag your `.ipa` into Sideloadly
- Enter your free Apple ID
- Click Start → app installs on your phone ✅

---

## 🔄 Updating the App

If you modify `LedgerLiveV5.jsx`:
```bash
npm run sync    # rebuilds + syncs in one command
npx cap open ios
```
Then re-archive in Xcode.

---

## ⚠️ Requirements

| Tool | Required | Notes |
|---|---|---|
| macOS | ✅ | Xcode only runs on Mac |
| Xcode | ✅ | Install from Mac App Store |
| Node.js 18+ | ✅ | nodejs.org |
| CocoaPods | ✅ | `sudo gem install cocoapods` |
| Apple ID | ✅ | Free account works for Sideloadly |
| Paid Dev Account | ❌ | Only needed for App Store |

---

## 🐛 Common Issues

| Problem | Fix |
|---|---|
| `pod install` fails | `sudo gem install cocoapods` |
| White screen in app | Make sure `webDir: "build"` in capacitor.config.json |
| Signing error in Xcode | Add Apple ID: Xcode → Settings → Accounts |
| App expires after 7 days | Re-sign with Sideloadly or AltStore |
| `npx cap add ios` already exists error | Skip that step, run `npx cap sync ios` directly |
