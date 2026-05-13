#!/bin/bash

# ═══════════════════════════════════════════════════════
#  Ledger Live — Capacitor iOS Setup Script
#  Run this on your Mac with Xcode already installed
# ═══════════════════════════════════════════════════════

set -e  # Exit on any error

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║   Ledger Live — iOS Build Setup          ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# ── 1. Check Node.js ──────────────────────────────────
if ! command -v node &> /dev/null; then
  echo "❌ Node.js not found. Install from https://nodejs.org then re-run."
  exit 1
fi
echo "✅ Node.js $(node -v) found"

# ── 2. Check CocoaPods ───────────────────────────────
if ! command -v pod &> /dev/null; then
  echo "📦 CocoaPods not found. Installing..."
  sudo gem install cocoapods
fi
echo "✅ CocoaPods found"

# ── 3. Install npm packages ──────────────────────────
echo ""
echo "📦 Installing npm packages..."
npm install

# ── 4. Build React app ───────────────────────────────
echo ""
echo "⚛️  Building React app..."
npm run build

# ── 5. Add iOS platform ──────────────────────────────
echo ""
echo "🍎 Adding iOS platform..."
npx cap add ios

# ── 6. Sync web build → Xcode ────────────────────────
echo ""
echo "🔄 Syncing build to Capacitor..."
npx cap sync ios

# ── 7. Done ──────────────────────────────────────────
echo ""
echo "╔══════════════════════════════════════════╗"
echo "║   ✅ Setup complete!                     ║"
echo "╚══════════════════════════════════════════╝"
echo ""
echo "Next steps:"
echo "  1. Run:  npx cap open ios"
echo "  2. In Xcode → select your target → Signing & Capabilities"
echo "  3. Set your Team (free Apple ID works)"
echo "  4. Product → Archive → Distribute App"
echo "  5. Export the .ipa"
echo ""
echo "Or for quick device sideload via Sideloadly:"
echo "  - Product → Archive → Distribute App → Development"
echo "  - Export .ipa → drag into Sideloadly"
echo ""
