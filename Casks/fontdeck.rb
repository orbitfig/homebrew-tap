# Homebrew cask for FontDeck (draft: goes to the public homebrew-tap repo as Casks/fontdeck.rb only with Görkem's yes).
#   brew install --cask orbitfig/tap/fontdeck
# The sha256 is the digest of the notarized DMG on dl.orbitfig.com (checked 2026-12-26 against the served file):
#   shasum -a 256 dist/FontDeck-<version>.dmg
# zap leaves the fonts a user installed into ~/Library/Fonts and any shared library in iCloud Drive or Dropbox alone:
# those are the user's files, not FontDeck's.
cask "fontdeck" do
  version "1.0.3"
  sha256 "07c1f44544c84518e2c3f65789207e43ec16851e1e04eb198279fed9a2aea789"

  url "https://dl.orbitfig.com/fontdeck/FontDeck-#{version}.dmg"
  name "FontDeck"
  desc "Font manager that identifies screenshot fonts from your own library"
  homepage "https://orbitfig.com/fontdeck/"

  livecheck do
    url "https://dl.orbitfig.com/fontdeck/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "FontDeck.app"

  zap trash: [
    "~/Library/Application Support/com.orbitfig.fontdeck",
    "~/Library/Application Support/FontDeck",
    "~/Library/Caches/com.orbitfig.fontdeck",
    "~/Library/Caches/FontDeck",
    "~/Library/HTTPStorages/com.orbitfig.fontdeck",
    "~/Library/Preferences/com.orbitfig.fontdeck.plist",
  ]
end
